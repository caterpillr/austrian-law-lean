import AustrianLawLean.StGG.Grundrechte

/-!
# Eigentum: Enteignung und Eigentumsbeschränkung (Art 5 und 7 StGG, Art 1 des 1. ZP EMRK)

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger
(Gesetzesnummer 10000006): Art 5 `NOR12000061`, Art 7 `NOR12000063`. Zusatzprotokoll zur Konvention zum Schutze der
Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958 (Gesetzesnummer 10000309): Art 1 `NOR12016950`, § 0
`NOR11000310`. Die Konvention selbst (Gesetzesnummer 10000308): § 0 `NOR40233921`. Verfassungsrang: Die Konvention und das 1. ZP
haben ihn nach dem BVG, BGBl. Nr. 59/1964 (so § 0 des 1. ZP, siehe unten); das 4. ZP ist im RIS als „Verfassungsbestimmung“
ausgewiesen (`StGG/Freizuegigkeit.lean`).

Zitate (Wortlaut aus dem RIS):
* **Art 5 StGG:** „Das Eigenthum ist unverletzlich. Eine Enteignung gegen den Willen des Eigenthümers kann nur in den
  Fällen und in der Art eintreten, welche das Gesetz bestimmt.“
* **Art 7 StGG:** „Jeder Unterthänigkeits- und Hörigkeitsverband ist für immer aufgehoben. Jede aus dem Titel des getheilten
  Eigenthumes auf Liegenschaften haftende Schuldigkeit oder Leistung ist ablösbar, und es darf in Zukunft keine Liegenschaft
  mit einer derartigen unablösbaren Leistung belastet werden.“
* **Art 1 des 1. ZP EMRK (Schutz des Eigentums):** „Jede natürliche oder juristische Person hat ein Recht auf Achtung ihres
  Eigentums. Niemandem darf sein Eigentum entzogen werden, es sei denn, daß das öffentliche Interesse es verlangt, und nur
  unter den durch Gesetz und durch die allgemeinen Grundsätze des Völkerrechts vorgesehenen Bedingungen. Die vorstehenden
  Bestimmungen beeinträchtigen jedoch in keiner Weise das Recht des Staates, diejenigen Gesetze anzuwenden, die er für die
  Regelung der Benutzung des Eigentums in Übereinstimmung mit dem Allgemeininteresse oder zur Sicherung der Zahlung der
  Steuern, sonstiger Abgaben oder von Geldstrafen für erforderlich hält.“
* **§ 0 des 1. ZP:** „Das 1. Zusatzprotokoll ist gemäß BVG, BGBl. Nr. 59/1964, mit Verfassungsrang ausgestattet.“ Im
  Protokoll steht kein Vorbehalt Österreichs. Der **Vorbehalt zu Art 1 des 1. ZP** steht im § 0 der Konvention (`NOR40233921`):
  Österreich hat das Zusatzprotokoll „mit dem Vorbehalt, daß die Bestimmungen des Teiles IV ‚Aus dem Krieg herrührende
  Ansprüche‘ und des Teiles V ‚Eigentum, Rechte und Interessen‘ des zitierten Staatsvertrages unberührt bleiben, für
  ratifiziert“ erklärt (Staatsvertrag vom 15. Mai 1955). Was unter diesen Vorbehalt fällt, ist nicht modelliert.

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Rechtssätze sind aus dem RIS gelesen (Abfragen `ris.py judikatur "StGG Art5" --gericht Vfgh` und `"EMRK 1. ZP Art1"`);
das Erkenntnis G86/2026 wurde im Volltext gelesen, die übrigen nur im Rechtssatz.

* **Der erste Satz von Art 5 gilt auch für Eigentumsbeschränkungen; öffentliches Interesse und Verhältnismäßigkeit.** VfGH G86/2026
  (30. 9. 2026, ECLI:AT:VFGH:2026:G86.2026, Rn 24): „Nach der ständigen Rechtsprechung des Verfassungsgerichtshofes […] gilt der
  erste Satz des Art5 StGG auch für Eigentumsbeschränkungen. Der Gesetzgeber kann aber angesichts des in Art1 1. ZPEMRK
  enthaltenen Gesetzesvorbehaltes Eigentumsbeschränkungen verfügen, soweit die Eigentumsbeschränkung im öffentlichen Interesse
  liegt […] und nicht unverhältnismäßig ist […].“ Das Erfordernis „öffentliches Interesse“ steht nicht im Wortlaut von Art 5;
  das Modell stützt es auf diesen Rechtssatz, nicht auf den Wortlaut.
* **Wirtschaftliche Zumutbarkeit.** G86/2026 Rn 27 zitiert VfSlg 13.587/1993: Verpflichtungen im besonderen öffentlichen Interesse,
  „die mit einer erheblichen Vermögensbelastung verbunden sind“, dürfen einem Liegenschaftseigentümer „nur auferlegt werden dürfen,
  wenn ihm dies unter Bedachtnahme auf das Prinzip der Verhältnismäßigkeit wirtschaftlich zumutbar ist“. Rn 33: Die geprüfte
  Regelung (Freigabe des Abbruchs nach dem Vorarlberger Baugesetz, § 17 Abs 3 und 6) „bewirkt daher einen unverhältnismäßigen und
  sohin verfassungswidrigen Eingriff in das Eigentumsgrundrecht, weil ihr zufolge für die behördliche Entscheidung über die
  ‚Freigabe‘ des Abbruches eines Gebäudes ausschließlich das öffentliche Interesse am Schutz des Orts- und Landschaftsbildes sowie
  allenfalls gegenläufige Gemeinwohlinteressen ausschlaggebend sind, die Berücksichtigung der wirtschaftlichen Interessen des
  Eigentümers hingegen von vornherein nicht in Betracht kommt“. Rn 25: „der Schutz des Orts- und Landschaftsbildes“ liegt „im
  öffentlichen Interesse“. Spruch: Aufhebung mit Ablauf des 31. 10. 2027 (Praxisfall 30).
* **Formelle und materielle Enteignung, Eigentumsbeschränkung, Entschädigung.** VfGH G202/2020 ua, V408/2020 ua (14. 7. 2020,
  VfSlg 20.397, ECLI:AT:VFGH:2020:G202.2020), Betretungsverbot für Betriebsstätten nach dem COVID-19-Maßnahmengesetz: „Da das
  zivilrechtliche Eigentumsrecht jedoch unangetastet geblieben ist und keine Vermögensverschiebung stattfand, bewirkte […] keine
  Enteignung im formellen Sinn. Angesichts der kurzen Geltungsdauer des Betretungsverbotes kann auch nicht davon gesprochen werden,
  dass dieses in seinen Wirkungen einer formellen Enteignung gleichgekommen wäre (sogenannte materielle Enteignung). Es handelte sich
  um eine gravierende Eigentumsbeschränkung, welche die betroffenen Unternehmen dulden mussten.“ Zur Entschädigung: „Der
  Gesetzgeber ist nicht verpflichtet, eine Entschädigung vorzusehen, hat jedoch stets zu prüfen, ob die Eigentumsbeschränkung im
  konkreten Fall dem Grundsatz der Verhältnismäßigkeit entspricht. Gemäß stRsp des VfGH kann in jenen Fällen eine Entschädigung
  verfassungsrechtlich geboten sein, in denen einem Einzelnen oder einer Gruppe von Personen ein sachlich nicht gerechtfertigtes
  ‚Sonderopfer‘ auferlegt wird. […] Darüber hinaus können aber auch gravierende, unverhältnismäßige Eigentumsbeschränkungen in
  speziellen Einzelfällen eine Entschädigungspflicht begründen.“ Im entschiedenen Fall (Leitsatz): „Zuerkennung einer darüber
  hinausgehenden Entschädigung für den Verdienstentgang verfassungsrechtlich nicht geboten“; der Rechtssatz begründet das mit der
  „Einbettung“ des Betretungsverbots in ein „umfangreiches Maßnahmen- und Rettungspaket“ (Kurzarbeitsbeihilfe, Härtefallfonds,
  Krisenbewältigungsfonds) und damit, dass alle Handels- und Dienstleistungsunternehmen betroffen waren: Aus dem Grundrecht könne
  „in der vorliegenden Konstellation“ keine Verpflichtung abgeleitet werden, „einen darüber hinaus gehenden Anspruch auf
  Entschädigung“ vorzusehen. Das ist eine Aussage über diese Konstellation, kein allgemeiner Satz.
* **Keine Entschädigungspflicht aus Art 5.** VfGH B221/95 (26. 2. 1996, VfSlg 14.405), Weideverbot nach der Tiroler Waldordnung:
  „Eine Entschädigungspflicht läßt sich aus Art5 StGG nicht ableiten“ (mit Verweis auf VfSlg 9911/1983); die Beschränkung
  „liegt (soweit überhaupt ein Privatrecht vorliegt) im öffentlichen Interesse“.
* **Abtretung von Grundflächen.** VfGH B1653/99 (2. 10. 2002, VfSlg 16.652), Wiener Bauordnung: „Eine Abtretung von Grundflächen zu
  Verkehrsflächen anlässlich einer Abteilungsbewilligung stellt eine Enteignung dar.“ Die Entschädigungsregel („voller
  Grundwert“) ist Landesrecht und nicht modelliert. Zu Straßenfluchtlinien mit Einlösung nach zehn Jahren (Landesrecht, Tirol) siehe
  VfGH V7/01 (3. 12. 2003, VfSlg 17.073) und B312/09 (29. 9. 2010, VfSlg 19.173): nur gelesen, nicht modelliert.
* **Widmung.** VfGH V41/2013 (17. 9. 2013, VfSlg 19.780), Rückwidmung von Bauland in Grünland nach dem Oö Raumordnungsgesetz: Die
  Interessenabwägung ist „auf Grund des Art5 StGG und des Art1 1. ZPEMRK geboten“; die Widmung muss den Raumordnungszielen besser
  entsprechen als die bisherige Nutzung. Landesrecht, nicht modelliert (Anschluss: `Raumordnung/*`, Fall 7.21).
* **Art 7 StGG:** Zu Art 7 StGG liegt im RIS (VfGH, Suchworte „Hörigkeitsverband“, „unablösbare Leistung“) kein Rechtssatz vor;
  der Wortlaut ist nur zitiert, nicht modelliert.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Einordnung (`Massnahme.einordnung`).** Ob eine Maßnahme eine Enteignung (formell oder materiell) oder bloß eine
  Eigentumsbeschränkung ist, ist eine Wertung, nie ein `Bool`. Eingaben (Voreinstellung `Wertung.offen`): das zivilrechtliche
  Eigentumsrecht entzogen, Vermögensverschiebung, Wirkung wie eine Entziehung. **Aus G202/2020 folgt unmittelbar:** Sind
  Eigentumsrecht und Vermögensverschiebung beide verneint, ist es keine formelle Enteignung. Dass bei **beiden** bejaht eine
  formelle Enteignung vorliegt, ist ein **Umkehrschluss** (gestützt auf B1653/99 zur Abtretung); bei einer gemischten Lage
  entscheidet das Modell nicht (`offen`). Die Wirkung wie eine Entziehung („materielle Enteignung“) ist eine Wertung, die das
  Modell nicht aus Kriterien ableitet (G202/2020 nennt die Geltungsdauer; die Zeitgrenze steht in keinem gelesenen Rechtssatz).
* **Prüfung (`pruefeEigentum`).** Schutzbereich, gesetzliche Grundlage, öffentliches Interesse und Verhältnismäßigkeit sind Wertungen; das
  Ergebnis ist das der Schablone `EMRK.Eingriff.pruefe` über `StGG.Grundrechte.art5`. **Verhältnismäßigkeit** einer Beschränkung
  (`verhaeltnismaessig`): Kleene-`und` aus der Berücksichtigung der wirtschaftlichen Interessen des Eigentümers (G86/2026 Rn 33),
  „wirtschaftlich zumutbar“ (Rn 27) und „sonstige Abwägung“ (Eignung, Erforderlichkeit usw., nicht modelliert). Ein verneinter
  Teil schlägt `offen`; `ja` gibt es nur, wenn alle drei bejaht sind. Bei **offener Einordnung** gilt die Beschränkungsformel nur
  dort, wo sie mit der übrigen Abwägung übereinstimmt (`gleichOderOffen`): Ein Mangel, der nur bei der Lesart „Beschränkung“ feststeht,
  macht die Prüfung nicht `gerechtfertigt` (`offene_einordnung_nicht_gerechtfertigt`). **Analogie:** G86/2026 betraf eine Entscheidung über die
  Abbruchfreigabe; die Übertragung auf andere Eigentumsbeschränkungen ist hier eine Lesart.
* **Entschädigung (`Entschaedigung`).** Nur für Eigentumsbeschränkungen nach G202/2020. `kannGeboten`: Sonderopfer oder gravierende,
  unverhältnismäßige Beschränkung bejaht; der Rechtssatz sagt „kann“, daher gibt es keinen Ausgang „geboten“. `nichtGeboten`: beides
  verneint (ein **Umkehrschluss** aus dem Rechtssatz). Sonst `offen`. Das sagt nichts über einfachgesetzliche Ansprüche (etwa
  Vergütungen nach dem Epidemiegesetz 1950 oder nach Landesrecht). Für Enteignungen hat das Modell keinen Rechtssatz zur Entschädigung
  gelesen: Ausgang `nichtModelliert` (nicht „keine Entschädigung“).

## Befunde

* **Kein Satz der Form: Eigentum ist unverletzlich, also ist jede Entziehung unzulässig:** Ein Eingriff ist mit Grundlage, öffentlichem
  Interesse und Verhältnismäßigkeit gerechtfertigt (`beispiel_gerechtfertigt`); ohne Grundlage verletzt (`ohne_grundlage_verletzt`).
* **Kein Satz der Form: das öffentliche Interesse folgt aus Art 5:** Es ist eine Eingabe (`oeffentlichesInteresse`), `offen` ist es
  nicht erfüllt (`oeffentliches_interesse_offen`).
* **Berücksichtigung der Eigentümerinteressen (`ohne_wirtschaftliche_interessen_verletzt`):** Bei einer Beschränkung mit Grundlage und
  öffentlichem Interesse ist es unverhältnismäßig, wenn die wirtschaftlichen Interessen von vornherein nicht berücksichtigt werden
  (G86/2026 Rn 33), auch wenn die übrigen Wertungen offen sind.
* **Betretungsverbot (`covid_ist_beschraenkung`):** Eigentumsrecht unangetastet, keine Vermögensverschiebung, keine Wirkung wie eine
  Entziehung: Eigentumsbeschränkung (so G202/2020). Der Ausgang `nichtGeboten` bei verneintem Sonderopfer und verneinter gravierender
  Unverhältnismäßigkeit ist ein **Umkehrschluss** aus dem Rechtssatz („kann … geboten sein“), keine Aussage des VfGH
  (`covid_entschaedigung`).

## Spannungen

### Art 5 StGG nennt dem Wortlaut nach nur die Enteignung; Eigentumsbeschränkungen und das öffentliche Interesse stehen erst in der Rechtsprechung
**Art:** Ergänzung

**Wortlaut:** Art 5 StGG: „Das Eigenthum ist unverletzlich. Eine Enteignung gegen den Willen des Eigenthümers kann nur in den Fällen und in der Art eintreten, welche das Gesetz bestimmt.“ Art 1 Satz 2 des 1. ZP EMRK verlangt für die Entziehung, dass „das öffentliche Interesse es verlangt“.

**Rechtsprechung:** VfGH G86/2026, 30. 9. 2026, Rn 24: „gilt der erste Satz des Art5 StGG auch für Eigentumsbeschränkungen. Der Gesetzgeber kann aber angesichts des in Art1 1. ZPEMRK enthaltenen Gesetzesvorbehaltes Eigentumsbeschränkungen verfügen, soweit die Eigentumsbeschränkung im öffentlichen Interesse liegt […] und nicht unverhältnismäßig ist“.

**Modell:** Das Modell prüft Eigentumsbeschränkungen und Enteignungen mit demselben Schema (öffentliches Interesse und Verhältnismäßigkeit als Wertung); beides stützt es auf die Rechtsprechung, nicht auf den Wortlaut von Art 5 (`pruefeEigentum`).

## Nicht modelliert

* Art 7 StGG (nur Wortlaut), der Vorbehalt Österreichs zu Art 1 des 1. ZP (Staatsvertrag 1955), die „allgemeinen Grundsätze des
  Völkerrechts“ in Art 1 Satz 2 des 1. ZP, Steuern, Abgaben und Geldstrafen im dritten Satz und die Rechtsprechung des EGMR (keine
  Rechtssätze gelesen).
* Landesrecht (Raumordnung, Widmung, Straßenfluchtlinien, Einlösung, Grundverkehr), bundesrechtliche Enteignungsgesetze und
  Entschädigungshöhen; Entschädigung bei Enteignungen; die Zeitgrenze der „materiellen Enteignung“.
* Eigentum als Schutzbereich: was „Eigentum“ ist (vermögenswerte Privatrechte, Forderungen, Anwartschaften), ist die Wertung
  `Eingriffsfall.eigentumGeschuetzt`; das Modell leitet sie nicht ab (Anschluss: `ABGB/Eigentum.lean`).
* Die Art 6 Abs 1 StGG (Liegenschaftserwerb: `StGG/Erwerbsfreiheit.lean`) und Art 4 StGG (Freizügigkeit des Vermögens:
  `StGG/Freizuegigkeit.lean`) werden dort behandelt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Eigentum

open Grundlagen.Wertung EMRK.Eingriff

/-- Wie eine Maßnahme einzuordnen ist (nach VfGH G202/2020): formelle Enteignung, materielle Enteignung oder bloß
    Eigentumsbeschränkung. `offen` ist keine vierte Art, sondern: nicht entschieden; nie wie „Beschränkung“ oder „zulässig“ zu lesen. -/
inductive Einordnung where
  | formelleEnteignung
  | materielleEnteignung
  | eigentumsbeschraenkung
  | offen
  deriving DecidableEq, Repr

/-- Die Eingaben der Einordnung; alle drei Wertungen haben die Voreinstellung `offen`. -/
structure Massnahme where
  /-- Ist das zivilrechtliche Eigentumsrecht entzogen oder übertragen (G202/2020: „unangetastet geblieben“)? -/
  eigentumsrechtEntzogen : Wertung := .offen
  /-- Hat eine Vermögensverschiebung stattgefunden (G202/2020: „keine Vermögensverschiebung stattfand“)? -/
  vermoegensverschiebung : Wertung := .offen
  /-- Ist die Maßnahme in ihren Wirkungen einer formellen Enteignung gleichgekommen („materielle Enteignung“)? -/
  wirkungWieEntziehung : Wertung := .offen

/-- Formelle Enteignung: beide Merkmale verneint ist `nein` (G202/2020), beide bejaht ist `ja` (**Umkehrschluss**, gestützt auf
    B1653/99), jede gemischte oder offene Lage ist `offen`. -/
def Massnahme.formell (m : Massnahme) : Wertung :=
  match m.eigentumsrechtEntzogen, m.vermoegensverschiebung with
  | .nein, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Ist die Maßnahme eine Enteignung, formell oder materiell (Kleene-`oder`)? `ja`, sobald eine der beiden Arten feststeht, `nein`
    nur, wenn beide verneint sind. -/
def Massnahme.istEnteignung (m : Massnahme) : Wertung :=
  Wertung.oder m.formell m.wirkungWieEntziehung

/-- Die Einordnung. Eine formelle Enteignung steht fest, wenn `formell = ja`; ist sie verneint, entscheidet die Wirkung
    (`ja`: materielle Enteignung, `nein`: Eigentumsbeschränkung, `offen`: offen). Ist `formell` offen, bleibt die Einordnung offen
    (auch bei bejahter Wirkung: es könnte eine formelle sein, `istEnteignung` ist dann trotzdem `ja`). -/
def Massnahme.einordnung (m : Massnahme) : Einordnung :=
  match m.formell with
  | .ja => .formelleEnteignung
  | .nein =>
    match m.wirkungWieEntziehung with
    | .ja => .materielleEnteignung
    | .nein => .eigentumsbeschraenkung
    | .offen => .offen
  | .offen => .offen

/-- Die Einordnung als Beschränkung steht genau dann fest, wenn die Maßnahme feststehend keine Enteignung ist. -/
theorem beschraenkung_iff_keine_enteignung (m : Massnahme) :
    m.einordnung = .eigentumsbeschraenkung ↔ m.istEnteignung = .nein := by
  obtain ⟨a, b, c⟩ := m
  cases a <;> cases b <;> cases c <;> decide

/-- Eine Enteignung steht fest (`ja`), sobald die Einordnung eine Enteignung ist (formell oder materiell). -/
theorem enteignung_ja_wenn_eingeordnet (m : Massnahme)
    (h : m.einordnung = .formelleEnteignung ∨ m.einordnung = .materielleEnteignung) : m.istEnteignung = .ja := by
  obtain ⟨a, b, c⟩ := m
  cases a <;> cases b <;> cases c <;> simp_all [Massnahme.einordnung, Massnahme.istEnteignung, Massnahme.formell, Wertung.oder]

/-- Die Maßnahme des Betretungsverbots nach G202/2020: Eigentumsrecht unangetastet, keine Vermögensverschiebung, keine Wirkung wie
    eine Entziehung (ausgewiesen: Setzung nach dem Rechtssatz). -/
def covidBetretungsverbot : Massnahme :=
  { eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .nein }

/-- Die Abtretung von Grundflächen zu Verkehrsflächen nach B1653/99: Eigentumsrecht und Vermögen gehen über. -/
def abtretungVerkehrsflaeche : Massnahme :=
  { eigentumsrechtEntzogen := .ja, vermoegensverschiebung := .ja }

/-- Das Betretungsverbot ist nach den Wertungen von G202/2020 eine Eigentumsbeschränkung, keine Enteignung. -/
theorem covid_ist_beschraenkung :
    covidBetretungsverbot.einordnung = .eigentumsbeschraenkung ∧ covidBetretungsverbot.istEnteignung = .nein := by
  decide

/-- Die Abtretung ist nach B1653/99 eine (formelle) Enteignung. -/
theorem abtretung_ist_enteignung :
    abtretungVerkehrsflaeche.einordnung = .formelleEnteignung ∧ abtretungVerkehrsflaeche.istEnteignung = .ja := by
  decide

/-- Alle vier Ausgänge der Einordnung sind erreichbar (Nicht-Leerheit der Unterscheidung). -/
theorem einordnung_alle_ausgaenge :
    ({ eigentumsrechtEntzogen := .ja, vermoegensverschiebung := .ja } : Massnahme).einordnung = .formelleEnteignung ∧
    ({ eigentumsrechtEntzogen := .nein, vermoegensverschiebung := .nein, wirkungWieEntziehung := .ja } : Massnahme).einordnung
      = .materielleEnteignung ∧
    covidBetretungsverbot.einordnung = .eigentumsbeschraenkung ∧
    ({} : Massnahme).einordnung = .offen := by
  decide

/-- Eine gemischte Lage (Eigentumsrecht entzogen, aber keine Vermögensverschiebung) bleibt offen: weder Enteignung noch
    Beschränkung steht fest (`istEnteignung` ist `offen`, solange die Wirkung offen ist). -/
theorem gemischte_lage_offen :
    ({ eigentumsrechtEntzogen := .ja, vermoegensverschiebung := .nein } : Massnahme).einordnung = .offen ∧
    ({ eigentumsrechtEntzogen := .ja, vermoegensverschiebung := .nein } : Massnahme).istEnteignung = .offen := by
  decide

/-- Eine bejahte Wirkung wie eine Entziehung macht die Maßnahme zur Enteignung, auch wenn die formelle Art offen ist: Die
    Einordnung bleibt offen, `istEnteignung` steht fest. -/
theorem wirkung_ja_istEnteignung (m : Massnahme) (h : m.wirkungWieEntziehung = .ja) : m.istEnteignung = .ja := by
  obtain ⟨a, b, c⟩ := m
  cases a <;> cases b <;> simp_all [Massnahme.istEnteignung, Massnahme.formell, Wertung.oder]

/-! ## Verhältnismäßigkeit einer Eigentumsbeschränkung (G86/2026) -/

/-- Die Verhältnismäßigkeit einer Eigentumsbeschränkung, soweit sie aus G86/2026 folgt: Kleene-`und` aus der Berücksichtigung der
    wirtschaftlichen Interessen des Eigentümers (Rn 33), der wirtschaftlichen Zumutbarkeit der Last (Rn 27) und der übrigen
    Abwägung (nicht modelliert; Eingabe). Ein verneinter Teil schlägt `offen`; `ja` nur, wenn alle drei bejaht sind. -/
def verhaeltnismaessig (beruecksichtigt zumutbar sonstige : Wertung) : Wertung :=
  Wertung.und beruecksichtigt (Wertung.und zumutbar sonstige)

/-- Werden die wirtschaftlichen Interessen von vornherein nicht berücksichtigt (`nein`), ist die Beschränkung unverhältnismäßig
    (`nein`), gleich was sonst offen ist (G86/2026 Rn 33). -/
theorem unberuecksichtigt_unverhaeltnismaessig (zumutbar sonstige : Wertung) :
    verhaeltnismaessig .nein zumutbar sonstige = .nein := by
  cases zumutbar <;> cases sonstige <;> rfl

/-- Ist die Last wirtschaftlich nicht zumutbar (`nein`), ist die Beschränkung unverhältnismäßig (VfSlg 13.587/1993, zitiert in
    G86/2026 Rn 27; gilt für Verpflichtungen mit erheblicher Vermögensbelastung). -/
theorem unzumutbar_unverhaeltnismaessig (beruecksichtigt sonstige : Wertung) :
    verhaeltnismaessig beruecksichtigt .nein sonstige = .nein := by
  cases beruecksichtigt <;> cases sonstige <;> rfl

/-- Verhältnismäßig (`ja`) ist die Beschränkung nur, wenn alle drei Teile bejaht sind. -/
theorem verhaeltnismaessig_ja_iff (a b c : Wertung) :
    verhaeltnismaessig a b c = .ja ↔ a = .ja ∧ b = .ja ∧ c = .ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- Bei Voreinstellung (nichts entschieden) bleibt die Verhältnismäßigkeit offen, nie `ja`. -/
theorem verhaeltnismaessig_voreinstellung : verhaeltnismaessig .offen .offen .offen = .offen := rfl

/-- Monotonie: Wird eine offene Eingabe entschieden, bleibt eine bestimmte Verhältnismäßigkeit bestehen. -/
theorem verhaeltnismaessig_bestimmt_bleibt {a a' b b' c c' : Wertung} (ha : Wertung.Verfeinert a a') (hb : Wertung.Verfeinert b b') (hc : Wertung.Verfeinert c c')
    (h : verhaeltnismaessig a b c ≠ .offen) : verhaeltnismaessig a' b' c' = verhaeltnismaessig a b c := by
  have := Wertung.und_mono ha (Wertung.und_mono hb hc)
  exact (Wertung.gleich_wenn_bestimmt this h).symm

/-! ## Entschädigung (G202/2020) -/

/-- Ob eine Entschädigung von Verfassungs wegen geboten ist. **Nur für Eigentumsbeschränkungen** nach G202/2020. `nichtGeboten`
    heißt nur: nicht von Verfassungs wegen; einfachgesetzliche Ansprüche bleiben unberührt. `kannGeboten`: der Rechtssatz sagt
    „kann“, nicht „ist“. `nichtModelliert`: bei Enteignungen und offener Einordnung hat das Modell keinen gelesenen Rechtssatz;
    das ist nicht „keine Entschädigung“. -/
inductive Entschaedigung where
  | nichtGeboten
  | kannGeboten
  | offen
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Die Entschädigung bei einer Eigentumsbeschränkung: `kannGeboten`, wenn ein sachlich nicht gerechtfertigtes Sonderopfer oder eine
    gravierende, unverhältnismäßige Beschränkung bejaht ist; `nichtGeboten`, wenn beides verneint ist (**Umkehrschluss** aus „kann in jenen Fällen eine Entschädigung
    verfassungsrechtlich geboten sein“); sonst `offen`. -/
def entschaedigungBeiBeschraenkung (sonderopfer gravierend : Wertung) : Entschaedigung :=
  match sonderopfer, gravierend with
  | .ja, _ => .kannGeboten
  | _, .ja => .kannGeboten
  | .nein, .nein => .nichtGeboten
  | _, _ => .offen

/-- Die Entschädigung nach der Einordnung: nur bei `eigentumsbeschraenkung` ein Befund, sonst `nichtModelliert`. -/
def entschaedigung (e : Einordnung) (sonderopfer gravierend : Wertung) : Entschaedigung :=
  match e with
  | .eigentumsbeschraenkung => entschaedigungBeiBeschraenkung sonderopfer gravierend
  | _ => .nichtModelliert

/-- Bei einer Enteignung oder offener Einordnung gibt das Modell keinen Befund zur Entschädigung; der Ausgang ist nie
    `nichtGeboten` oder `kannGeboten`. -/
theorem entschaedigung_nur_bei_beschraenkung (e : Einordnung) (h : e ≠ .eigentumsbeschraenkung) (s g : Wertung) :
    entschaedigung e s g = .nichtModelliert := by
  cases e <;> simp_all [entschaedigung]

/-- Alle Ausgänge der Entschädigung bei Beschränkung sind erreichbar; `kannGeboten` gilt schon bei einem bejahten Teil, auch wenn der
    andere offen ist. -/
theorem entschaedigung_ausgaenge :
    entschaedigungBeiBeschraenkung .ja .offen = .kannGeboten ∧
    entschaedigungBeiBeschraenkung .offen .ja = .kannGeboten ∧
    entschaedigungBeiBeschraenkung .nein .nein = .nichtGeboten ∧
    entschaedigungBeiBeschraenkung .nein .offen = .offen ∧
    entschaedigungBeiBeschraenkung .offen .offen = .offen := by
  decide

/-- Bei Voreinstellung (nichts entschieden) ist die Entschädigung offen, nie `nichtGeboten`. -/
theorem entschaedigung_voreinstellung : entschaedigungBeiBeschraenkung .offen .offen = .offen := rfl

/-! ## Die Prüfung -/

/-- Ein Eigentumsfall: die Maßnahme, die Eingriffstatsache und die Wertungen (alle mit der Voreinstellung `offen`). -/
structure Eingriffsfall where
  /-- Die Maßnahme und ihre Einordnung. -/
  massnahme : Massnahme
  /-- Greift der Staat tatsächlich in das Eigentum ein (Tatsache, keine Voreinstellung)? -/
  eingriff : Bool
  /-- Ist das Geschützte „Eigentum“ im Sinn von Art 5 StGG und Art 1 des 1. ZP? -/
  eigentumGeschuetzt : Wertung := .offen
  /-- Gibt es eine gesetzliche Grundlage (Art 5 Satz 2, Art 1 des 1. ZP: „durch Gesetz“)? -/
  gesetzlicheGrundlage : Wertung := .offen
  /-- Liegt die Maßnahme im öffentlichen Interesse (G86/2026 Rn 24; Art 1 Satz 2 des 1. ZP)? -/
  oeffentlichesInteresse : Wertung := .offen
  /-- Werden die wirtschaftlichen Interessen des Eigentümers berücksichtigt (G86/2026 Rn 33)? -/
  wirtschaftlicheInteressenBeruecksichtigt : Wertung := .offen
  /-- Ist die Last wirtschaftlich zumutbar (G86/2026 Rn 27)? -/
  wirtschaftlichZumutbar : Wertung := .offen
  /-- Die übrige Abwägung (Eignung, Erforderlichkeit, Angemessenheit): nicht modelliert, Eingabe. -/
  sonstigeAbwaegung : Wertung := .offen
  /-- Ein sachlich nicht gerechtfertigtes Sonderopfer (G202/2020). -/
  sonderopfer : Wertung := .offen
  /-- Eine gravierende, unverhältnismäßige Beschränkung im Einzelfall (G202/2020). -/
  gravierendUnverhaeltnismaessig : Wertung := .offen

/-- Entschieden nur, wenn beide Lesarten dasselbe ergeben, sonst `offen` (Hilfsfunktion für die offene Einordnung). -/
def gleichOderOffen (a b : Wertung) : Wertung := if a = b then a else .offen

/-- Die Verhältnismäßigkeit des Falls: bei einer feststehenden Beschränkung die Kleene-Verknüpfung aus G86/2026, bei einer
    Enteignung die übrige Abwägung (das Modell hat für Enteignungen keinen Rechtssatz zur Zumutbarkeit). Bei **offener Einordnung**
    ist das Ergebnis nur dann entschieden, wenn beide Lesarten (Beschränkung, Enteignung) dasselbe ergeben; ein Mangel, der nur
    nach einer der beiden Lesarten feststeht, wird nicht zu `ja`. -/
def Eingriffsfall.verhaeltnismaessig (f : Eingriffsfall) : Wertung :=
  let alsBeschraenkung :=
    Eigentum.verhaeltnismaessig f.wirtschaftlicheInteressenBeruecksichtigt f.wirtschaftlichZumutbar f.sonstigeAbwaegung
  match f.massnahme.einordnung with
  | .eigentumsbeschraenkung => alsBeschraenkung
  | .offen => gleichOderOffen alsBeschraenkung f.sonstigeAbwaegung
  | _ => f.sonstigeAbwaegung

/-- Der Sachverhalt der Schablone `EMRK.Eingriff.pruefe`: das einzige Ziel ist das öffentliche Interesse. -/
def Eingriffsfall.sachverhalt (f : Eingriffsfall) : Sachverhalt Grundrechte.Interesse :=
  { schutzbereich := f.eigentumGeschuetzt, eingriff := Wertung.ofBool f.eingriff, gesetzlicheGrundlage := f.gesetzlicheGrundlage,
    ziel := some .oeffentlich, zielVerfolgt := f.oeffentlichesInteresse, verhaeltnismaessig := f.verhaeltnismaessig }

/-- Das Ergebnis: die Einordnung, die Prüfung nach Art 5 StGG und die Entschädigung. -/
structure Pruefung where
  einordnung : Einordnung
  ergebnis : Ergebnis
  entschaedigung : Entschaedigung
  deriving DecidableEq, Repr

/-- Die Prüfung eines Eigentumsfalls: Einordnung, Prüfung nach `StGG.Grundrechte.art5` (Schablone `EMRK.Eingriff.pruefe`) und
    Entschädigung. Eigentum steht jedermann zu (Art 5 StGG, Art 1 des 1. ZP: „Jede natürliche oder juristische Person“). -/
def pruefeEigentum (f : Eingriffsfall) : Pruefung :=
  { einordnung := f.massnahme.einordnung
    ergebnis := Grundrechte.art5 true f.sachverhalt
    entschaedigung := entschaedigung f.massnahme.einordnung f.sonderopfer f.gravierendUnverhaeltnismaessig }

/-- Ein Beispielfall: eine Beschränkung, bei der alles Verlangte `ja` ist (ausgewiesen: Setzung des Beispiels). -/
def beispielBeschraenkung : Eingriffsfall :=
  { massnahme := covidBetretungsverbot, eingriff := true, eigentumGeschuetzt := .ja, gesetzlicheGrundlage := .ja,
    oeffentlichesInteresse := .ja, wirtschaftlicheInteressenBeruecksichtigt := .ja, wirtschaftlichZumutbar := .ja,
    sonstigeAbwaegung := .ja, sonderopfer := .nein, gravierendUnverhaeltnismaessig := .nein }

/-- Alles Verlangte erfüllt: die Beschränkung ist gerechtfertigt, eine Entschädigung ist von Verfassungs wegen nicht geboten. -/
theorem beispiel_gerechtfertigt :
    pruefeEigentum beispielBeschraenkung =
      { einordnung := .eigentumsbeschraenkung, ergebnis := .gerechtfertigt, entschaedigung := .nichtGeboten } := by
  decide

/-- Ohne gesetzliche Grundlage ist der Eingriff bei geschütztem Eigentum verletzt, auch wenn öffentliches Interesse und
    Verhältnismäßigkeit offen sind (Satz der Schablone). -/
theorem ohne_grundlage_verletzt (f : Eingriffsfall) (h1 : f.eigentumGeschuetzt = .ja) (h2 : f.eingriff = true)
    (h3 : f.gesetzlicheGrundlage = .nein) :
    (pruefeEigentum f).ergebnis = .verletzt .keineGesetzlicheGrundlage := by
  simp [pruefeEigentum, Grundrechte.art5, Grundrechte.pruefeStGG, EMRK.Eingriff.pruefe, mangel?, Eingriffsfall.sachverhalt, Wertung.ofBool,
    Wertung.und, h1, h2, h3]

/-- Ist das öffentliche Interesse nicht entschieden (`offen`), ist die Maßnahme bei sonst bejahten Stufen nicht gerechtfertigt, sondern
    `offen`: Das Modell leitet das öffentliche Interesse nicht aus Art 5 ab. -/
theorem oeffentliches_interesse_offen :
    (pruefeEigentum { beispielBeschraenkung with oeffentlichesInteresse := .offen }).ergebnis = .offen .ziel := by
  decide

/-- Werden bei einer Beschränkung mit Grundlage und öffentlichem Interesse die wirtschaftlichen Interessen von vornherein nicht
    berücksichtigt, ist sie unverhältnismäßig und verletzt (G86/2026 Rn 33), auch wenn Zumutbarkeit und übrige Abwägung offen sind. -/
theorem ohne_wirtschaftliche_interessen_verletzt :
    (pruefeEigentum { beispielBeschraenkung with wirtschaftlicheInteressenBeruecksichtigt := .nein } ).ergebnis = .verletzt .unverhaeltnismaessig ∧
    (pruefeEigentum { beispielBeschraenkung with wirtschaftlicheInteressenBeruecksichtigt := .nein, wirtschaftlichZumutbar := .offen, sonstigeAbwaegung := .offen }).ergebnis = .verletzt .unverhaeltnismaessig := by
  decide

/-- Das Betretungsverbot (G202/2020): Beschränkung. Die Entschädigung ist `nichtGeboten`, wenn Sonderopfer und gravierende
    Unverhältnismäßigkeit verneint sind; das ist ein **Umkehrschluss** aus dem Rechtssatz („kann … geboten sein“), keine Aussage des
    VfGH. Ist das Sonderopfer bejaht, `kannGeboten`; offen bleibt offen. -/
theorem covid_entschaedigung :
    (pruefeEigentum beispielBeschraenkung).entschaedigung = .nichtGeboten ∧
    (pruefeEigentum { beispielBeschraenkung with sonderopfer := .ja }).entschaedigung = .kannGeboten ∧
    (pruefeEigentum { beispielBeschraenkung with sonderopfer := .offen }).entschaedigung = .offen := by
  decide

/-- Eine formelle Enteignung (Abtretung): Das Modell hat keinen Befund zur Entschädigung (`nichtModelliert`), die Prüfung nach
    Art 5 läuft über das öffentliche Interesse und die übrige Abwägung. -/
theorem abtretung_pruefung :
    (pruefeEigentum { beispielBeschraenkung with massnahme := abtretungVerkehrsflaeche }).entschaedigung = .nichtModelliert ∧
    (pruefeEigentum { beispielBeschraenkung with massnahme := abtretungVerkehrsflaeche }).einordnung = .formelleEnteignung ∧
    (pruefeEigentum { beispielBeschraenkung with massnahme := abtretungVerkehrsflaeche }).ergebnis = .gerechtfertigt := by
  decide

/-- Bei offener Einordnung ist die Prüfung nicht `gerechtfertigt`: Scheitert die Lesart „Beschränkung“ daran, dass die
    wirtschaftlichen Interessen nicht berücksichtigt werden, und bejaht die übrige Abwägung die Lesart „Enteignung“, bleibt die
    Verhältnismäßigkeit `offen` (nie `ja`; Offen nie wie „zulässig“). -/
theorem offene_einordnung_nicht_gerechtfertigt :
    (pruefeEigentum { beispielBeschraenkung with massnahme := ({} : Massnahme), wirtschaftlicheInteressenBeruecksichtigt := .nein }) =
      { einordnung := .offen, ergebnis := .offen .verhaeltnismaessigkeit, entschaedigung := .nichtModelliert } := by
  decide

/-- Nicht betroffen: Das Geschützte ist kein Eigentum (`nein`). -/
example : (pruefeEigentum { beispielBeschraenkung with eigentumGeschuetzt := .nein }).ergebnis = .nichtBetroffen := by decide

/-- Kein Eingriff (der Staat hat nicht gehandelt). -/
example : (pruefeEigentum { beispielBeschraenkung with eingriff := false }).ergebnis = .keinEingriff := by decide

/-- Offen im Schutzbereich: ob es Eigentum ist, ist nicht entschieden; nie „nicht betroffen“, nie „gerechtfertigt“. -/
example : (pruefeEigentum { beispielBeschraenkung with eigentumGeschuetzt := .offen }).ergebnis = .offen .schutzbereich := by decide

/-- Verletzt, kein legitimes Ziel (das öffentliche Interesse fällt `nein` aus). -/
example : (pruefeEigentum { beispielBeschraenkung with oeffentlichesInteresse := .nein }).ergebnis = .verletzt .keinLegitimesZiel := by
  decide

/-- Offen an der gesetzlichen Grundlage. -/
example : (pruefeEigentum { beispielBeschraenkung with gesetzlicheGrundlage := .offen }).ergebnis = .offen .gesetzlicheGrundlage := by
  decide

/-- Offen an der Verhältnismäßigkeit: die Zumutbarkeit ist nicht entschieden. -/
example : (pruefeEigentum { beispielBeschraenkung with wirtschaftlichZumutbar := .offen }).ergebnis = .offen .verhaeltnismaessigkeit := by
  decide

end AustrianLawLean.StGG.Eigentum

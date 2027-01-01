import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Ordinationsgemeinschaft und Gruppenpraxis (§§ 52 bis 52c)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 52 (`NOR40080325`), § 52a (`NOR40211905`), § 52b (`NOR40258973`), § 52c (`NOR40279711`). Der Gruppenpraxis-Einzelvertrag mit der
Österreichischen Gesundheitskasse steht im ASVG und ist hier nicht Gegenstand.

Zitate:
* **§ 52a Abs 3 Z 8 ÄrzteG** (Auszug): „Wenn das Verhältnis zwischen den Gesellschaftern und den Vollzeitäquivalenten der
  angestellten Angehörigen anderer Gesundheitsberufe, ausgenommen Ordinationsgehilfen, die Verhältniszahl 1:5 übersteigt
  oder wenn die Zahl der angestellten Angehörigen anderer Gesundheitsberufe, ausgenommen Ordinationsgehilfen, die Zahl 30
  übersteigt, wird das Vorliegen eines selbständigen Ambulatoriums vermutet.“
* **§ 52a Abs 5 Satz 3 ÄrzteG:** „Die vorübergehende Einstellung oder Untersagung der Berufsausübung bis zur Dauer von
  sechs Monaten hindert Ärzte nicht an der Zugehörigkeit zur Gesellschaft, wohl aber an der Vertretung und an der
  Geschäftsführung.“
* **§ 52b Abs 4 Satz 1 ÄrzteG** (Auszug): „sind diesbezüglich geschlossene Behandlungsverträge hinsichtlich des Honorars
  nichtig, worüber der Patient vor Inanspruchnahme der Leistung nachweislich aufzuklären ist.“

## Rechtsprechung

* **VwGH Ro 2014/11/0092** (`ECLI:AT:VWGH:2016:RO2014110092.J02`): »Einer Gruppenpraxis dürfen als Gesellschafter nur
  zur selbständigen Berufsausübung berechtigte Ärzte angehören, andere Personen daher nicht an Umsatz und Gewinn beteiligt
  werden (§ 52a Abs. 3 Z 1 und 2 ÄrzteG 1998)«. Passt zu `gesellschafterZulaessig`.
* **VwGH 2011/11/0222** (2015-03-26): »Da es sich bei der Tätigkeit im Rahmen einer (Ordinations- bzw.
  Apparate-)Gemeinschaft gemäß § 52 Abs. 1 ÄrzteG 1998 zwingend um (freiberufliche) ärztliche Tätigkeit handelt«, sind die
  Einnahmen daraus selbständige. Passt zu `gemeinschaftZulaessig`.
* OGH zu §§ 52, 52a nichts verzeichnet; zu §§ 52b und 52c nicht eigens gesucht.

## Annahmen

* Die Verhältniszahl 1:5 ist überschritten, wenn die Vollzeitäquivalente größer als das Fünffache der Zahl der
  Gesellschafter sind; die 30 zählt Personen.
* „Bei Sonderfächern mit hohem Technisierungsgrad“: die Nennung ist beispielhaft; ob das Fach dazugehört, ist Eingabe.
* Gruppenpraxen, die beim Inkrafttreten des BGBl. I Nr. 61/2010 schon eingetragen waren, sind von § 52b Abs 1 bis 3 und
  § 52c ausgenommen, auch bei einem Wechsel der Rechtsform, der dem Landeshauptmann anzuzeigen ist (§ 230 Abs 3): Weg
  `altbestand`.
* Bei Einstellung oder Untersagung über sechs Monate sagt § 52a Abs 5 nichts; das Modell gibt offen.

## Nicht modelliert

Gesellschaftsvertrag, Planungskriterien, Verfahrensrechte und der Landesgesundheitsfonds.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p52a/abs3/satz1: Verbot der Organisationsdichte eines Ambulatoriums; Maßstab sind die Ziffern`
* `@nicht-modelliert 10011138/p52a/abs3/satz2: Einleitung der Rahmenbedingungen`
* `@nicht-modelliert 10011138/p52a/abs3/z11: freie Arztwahl unter den Gesellschaftern derselben Fachrichtung`
* `@nicht-modelliert 10011138/p52a/abs6/satz1: Gestaltung des Gesellschaftsvertrags; Anmeldung nach § 29 Abs 1 Z 7`
* `@nicht-modelliert 10011138/p52a/abs6/satz2: persönliche Verantwortung für die Berufspflichten, nicht abdingbar`
* `@nicht-modelliert 10011138/p52a/abs7: sinngemäße Anwendung auf Gruppenpraxen`
* `@nicht-modelliert 10011138/p52b/abs2/satz2: Befassung des Landesgesundheitsfonds durch den Landeshauptmann`
* `@nicht-modelliert 10011138/p52b/abs5/satz2: Befassung des Landesgesundheitsfonds durch den Landeshauptmann`
* `@nicht-modelliert 10011138/p52c/abs2/satz1: Bedarfsprüfung nach dem Regionalen Strukturplan; wesentliche Verbesserung ist Wertung`
* `@nicht-modelliert 10011138/p52c/abs2/z1-5: Kriterien der Bedarfsprüfung`
* `@nicht-modelliert 10011138/p52c/abs2/s1: wesentliche Verbesserung des Versorgungsangebots`
* `@nicht-modelliert 10011138/p52c/abs3/satz1: Gutachten der Gesundheit Österreich und Stellungnahme`
* `@nicht-modelliert 10011138/p52c/abs3/z1-2: Gutachten und Stellungnahme`
* `@nicht-modelliert 10011138/p52c/abs4/satz1: Parteistellung`
* `@nicht-modelliert 10011138/p52c/abs4/z1-3: Parteistellung`
* `@nicht-modelliert 10011138/p52c/abs7/satz1: Mitteilung an die Ärztekammer`
* `@nicht-modelliert 10011138/p52c/abs7/satz2: Streichung aus der Ärzteliste`
-/

-- Modultabelle: §§ 52 bis 52c ÄrzteG (Ordinationsgemeinschaft, Gruppenpraxis: Gesellschafter, Ambulatoriumsvermutung, Zulassung) | `aerzteg_gruppenpraxis_nur_aerzte`, `aerzteg_ambulatorium_ab_eins_zu_fuenf_oder_dreissig`, `aerzteg_gruppenpraxis_hoechstens_ein_sitz`

namespace AustrianLawLean.AerzteG.Zusammenarbeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p52/abs1, 10011138/p52/abs2/satz1, 10011138/p52/abs2/satz2, 10011138/p52/abs3
    § 52: Ordinations- und Apparategemeinschaften nur zwischen freiberuflich Tätigen (auch mit einer offenen
    Gesellschaft als Gruppenpraxis), die Tätigkeit muss freiberuflich bleiben und jede einzeln freiberuflich arbeiten. -/
def gemeinschaftZulaessig (nurFreiberuflicheAerzteOderOgGruppenpraxis taetigkeitFreiberuflich jedeEinzelnFreiberuflich :
    Bool) : Bool :=
  nurFreiberuflicheAerzteOderOgGruppenpraxis && taetigkeitFreiberuflich && jedeEinzelnFreiberuflich

/-- Die Rechtsform (§ 52a Abs 1). -/
inductive Rechtsform where
  /-- Offene Gesellschaft. -/
  | og
  /-- GmbH. -/
  | gmbh
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p52a/abs1/satz1, 10011138/p52a/abs1/z1-2, 10011138/p52a/abs1/s1
    § 52a Abs 1: Eine Gruppenpraxis kann nur als OG oder GmbH geführt werden. -/
def rechtsformZulaessig : Rechtsform → Bool
  | .og | .gmbh => true
  | .andere => false

/-- @key 10011138/p52a/abs2/satz1
    § 52a Abs 2 Satz 1: Die Firma führt den Namen eines Gesellschafters und die Fachrichtungen. -/
def firmaKorrekt (gesellschafterName fachrichtungen : Bool) : Bool := gesellschafterName && fachrichtungen

/-- @key 10011138/p52a/abs2/satz2, 10011138/p52a/abs3/z1-2, 10011138/p52a/abs3/z3
    § 52a Abs 2 und 3: Gesellschafter nur selbständig berechtigte Ärzte (Kammermitglieder), keine anderen Personen am
    Gewinn, keine Übertragung von Gesellschaftsrechten. -/
def gesellschafterZulaessig (selbstaendigBerechtigterArzt kammermitglied rechteUebertragen : Bool) : Bool :=
  selbstaendigBerechtigterArzt && kammermitglied && !rechteUebertragen

/-- @key 10011138/p52a/abs3/z4, 10011138/p52a/abs3/z5/satz1, 10011138/p52a/abs3/z5/lita, 10011138/p52a/abs3/z5/litb, 10011138/p52a/abs3/z5/s1
    § 52a Abs 3 Z 4 und 5: Die Tätigkeit ist auf die Berufsbefugnis der Gesellschafter (samt Hilfstätigkeiten) und die
    Verwaltung des Gesellschaftsvermögens beschränkt. -/
def taetigkeitInBefugnis (imRahmenDerBerufsbefugnisOderHilfe vermoegensverwaltung : Bool) : Bool :=
  imRahmenDerBerufsbefugnisOderHilfe || vermoegensverwaltung

/-- @key 10011138/p52a/abs3/z6, 10011138/p52a/abs3/z7, 10011138/p52a/abs3/z9, 10011138/p52a/abs3/z10/satz1, 10011138/p52a/abs3/z10/satz2
    § 52a Abs 3 Z 6, 7, 9 und 10: Jeder Gesellschafter arbeitet maßgeblich persönlich, wird nicht angestellt, ist in der
    Berufsausübung weisungsfrei, und gegen die überwiegend Betroffenen wird nicht entschieden. -/
def gesellschaftsvertragTaugt (persoenlicheMitarbeit gesellschafterNichtAngestellt weisungsfrei
    betroffeneNichtUeberstimmt : Bool) : Bool :=
  persoenlicheMitarbeit && gesellschafterNichtAngestellt && weisungsfrei && betroffeneNichtUeberstimmt

/-- @key 10011138/p52a/abs3/z8/satz1, 10011138/p52a/abs3/z8/satz2, 10011138/p52a/abs3/z8/satz3
    § 52a Abs 3 Z 8: Wird ein selbständiges Ambulatorium vermutet? Mehr als das Fünffache der Gesellschafter an
    Vollzeitäquivalenten anderer Gesundheitsberufe (ohne Ordinationsgehilfen) oder mehr als 30 Personen; bei
    hochtechnisierten Fächern mit Gesellschafterverantwortung je Fall nicht. `zehntelVzae` in Zehnteln. -/
def ambulatoriumVermutet (gesellschafter zehntelVzae personen : Nat) (hochTechnisiert verantwortungBeiGesellschafter : Bool) :
    Bool :=
  (gesellschafter * 50 < zehntelVzae || 30 < personen) && !(hochTechnisiert && verantwortungBeiGesellschafter)

/-- @key 10011138/p52a/abs4/satz1, 10011138/p52a/abs4/satz2, 10011138/p52a/abs4/z1-4
    § 52a Abs 4: Nur ein Berufssitz; Vertragsgruppenpraxen dürfen weitere Standorte, höchstens so viele wie Gesellschafter,
    wenn einer davon zum Berufssitz erklärt ist, jeder Gesellschafter, der an allen arbeitet, sonst keinen Sitz hat und
    das Angebot wesentlich besser wird (Wertung). -/
def standorteZulaessig (vertragsgruppenpraxis : Bool) (standorte gesellschafter : Nat)
    (einerZumBerufssitzErklaert keinSonstigerSitzBeiTaetigkeitAnAllen : Bool) (wesentlicheVerbesserung : Wertung) : Wertung :=
  if standorte ≤ 1 then .ja
  else if !vertragsgruppenpraxis || gesellschafter < standorte || !einerZumBerufssitzErklaert ||
      !keinSonstigerSitzBeiTaetigkeitAnAllen then .nein
  else wesentlicheVerbesserung

/-- @key 10011138/p52a/abs5/satz1, 10011138/p52a/abs5/satz2
    § 52a Abs 5: Jeder Gesellschafter darf Behandlungsverträge für die Gesellschaft schließen; wer vertritt und führt,
    bestimmt der Gesellschaftsvertrag. -/
def darfBehandlungsvertragSchliessen (gesellschafter : Bool) : Wertung := if gesellschafter then .ja else .offen

/-- @key 10011138/p52a/abs5/satz3
    § 52a Abs 5: Bis zu sechs Monate Einstellung oder Untersagung: Zugehörigkeit bleibt, Vertretung und Geschäftsführung
    nicht. Länger: offen. Ergebnis: darf vertreten? -/
def vertretungTrotzRuhen (ruhenMonate : Nat) : Wertung :=
  if ruhenMonate == 0 then .offen else if ruhenMonate ≤ 6 then .nein else .offen

/-- Wie die Gründung genehmigt wird (§ 52b Abs 1 Z 2). -/
inductive Zulassungsweg where
  /-- Lit a: alle Gesellschafter mit ÖGK-Einzelvertrag oder im Stellenplan, Anzeige. -/
  | oegkVertrag
  /-- Lit b: ausschließlich nicht erstattungsfähige Leistungen. -/
  | nurPrivat
  /-- Lit c: Leistungsumfang und Einzugsgebiet in der Verordnung geregelt, Anzeige. -/
  | verordnet
  /-- Sonst: Zulassung durch den Landeshauptmann nach § 52c. -/
  | zulassungNoetig
  /-- § 230 Abs 3: beim Inkrafttreten des BGBl. I Nr. 61/2010 schon eingetragene Gruppenpraxis. -/
  | altbestand
  deriving DecidableEq, Repr

/-- @key 10011138/p52b/abs1/z2/satz1, 10011138/p52b/abs1/z2/lita, 10011138/p52b/abs1/z2/litb, 10011138/p52b/abs1/z2/litc, 10011138/p52b/abs1/s1
    § 52b Abs 1 Z 2: Wann braucht es keine Zulassung? Für lit a müssen auch die Voraussetzungen des Abs 2 vorliegen.
    `altbestand`: § 230 Abs 3. -/
def zulassungsweg (altbestand alleMitOegkOderImStellenplan abs2Erfuellt nurNichtErstattungsfaehig inVerordnungGeregelt : Bool) :
    Zulassungsweg :=
  if altbestand then .altbestand
  else if alleMitOegkOderImStellenplan && abs2Erfuellt then .oegkVertrag
  else if nurNichtErstattungsfaehig then .nurPrivat
  else if inVerordnungGeregelt then .verordnet
  else .zulassungNoetig

/-- @key 10011138/p52b/abs1/satz1, 10011138/p52b/abs1/z1, 10011138/p52b/abs1/z3, 10011138/p52b/abs3
    § 52b Abs 1 und 3: Aufnahme erst nach Firmenbuch, Zulassung (oder Ausnahme) und Eintragung in die Ärzteliste. -/
def praxisDarfTaetigSein (firmenbuch zulassungOderAusnahme aerzteliste : Bool) : Bool :=
  firmenbuch && zulassungOderAusnahme && aerzteliste

/-- @key 10011138/p52b/abs2/satz1, 10011138/p52b/abs5/satz1
    § 52b Abs 2 und 5: Braucht die Gründung eine schriftliche Anzeige an den Landeshauptmann über die wechselseitige Zusage
    mit der Österreichischen Gesundheitskasse? Ja bei lit a und c. Bei der Zulassung tritt der Antrag nach § 52c an ihre
    Stelle; die nur private Gruppenpraxis braucht beides nicht. -/
def anzeigeAnLandeshauptmann : Zulassungsweg → Wertung
  | .oegkVertrag | .verordnet => .ja
  | .nurPrivat | .zulassungNoetig | .altbestand => .nein

/-- @key 10011138/p52b/abs2/satz3
    § 52b Abs 2 Satz 3: Gründungen im Stellenplan, deren Gesellschafter noch keinen Einzelvertrag haben, sind auch der
    gesetzlichen Interessenvertretung privater Krankenanstalten anzuzeigen; andere Gründungen nicht. -/
def anzeigeAnInteressenvertretung (weg : Zulassungsweg) (imStellenplanOhneEigenenVertrag : Bool) : Wertung :=
  match weg with
  | .oegkVertrag => Wertung.ofBool imStellenplanOhneEigenenVertrag
  | .verordnet | .nurPrivat | .zulassungNoetig | .altbestand => .nein

/-- @key 10011138/p52b/abs4/satz1, 10011138/p52b/abs4/satz2
    § 52b Abs 4: Erbringt eine nur private oder eine über ihr zugelassenes Angebot hinaus tätige Gruppenpraxis
    erstattungsfähige Leistungen, ist das Honorar dafür nichtig. Lit c und den Altbestand nennt Abs 4 nicht (offen). -/
def honorarNichtig (weg : Zulassungsweg) (erstattungsfaehig ueberZugelassenesAngebot : Bool) : Wertung :=
  match weg with
  | .nurPrivat => Wertung.ofBool erstattungsfaehig
  | .oegkVertrag | .zulassungNoetig => Wertung.ofBool (erstattungsfaehig && ueberZugelassenesAngebot)
  | .verordnet | .altbestand => .offen

/-- @key 10011138/p52c/abs1/satz1, 10011138/p52c/abs1/z1-2, 10011138/p52c/abs1/s1/satz1, 10011138/p52c/abs1/s1/satz2
    § 52c Abs 1: Der Landeshauptmann lässt bei Vorliegen der Voraussetzungen des Abs 2 mit Bescheid und Auflagen zu. -/
def zulassungErteilen (antrag : Bool) (voraussetzungenAbs2 : Wertung) : Wertung :=
  if antrag then voraussetzungenAbs2 else .nein

/-- @key 10011138/p52c/abs5/satz1, 10011138/p52c/abs5/satz2
    § 52c Abs 5: Wesentliche Änderungen des Leistungsangebots brauchen eine neue Zulassung, nicht aber die Verlegung im
    selben Einzugsgebiet. -/
def neueZulassungNoetig (wesentlicheAenderungLeistungsangebot nurVerlegungImEinzugsgebiet : Bool) : Wertung :=
  if nurVerlegungImEinzugsgebiet && !wesentlicheAenderungLeistungsangebot then .nein
  else if wesentlicheAenderungLeistungsangebot then .ja else .offen

/-- @key 10011138/p52c/abs6/satz1, 10011138/p52c/abs6/z1-3, 10011138/p52c/abs6/s1
    § 52c Abs 6: Rücknahme oder Änderung bei geänderten Umständen, anfänglichem Fehlen oder Nichteinhaltung der Auflagen
    nach erfolglosem Ablauf der gesetzten Frist. -/
def bescheidZurueckzunehmen (umstaendeGeaendert vonAnfangFehlend auflageNichtEingehalten fristErfolglos : Bool) : Bool :=
  umstaendeGeaendert || vonAnfangFehlend || (auflageNichtEingehalten && fristErfolglos)

/-! ## Befunde -/

/-- Gesellschafter nur selbständig berechtigte Ärzte als Kammermitglieder, keine Übertragung. -/
theorem aerzteg_gruppenpraxis_nur_aerzte :
    gesellschafterZulaessig true true false = true ∧ gesellschafterZulaessig false true false = false ∧
    gesellschafterZulaessig true false false = false ∧ gesellschafterZulaessig true true true = false := by
  decide

/-- Ambulatoriumsvermutung: über 1:5 oder über 30 Personen, außer bei hochtechnisierten Fächern mit
    Gesellschafterverantwortung. -/
theorem aerzteg_ambulatorium_ab_eins_zu_fuenf_oder_dreissig :
    ambulatoriumVermutet 2 100 10 false false = false ∧ ambulatoriumVermutet 2 101 11 false false = true ∧
    ambulatoriumVermutet 10 100 30 false false = false ∧ ambulatoriumVermutet 10 100 31 false false = true ∧
    ambulatoriumVermutet 2 101 11 true true = false ∧ ambulatoriumVermutet 2 101 11 true false = true ∧
    ambulatoriumVermutet 2 101 11 false true = true := by
  decide

/-- Nur ein Berufssitz; mehr Standorte nur für Vertragsgruppenpraxen, höchstens je Gesellschafter einer. -/
theorem aerzteg_gruppenpraxis_hoechstens_ein_sitz :
    standorteZulaessig false 1 2 false false .nein = .ja ∧ standorteZulaessig false 2 2 true true .ja = .nein ∧
    standorteZulaessig true 2 2 true true .ja = .ja ∧ standorteZulaessig true 3 2 true true .ja = .nein ∧
    standorteZulaessig true 2 2 true false .ja = .nein ∧ standorteZulaessig true 2 2 false true .ja = .nein ∧
    standorteZulaessig true 2 2 true true .offen = .offen := by
  decide

example :
    gemeinschaftZulaessig true true true = true ∧ gemeinschaftZulaessig false true true = false ∧
    gemeinschaftZulaessig true false true = false ∧ gemeinschaftZulaessig true true false = false ∧
    rechtsformZulaessig .og = true ∧ rechtsformZulaessig .gmbh = true ∧ rechtsformZulaessig .andere = false ∧
    firmaKorrekt true true = true ∧ firmaKorrekt true false = false ∧ firmaKorrekt false true = false ∧
    taetigkeitInBefugnis false true = true ∧ taetigkeitInBefugnis false false = false ∧
    gesellschaftsvertragTaugt true true true true = true ∧ gesellschaftsvertragTaugt false true true true = false ∧
    gesellschaftsvertragTaugt true false true true = false ∧ gesellschaftsvertragTaugt true true false true = false ∧
    gesellschaftsvertragTaugt true true true false = false ∧
    darfBehandlungsvertragSchliessen true = .ja ∧ darfBehandlungsvertragSchliessen false = .offen ∧
    vertretungTrotzRuhen 6 = .nein ∧ vertretungTrotzRuhen 7 = .offen ∧ vertretungTrotzRuhen 0 = .offen ∧
    zulassungsweg false true true true true = .oegkVertrag ∧ zulassungsweg false true false true false = .nurPrivat ∧
    zulassungsweg false false true false true = .verordnet ∧
    zulassungsweg false false true false false = .zulassungNoetig ∧ zulassungsweg true true true true true = .altbestand ∧
    anzeigeAnLandeshauptmann .oegkVertrag = .ja ∧ anzeigeAnLandeshauptmann .verordnet = .ja ∧
    anzeigeAnLandeshauptmann .nurPrivat = .nein ∧ anzeigeAnLandeshauptmann .zulassungNoetig = .nein ∧
    anzeigeAnLandeshauptmann .altbestand = .nein ∧
    praxisDarfTaetigSein true true true = true ∧ praxisDarfTaetigSein false true true = false ∧
    praxisDarfTaetigSein true false true = false ∧ praxisDarfTaetigSein true true false = false ∧
    anzeigeAnInteressenvertretung .oegkVertrag true = .ja ∧ anzeigeAnInteressenvertretung .oegkVertrag false = .nein ∧
    anzeigeAnInteressenvertretung .verordnet true = .nein ∧ anzeigeAnInteressenvertretung .nurPrivat true = .nein ∧
    anzeigeAnInteressenvertretung .zulassungNoetig true = .nein ∧ anzeigeAnInteressenvertretung .altbestand true = .nein ∧
    honorarNichtig .nurPrivat true false = .ja ∧ honorarNichtig .nurPrivat false false = .nein ∧
    honorarNichtig .zulassungNoetig true true = .ja ∧ honorarNichtig .zulassungNoetig true false = .nein ∧
    honorarNichtig .oegkVertrag true true = .ja ∧ honorarNichtig .verordnet true true = .offen ∧
    honorarNichtig .altbestand true true = .offen ∧
    zulassungErteilen true .offen = .offen ∧ zulassungErteilen false .ja = .nein ∧
    neueZulassungNoetig true false = .ja ∧ neueZulassungNoetig false true = .nein ∧ neueZulassungNoetig false false = .offen ∧
    bescheidZurueckzunehmen true false false false = true ∧ bescheidZurueckzunehmen false true false false = true ∧
    bescheidZurueckzunehmen false false true true = true ∧ bescheidZurueckzunehmen false false true false = false := by
  decide

end AustrianLawLean.AerzteG.Zusammenarbeit

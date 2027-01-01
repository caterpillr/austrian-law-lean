import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Kinderarbeit, Schutz der Jugendlichen und Aufzeichnungen (§§ 181, 183, 184 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 181 (`NOR40232800`), § 183 (`NOR40232802`), § 184 (`NOR40232803`).

Zitate:
* **§ 181 Abs 7 LAG:** „Kinder sind Minderjährige 1. bis zur Vollendung des 15. Lebensjahres oder 2. bis zur späteren Beendigung der Schulpflicht.“
* **§ 181 Abs 4 Satz 2 LAG** (gekürzt): nicht leicht sind vereinzelte Arbeiten etwa mit Lasten, „die mehr als ein Fünftel des Körpergewichtes des Kindes betragen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt.

## Vergleich mit dem KJBG

Wortgleich ist der Begriff des Kindes (15 Jahre oder Ende der Schulpflicht). Eigene Kinder im Sinne des LAG sind auch die, für die die beschäftigende Person gesetzlich vertretungsbefugt ist. Diese Gruppe nennt § 2 Abs 2 KJBG nicht. Leichte Arbeiten von Kindern ab 13 verbietet das KJBG zwischen 20 und 8 Uhr (samt Weg) und an Sonn- und Feiertagen (§ 5a Abs 4), § 181 Abs 6 LAG zwischen 19 und 6 Uhr; ein Sonntagsverbot nennt § 181 nicht. § 5a KJBG erlaubt solche Arbeiten auch außerhalb des Familienbetriebs (etwa Botengänge), § 181 Abs 3 LAG nicht.

## Annahmen und Lesarten

1. Das Alter ist das vollendete Lebensjahr.
2. § 181 Abs 9: Das Leben im gemeinsamen Haushalt wird für alle Gruppen verlangt, auch für Kinder, für die die beschäftigende Person gesetzliche Vertretung ist.
3. § 183 Abs 4: Beide Gründe (unter 16 oder in Ausbildung von mindestens einem Jahr) gelten je für sich. Ob die Ausnahme für die Anschlusslehre auch unter 16 gilt, ist offen: „Dieses Verbot“ kann beide Gründe meinen oder nur den zweiten.

## Nicht modelliert

* `@nicht-modelliert 20011524/p181/abs4/satz1: Ob das zumutbare Leistungsausmaß überschritten ist, ist eine Wertung.`
* `@nicht-modelliert 20011524/p181/abs5: Ob die Schulausbildung beeinträchtigt wird, ist eine Tatfrage.`
* `@nicht-modelliert 20011524/p181/abs6/satz1: Rücksichtnahmegebot.`
* `@nicht-modelliert 20011524/p183/abs5: Bezahlte Freizeit für die Jugendlichenuntersuchung (§ 132a ASVG).`
* `@nicht-modelliert 20011524/p183/abs6: Jährliche Untersuchung, wenn die Gefahrenbeurteilung eine Gefahr ergibt.`
* `@nicht-modelliert 20011524/p183/abs1: Rücksichtnahmegebot.`
* `@nicht-modelliert 20011524/p183/abs3/satz1: Verordnungsermächtigung.`
* `@nicht-modelliert 20011524/p183/abs3/satz2: Verordnungsinhalt.`
* `@nicht-modelliert 20011524/p183/abs10: Untersagung durch die Behörde ist Ermessen.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 181, 183, 184 LAG (Kinderarbeit, verbotene Arbeiten Jugendlicher, Aufzeichnungen) | `lag_kind_grenzen`, `lag_akkord_grenzen`, `lag_kinderarbeit_grenzen`

namespace AustrianLawLean.LAG.KinderUndJugendschutz

open Grundlagen.Wertung (Wertung)

/-- Personengruppe. -/
inductive Gruppe
  | kind
  | jugendlich
  | erwachsen
  deriving DecidableEq, Repr

/-- § 181 Abs 7 und 8, § 182 Abs 1: Kind bis 15 oder bis zum späteren Ende der Schulpflicht, dann Jugendliche bis 18. Ein unter 15-Jähriger mit beendeter Schulpflicht in Lehre, Ferial- oder Pflichtpraktikum gilt als Jugendlicher.
    @key 20011524/p181/abs7/satz1, 20011524/p181/abs7/z1, 20011524/p181/abs7/z2, 20011524/p181/abs8/satz1, 20011524/p181/abs8/z1, 20011524/p181/abs8/z2, 20011524/p181/abs8/z3, 20011524/p181/abs8/s1, 20011524/p182/abs1/satz1 -/
def lag_gruppe (alter : Nat) (schulpflichtBeendet ausbildungsverhaeltnis : Bool) : Gruppe :=
  if 18 ≤ alter then .erwachsen
  else if alter < 15 then (if schulpflichtBeendet && ausbildungsverhaeltnis then .jugendlich else .kind)
  else if schulpflichtBeendet then .jugendlich else .kind

/-- § 181 Abs 9: Eigene Kinder leben im Haushalt und sind bis zum dritten Grad verwandt oder verschwägert, Stief- oder Wahlkinder, oder die beschäftigende Person ist gesetzlich vertretungsbefugt.
    @key 20011524/p181/abs9/satz1, 20011524/p181/abs9/satz2 -/
def lag_eigenesKind (gemeinsamerHaushalt verwandtBisDrittenGrad stiefOderWahlkind gesetzlichVertreten : Bool) : Bool :=
  gemeinsamerHaushalt && (verwandtBisDrittenGrad || stiefOderWahlkind || gesetzlichVertreten)

/-- Die Art der Beschäftigung eines Kindes. -/
inductive Kinderbeschaeftigung
  | unterrichtOderErziehung
  | leichtImHaushalt
  | leichtImFamilienbetrieb
  | sonstige
  deriving DecidableEq, Repr

/-- § 181 Abs 1 bis 3: Darf das Kind herangezogen werden? Nur zum Unterricht, mit leichten Leistungen im Haushalt (eigene Kinder) oder, ab 13, mit leichten vereinzelten Arbeiten im reinen Familienbetrieb. Dass die Arbeit leicht ist, ist vorausgesetzt; dazu kommen die Zeitgrenzen des Abs 6 (`lag_kindZeitZulaessig`).
    @key 20011524/p181/abs1, 20011524/p181/abs2, 20011524/p181/abs3/satz1, 20011524/p181/abs3/satz2 -/
def lag_kinderarbeitZulaessig (art : Kinderbeschaeftigung) (eigenesKind : Bool) (alter : Nat) (nurFamilie : Bool) : Bool :=
  match art with
  | .unterrichtOderErziehung => true
  | .leichtImHaushalt => eigenesKind
  | .leichtImFamilienbetrieb => eigenesKind && decide (13 ≤ alter) && nurFamilie
  | .sonstige => false

/-- § 181 Abs 4: Ist die Last zu schwer für eine „leichte Arbeit“? Mehr als ein Fünftel des Körpergewichts (Durchschnittswert).
    @key 20011524/p181/abs4/satz2 -/
def lag_lastZuSchwerFuerKind (lastGramm koerpergewichtGramm : Nat) : Bool := decide (koerpergewichtGramm < 5 * lastGramm)

/-- § 181 Abs 6: Ist die Beschäftigung eines eigenen Kindes zeitlich zulässig? Höchstens zwei Stunden, mit Unterricht höchstens sieben; an Schultagen eine Stunde Pause nach Unterrichtsschluss außer beim Botengang (ohne Unterricht entfällt sie); nicht zwischen 19 und 6 Uhr (`beginn`, `ende` in Minuten).
    @key 20011524/p181/abs6/satz2, 20011524/p181/abs6/satz3, 20011524/p181/abs6/satz4 -/
def lag_kindZeitZulaessig (arbeitsStunden unterrichtsStunden beginn ende minutenSeitUnterrichtsschluss : Nat) (nurBotengang : Bool) : Bool :=
  decide (arbeitsStunden ≤ 2) && decide (arbeitsStunden + unterrichtsStunden ≤ 7) &&
    (nurBotengang || unterrichtsStunden == 0 || decide (60 ≤ minutenSeitUnterrichtsschluss)) && decide (360 ≤ beginn) && decide (ende ≤ 1140)

/-- § 183 Abs 2: Ist die Arbeit für Jugendliche verboten? Jede der fünf Gefahren genügt.
    @key 20011524/p183/abs2/satz1, 20011524/p183/abs2/z1, 20011524/p183/abs2/z2, 20011524/p183/abs2/z3, 20011524/p183/abs2/z4, 20011524/p183/abs2/z5, 20011524/p183/abs2/s1 -/
def lag_jugendarbeitVerboten (uebersteigtLeistung schadstoffe strahlen unfallgefahr extremeEinfluesse : Bool) : Bool :=
  uebersteigtLeistung || schadstoffe || strahlen || unfallgefahr || extremeEinfluesse

/-- Die Ausbildung im Sinn des § 183 Abs 4. -/
inductive Ausbildung
  | keine
  | lehre
  | sonstigeMindestensEinJahr
  deriving DecidableEq, Repr

/-- § 183 Abs 4: Darf zu Akkord- oder Prämienarbeit herangezogen werden? Nicht unter 16, in einer Lehre (nach § 182 Abs 1 Satz 2 auch über 18) oder bis 18 in einer sonstigen Ausbildung von mindestens einem Jahr, außer bei der Anschlusslehre (unter 16 offen, Annahme 3) oder fallweise zu Ausbildungszwecken ab 16 ohne Leistungslohn.
    @key 20011524/p183/abs4/satz1, 20011524/p183/abs4/satz2, 20011524/p183/abs4/satz3, 20011524/p182/abs1/satz2 -/
def lag_akkordZulaessig (alter : Nat) (ausbildung : Ausbildung) (anschlusslehre fallweiseZurAusbildung leistungsbezogenerLohn : Bool) : Wertung :=
  if anschlusslehre then (if alter < 16 then .offen else .ja)
  else if ausbildung = .lehre || (ausbildung = .sonstigeMindestensEinJahr && decide (alter < 18)) then .ofBool (decide (16 ≤ alter) && fallweiseZurAusbildung && !leistungsbezogenerLohn)
  else .ofBool (decide (16 ≤ alter))

/-- § 183 Abs 7 bis 9: Verbotene Behandlung: Geldtransport außerhalb des Betriebes in eigener Verantwortung, körperliche Züchtigung, erhebliche wörtliche Beleidigung, Disziplinargeldstrafe.
    @key 20011524/p183/abs7, 20011524/p183/abs8, 20011524/p183/abs9 -/
def lag_verboteneBehandlung (hoherWertAusserhalb zuechtigung beleidigung geldstrafe : Bool) : Bool :=
  hoherWertAusserhalb || zuechtigung || beleidigung || geldstrafe

/-- § 184 Abs 1: Sind die sechs Angaben vollständig?
    @key 20011524/p184/abs1/satz1, 20011524/p184/abs1/z1, 20011524/p184/abs1/z2, 20011524/p184/abs1/z3, 20011524/p184/abs1/z4, 20011524/p184/abs1/z5, 20011524/p184/abs1/z6 -/
def lag_jugendaufzeichnungVollstaendig (person vertreter eintritt art stundenUndLohn wochenfreizeit : Bool) : Bool :=
  person && vertreter && eintritt && art && stundenUndLohn && wochenfreizeit

/-- § 184 Abs 2: Im Betrieb mit dauernd weniger als fünf Arbeitnehmern kann der Kollektivvertrag abweichen.
    @key 20011524/p184/abs2 -/
def lag_jugendaufzeichnungKvAbweichung (beschaeftigte : Nat) (kv : Bool) : Bool := decide (beschaeftigte < 5) && kv

/-- **Kind oder Jugendliche:** die Grenze bei 15 Jahren oder dem späteren Ende der Schulpflicht, die Ausnahme für Lehre und Praktikum, und wer ein eigenes Kind ist. -/
theorem lag_kind_grenzen :
    lag_gruppe 14 false false = .kind ∧ lag_gruppe 14 true true = .jugendlich ∧ lag_gruppe 14 true false = .kind ∧
      lag_gruppe 15 false false = .kind ∧ lag_gruppe 15 true false = .jugendlich ∧ lag_gruppe 17 true false = .jugendlich ∧
      lag_gruppe 18 false false = .erwachsen ∧ lag_eigenesKind false true false false = false ∧
      lag_eigenesKind true false false true = true ∧ lag_eigenesKind true false false false = false := by decide

/-- **Kinderarbeit:** zwei Stunden, sieben zusammen, Pause nach der Schule, 6 bis 19 Uhr. -/
theorem lag_kinderarbeit_grenzen :
    lag_kindZeitZulaessig 2 5 360 1140 60 false = true ∧ lag_kindZeitZulaessig 2 6 360 1140 60 false = false ∧
      lag_kindZeitZulaessig 3 0 360 600 60 false = false ∧ lag_kindZeitZulaessig 1 5 359 600 60 false = false ∧
      lag_kindZeitZulaessig 1 5 360 1141 60 false = false ∧ lag_kindZeitZulaessig 1 5 900 960 59 false = false ∧
      lag_kindZeitZulaessig 1 5 900 960 0 true = true ∧ lag_kindZeitZulaessig 2 0 900 960 0 false = true ∧ lag_kinderarbeitZulaessig .leichtImFamilienbetrieb true 13 true = true ∧
      lag_kinderarbeitZulaessig .leichtImFamilienbetrieb true 12 true = false ∧
      lag_kinderarbeitZulaessig .leichtImFamilienbetrieb true 13 false = false ∧
      lag_kinderarbeitZulaessig .sonstige true 14 true = false ∧ lag_kinderarbeitZulaessig .leichtImHaushalt false 14 true = false ∧
      lag_lastZuSchwerFuerKind 8000 40000 = false ∧ lag_lastZuSchwerFuerKind 8001 40000 = true := by decide

/-- **Akkord:** ab 16 ohne Ausbildung erlaubt, in der Lehre nur fallweise ohne Leistungslohn. -/
theorem lag_akkord_grenzen :
    lag_akkordZulaessig 15 .keine false false false = .nein ∧ lag_akkordZulaessig 16 .keine false false false = .ja ∧
      lag_akkordZulaessig 19 .lehre false false false = .nein ∧ lag_akkordZulaessig 16 .lehre false true false = .ja ∧
      lag_akkordZulaessig 16 .lehre false true true = .nein ∧ lag_akkordZulaessig 15 .lehre false true false = .nein ∧
      lag_akkordZulaessig 16 .lehre true false true = .ja ∧ lag_akkordZulaessig 15 .lehre true false true = .offen ∧
      lag_akkordZulaessig 17 .sonstigeMindestensEinJahr false false false = .nein ∧
      lag_akkordZulaessig 18 .sonstigeMindestensEinJahr false false false = .ja := by decide

/-- Eigenes Kind, Unterricht und die Verbote für Jugendliche: jede Gefahr genügt allein. -/
theorem lag_jugend_verbote_einzeln :
    lag_eigenesKind true true false false = true ∧
      lag_kinderarbeitZulaessig .unterrichtOderErziehung false 10 false = true ∧
      lag_jugendarbeitVerboten true false false false false = true ∧
      lag_jugendarbeitVerboten false true false false false = true ∧
      lag_jugendarbeitVerboten false false true false false = true ∧
      lag_jugendarbeitVerboten false false false true false = true ∧
      lag_jugendarbeitVerboten false false false false true = true ∧
      lag_jugendarbeitVerboten false false false false false = false := by decide

/-- Verbotene Behandlung: jede Form genügt allein. -/
theorem lag_jugend_behandlung :
    lag_verboteneBehandlung true false false false = true ∧ lag_verboteneBehandlung false true false false = true ∧
      lag_verboteneBehandlung false false true false = true ∧ lag_verboteneBehandlung false false false true = true ∧
      lag_verboteneBehandlung false false false false = false := by decide

/-- Die Aufzeichnung braucht alle sechs Angaben; die Abweichung durch Kollektivvertrag unter fünf Beschäftigten. -/
theorem lag_jugend_aufzeichnung :
    lag_jugendaufzeichnungVollstaendig true true true true true true = true ∧
      lag_jugendaufzeichnungVollstaendig false true true true true true = false ∧
      lag_jugendaufzeichnungVollstaendig true false true true true true = false ∧
      lag_jugendaufzeichnungVollstaendig true true false true true true = false ∧
      lag_jugendaufzeichnungVollstaendig true true true false true true = false ∧
      lag_jugendaufzeichnungVollstaendig true true true true false true = false ∧
      lag_jugendaufzeichnungVollstaendig true true true true true false = false ∧
      lag_jugendaufzeichnungKvAbweichung 4 true = true ∧ lag_jugendaufzeichnungKvAbweichung 5 true = false ∧
      lag_jugendaufzeichnungKvAbweichung 4 false = false := by decide

end AustrianLawLean.LAG.KinderUndJugendschutz

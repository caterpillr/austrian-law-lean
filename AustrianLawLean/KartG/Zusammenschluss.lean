/-!
# Kartellgesetz 2005: Zusammenschlusstatbestände und Medienzusammenschlüsse (§§ 7, 8 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 7 (`NOR40146403`) und § 8
(`NOR40277131`, in dieser Fassung seit 24. April 2026). Eine Abfrage mit `--datum 2028-01-01` liefert für beide Paragraphen
dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Fassung vor dem 24. April 2026 wird hier nicht
modelliert.

Zitate:
* **§ 7 Abs 1 KartG:** „Als Zusammenschluss im Sinn dieses Bundesgesetzes gelten 1. der Erwerb eines Unternehmens, ganz oder zu einem
  wesentlichen Teil, durch einen Unternehmer, insbesondere durch Verschmelzung oder Umwandlung, 2. der Erwerb eines Rechts durch
  einen Unternehmer an der Betriebsstätte eines anderen Unternehmers durch Betriebsüberlassungs- oder Betriebsführungsverträge,
  3. der unmittelbare oder mittelbare Erwerb von Anteilen an einer Gesellschaft, die Unternehmer ist, durch einen anderen Unternehmer
  sowohl dann, wenn dadurch ein Beteiligungsgrad von 25%, als auch dann, wenn dadurch ein solcher von 50% erreicht oder überschritten
  wird, 4. das Herbeiführen der Personengleichheit von mindestens der Hälfte der Mitglieder der zur Geschäftsführung berufenen Organe
  oder der Aufsichtsräte von zwei oder mehreren Gesellschaften, die Unternehmer sind, 5. jede sonstige Verbindung von Unternehmen, auf
  Grund deren ein Unternehmer unmittelbar oder mittelbar einen beherrschenden Einfluss auf ein anderes Unternehmen ausüben kann.“
* **§ 7 Abs 2 KartG:** „Als Zusammenschluss gilt auch die Gründung eines Gemeinschaftsunternehmens, das auf Dauer alle Funktionen einer
  selbständigen wirtschaftlichen Einheit erfüllt.“
* **§ 7 Abs 4 KartG:** „Gehören alle beteiligten Unternehmen einem Konzern (§ 15 Aktiengesetz 1965, BGBl. Nr. 98, § 115 des Gesetzes
  über Gesellschaften mit beschränkter Haftung, RGBl. Nr. 58/1906) an, so liegt kein Zusammenschluss vor.“
* **§ 8 Abs 1 KartG:** „Ein Zusammenschluss ist ein Medienzusammenschluss, wenn mindestens zwei der beteiligten Unternehmer
  beziehungsweise Unternehmen zu einer der folgenden Gruppen gehören: 1. Medienunternehmen oder Mediendienste (§ 1 Abs. 1 Z 6 und 7
  Mediengesetz, BGBl. Nr. 314/1981), 2. Medienhilfsunternehmen (Abs. 2) oder 3. Unternehmen, die an einem Medienunternehmen,
  Mediendienst oder Medienhilfsunternehmen einzeln oder gemeinsam mittelbar oder unmittelbar zu mindestens 25% beteiligt sind.“
* **§ 8 Abs 3 KartG:** „Ein Zusammenschluss ist ein Medienzusammenschluss auch dann, wenn nur eines der beteiligten Unternehmen zu den
  im Abs. 1 Z 1 bis 3 aufgezählten Unternehmen gehört und an mindestens einem weiteren am Zusammenschluss beteiligten Unternehmen ein
  oder mehrere Medienunternehmen, Mediendienste oder Medienhilfsunternehmen mittelbar oder unmittelbar insgesamt zu mindestens 25%
  beteiligt sind.“
* **§ 8 Abs 4 KartG:** „Ein Zusammenschluss ist ein Medienzusammenschluss überdies, wenn nur eines der beteiligten Unternehmen ein
  Mediendiensteanbieter gemäß Art. 2 Z 2 des Europäischen Medienfreiheitsgesetzes oder ein Anbieter einer Online-Plattform gemäß Art. 2
  Z 9 des Europäischen Medienfreiheitsgesetzes, die Zugang zu Medieninhalten bietet, ist (einseitiger Medienzusammenschluss).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §7" --gericht Justiz --text`: Treffer zum Zusammenschlusstatbestand vor allem zu
Gemeinschaftsunternehmen und Beteiligungserwerb; keiner betrifft die hier gerechneten Schwellen und Zählungen im Wortlaut. Zu § 8 wurde
nicht eigens abgefragt (neuer Wortlaut seit 2026). Der OGH sagt zum beteiligten Unternehmen bei der Gründung eines
Gemeinschaftsunternehmens (RS0128934, zu § 9 KartG): »Bei der Gründung eines Gemeinschaftsunternehmens gelten alle Gründer als
Beteiligte, nicht aber das Gemeinschaftsunternehmen, besteht dieses doch noch nicht und erzielt auch noch keinen Umsatz.« (siehe
`KartG.Anmeldeschwellen`, dort wird die Liste der Beteiligten vom Aufrufer gebildet).

## Modellannahmen

* Die Tatbestände des § 7 Abs 1 sind **Eingaben** in der Form, die das Gesetz zählt: ein Beteiligungsgrad vorher und nachher (in
  Promille, 25 % sind 250), die Zahl der personengleichen Mitglieder gegenüber der Zahl der Mitglieder des Organs, und Schalter für
  Erwerb eines Unternehmens, Betriebsüberlassung, beherrschenden Einfluss und Gemeinschaftsunternehmen. Ob etwas „ganz oder zu einem
  wesentlichen Teil“ erworben wird oder ein „beherrschender Einfluss“ besteht, entscheidet der Aufrufer.
* Z 3 greift, wenn der Beteiligungsgrad durch den Erwerb von unter 25 % auf mindestens 25 % oder von unter 50 % auf mindestens 50 %
  steigt (Lesart: „dadurch“ heißt: der Erwerb führt die Schwelle erst herbei). Ein Erwerb, bei dem der Unternehmer schon vorher 25 %
  oder 50 % hatte, ist für diese Schwelle kein Zusammenschluss.
* Z 4 braucht das „Herbeiführen“ der Personengleichheit (Schalter `herbeigefuehrt`) und mindestens die Hälfte der Mitglieder des
  Organs.
* Das Konzernprivileg des Abs 4 (alle Beteiligten im selben Konzern, kein Zusammenschluss) geht allen Tatbeständen vor.
* § 8: Abs 1 und Abs 3 sind gerechnet (Zahl der Beteiligten in den Gruppen Z 1 bis 3; ein weiterer Beteiligter, an dem Medienunternehmen
  mit mindestens 25 % beteiligt sind). Abs 4 (einseitiger Medienzusammenschluss) gilt nur, wenn Abs 1 und 3 nicht zutreffen (Lesart:
  „überdies“; der Wortlaut sagt nicht, was bei Zusammentreffen gilt).

## Befunde

* Die Schwellen 25 % und 50 % sind einzeln gemeint: Wer von 20 % auf 30 % steigt, überschreitet die 25 %, wer von 30 % auf 40 %
  steigt, erfüllt keine Schwelle, wer von 40 % auf 55 % steigt, die 50 % (`anteilserwerb_beispiele`).
* Ein Zusammenschluss entsteht nie zwischen Konzernunternehmen (`konzern_kein_zusammenschluss`).
* Ein Unternehmen allein macht keinen Medienzusammenschluss nach Abs 1, wohl aber, wenn an einem weiteren Beteiligten Medienunternehmen zu
  25 % beteiligt sind (Abs 3, `medien_beispiele`).
* **Ausgewiesen:** `konzern_kein_zusammenschluss` entfaltet die erste Zeile von `tatbestaende` (das Konzernprivileg steht davor); Inhalt haben die Schwellen und Beispiele (`anteilserwerb_beispiele`, `tatbestaende_beispiele`, `medien_beispiele`).

## Nicht modelliert

* @nicht-modelliert 20004174/p7/abs2/satz2: Anmerkung zum aufgehobenen Abs 3.
* @nicht-modelliert 20004174/p8/abs2: Liste der Medienhilfsunternehmen. Die Art des Beteiligten ist Eingabe (`MedienArt`).
* Die Bestimmung von „wesentlichem Teil“, „beherrschendem Einfluss“ und „auf Dauer alle Funktionen einer selbständigen wirtschaftlichen
  Einheit“, mittelbarer Erwerb (die Berechnung der Anteile über Stufen), Abs 3 (aufgehoben), die Begriffe des Mediengesetzes und des
  Europäischen Medienfreiheitsgesetzes, die Prüfung im Einzelnen (siehe `KartG.Pruefverfahren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 KartG, OGH RS0128934 | `konzern_kein_zusammenschluss`, `anteilserwerb_beispiele`, `tatbestaende_beispiele`, `medien_beispiele`

namespace AustrianLawLean.KartG.Zusammenschluss

/-- § 7 Abs 1 und 2 KartG: Die Tatbestände eines Zusammenschlusses. -/
inductive Tatbestand where
  /-- Z 1: Erwerb eines Unternehmens ganz oder zu einem wesentlichen Teil. -/
  | unternehmenserwerb
  /-- Z 2: Erwerb eines Rechts an der Betriebsstätte durch Betriebsüberlassungs- oder Betriebsführungsvertrag. -/
  | betriebsueberlassung
  /-- Z 3: Erwerb von Anteilen, durch den ein Beteiligungsgrad von 25 % erreicht oder überschritten wird. -/
  | anteile25
  /-- Z 3: Erwerb von Anteilen, durch den ein Beteiligungsgrad von 50 % erreicht oder überschritten wird. -/
  | anteile50
  /-- Z 4: Herbeiführen der Personengleichheit von mindestens der Hälfte der Mitglieder der Organe. -/
  | personengleichheit
  /-- Z 5: sonstige Verbindung mit beherrschendem Einfluss. -/
  | beherrschenderEinfluss
  /-- Abs 2: Gründung eines Gemeinschaftsunternehmens, das auf Dauer alle Funktionen einer selbständigen wirtschaftlichen Einheit erfüllt. -/
  | gemeinschaftsunternehmen
  deriving DecidableEq, Repr

/-- Die Merkmale eines Vorgangs für § 7 KartG. Beteiligungsgrade in Promille. -/
structure Vorgang where
  /-- Z 1: Erwerb eines Unternehmens, ganz oder zu einem wesentlichen Teil. -/
  unternehmenserwerb : Bool := false
  /-- Z 2: Recht an der Betriebsstätte eines anderen durch Betriebsüberlassungs- oder Betriebsführungsvertrag. -/
  betriebsueberlassung : Bool := false
  /-- Z 3: Beteiligungsgrad des Erwerbers an der Gesellschaft vor dem Erwerb (Promille, unmittelbar und mittelbar). -/
  beteiligungVorher : Nat := 0
  /-- Z 3: Beteiligungsgrad nach dem Erwerb (Promille). -/
  beteiligungNachher : Nat := 0
  /-- Z 4: Die Personengleichheit wird durch den Vorgang herbeigeführt. -/
  herbeigefuehrt : Bool := false
  /-- Z 4: Zahl der personengleichen Mitglieder des Organs (Geschäftsführung oder Aufsichtsrat). -/
  gleicheMitglieder : Nat := 0
  /-- Z 4: Zahl aller Mitglieder des Organs. -/
  mitgliederGesamt : Nat := 0
  /-- Z 5: Ein Unternehmer kann auf ein anderes Unternehmen beherrschenden Einfluss ausüben. -/
  beherrschenderEinfluss : Bool := false
  /-- Abs 2: Gründung eines Vollfunktions-Gemeinschaftsunternehmens. -/
  gemeinschaftsunternehmen : Bool := false
  /-- Abs 4: Alle beteiligten Unternehmen gehören einem Konzern an. -/
  alleImKonzern : Bool := false
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Z 3 KartG: Die Schwelle `s` (Promille) wird durch den Erwerb erreicht oder überschritten: vorher darunter, nachher mindestens so viel.
    * @key 20004174/p7/abs1/z3 -/def schwelleErreicht (vorher nachher s : Nat) : Bool :=
  decide (vorher < s) && decide (s ≤ nachher)

/-- § 7 Abs 1 Z 4 KartG: Mindestens die Hälfte der Mitglieder des Organs ist personengleich (`2 * gleiche ≥ gesamt`, bei mindestens einem Mitglied).
    * @key 20004174/p7/abs1/z4 -/def haelfteGleich (gleiche gesamt : Nat) : Bool :=
  decide (0 < gesamt) && decide (gesamt ≤ 2 * gleiche)

/-- § 7 KartG: Die erfüllten Tatbestände eines Vorgangs. Das Konzernprivileg des Abs 4 geht vor: dann ist die Liste leer.
    * @key 20004174/p7/abs1, 20004174/p7/abs2/satz1, 20004174/p7/abs4 -/def tatbestaende (v : Vorgang) : List Tatbestand :=
  if v.alleImKonzern then []
  else
    (if v.unternehmenserwerb then [Tatbestand.unternehmenserwerb] else []) ++
    (if v.betriebsueberlassung then [Tatbestand.betriebsueberlassung] else []) ++
    (if schwelleErreicht v.beteiligungVorher v.beteiligungNachher 250 then [Tatbestand.anteile25] else []) ++
    (if schwelleErreicht v.beteiligungVorher v.beteiligungNachher 500 then [Tatbestand.anteile50] else []) ++
    (if v.herbeigefuehrt && haelfteGleich v.gleicheMitglieder v.mitgliederGesamt then [Tatbestand.personengleichheit] else []) ++
    (if v.beherrschenderEinfluss then [Tatbestand.beherrschenderEinfluss] else []) ++
    (if v.gemeinschaftsunternehmen then [Tatbestand.gemeinschaftsunternehmen] else [])

/-- § 7 KartG: Der Vorgang ist ein Zusammenschluss, wenn mindestens ein Tatbestand erfüllt ist und das Konzernprivileg nicht greift. -/
def istZusammenschluss (v : Vorgang) : Bool :=
  !(tatbestaende v).isEmpty

/-- § 8 Abs 1 und 2 KartG: Die Art eines Beteiligten für die Medienzusammenschlüsse. -/
inductive MedienArt where
  /-- Weder Medienunternehmen, Mediendienst noch Medienhilfsunternehmen. -/
  | keine
  /-- Medienunternehmen oder Mediendienst (Abs 1 Z 1). -/
  | medienunternehmen
  /-- Medienhilfsunternehmen (Abs 1 Z 2, Abs 2). -/
  | medienhilfsunternehmen
  deriving DecidableEq, Repr

/-- § 8 KartG: Ein Beteiligter am Zusammenschluss, soweit es für die Medienzusammenschlüsse darauf ankommt. -/
structure Medienbezug where
  /-- Art des Beteiligten (Abs 1 Z 1 und Z 2). -/
  art : MedienArt := .keine
  /-- Abs 1 Z 3: Der Beteiligte ist an einem Medienunternehmen, Mediendienst oder Medienhilfsunternehmen zu mindestens 25 % beteiligt. -/
  haeltBeteiligung25 : Bool := false
  /-- Abs 3: An dem Beteiligten sind Medienunternehmen, Mediendienste oder Medienhilfsunternehmen zu mindestens 25 % beteiligt. -/
  gehoertZuMindestens25 : Bool := false
  /-- Abs 4: Der Beteiligte ist Mediendiensteanbieter oder Anbieter einer Online-Plattform mit Zugang zu Medieninhalten nach dem Europäischen
      Medienfreiheitsgesetz. -/
  mediendiensteanbieter : Bool := false
  deriving DecidableEq, Repr

/-- § 8 Abs 1 KartG: Der Beteiligte gehört zu einer der Gruppen Z 1 bis 3.
    * @key 20004174/p8/abs1 -/def Medienbezug.inGruppe (m : Medienbezug) : Bool :=
  decide (m.art ≠ .keine) || m.haeltBeteiligung25

/-- Die Art des Medienzusammenschlusses. -/
inductive Medienzusammenschluss where
  /-- Kein Medienzusammenschluss. -/
  | keiner
  /-- Medienzusammenschluss nach § 8 Abs 1 oder Abs 3. -/
  | abs1bis3
  /-- Einseitiger Medienzusammenschluss nach § 8 Abs 4. -/
  | einseitig
  deriving DecidableEq, Repr

/-- § 8 KartG: Die Art des Medienzusammenschlusses. Abs 1: mindestens zwei Beteiligte in den Gruppen Z 1 bis 3. Abs 3: genau einer in den Gruppen
    und ein weiterer Beteiligter, an dem Medienunternehmen zu mindestens 25 % beteiligt sind. Abs 4: sonst, wenn genau ein Beteiligter
    Mediendiensteanbieter ist.
    * @key 20004174/p8/abs1, 20004174/p8/abs3, 20004174/p8/abs4 -/def klassifiziere (bs : List Medienbezug) : Medienzusammenschluss :=
  let inGruppe := (bs.filter Medienbezug.inGruppe).length
  let weitererMitBeteiligung := bs.any (fun m => !m.inGruppe && m.gehoertZuMindestens25)
  if 2 ≤ inGruppe then .abs1bis3
  else if inGruppe = 1 && weitererMitBeteiligung then .abs1bis3
  else if (bs.filter Medienbezug.mediendiensteanbieter).length = 1 then .einseitig
  else .keiner

/-- Das Konzernprivileg (§ 7 Abs 4): Gehören alle Beteiligten einem Konzern an, gibt es keinen Zusammenschluss, welcher Tatbestand auch vorliegt. -/
theorem konzern_kein_zusammenschluss (v : Vorgang) (h : v.alleImKonzern = true) : istZusammenschluss v = false := by
  simp [istZusammenschluss, tatbestaende, h]

/-- Beispiele zu § 7 Abs 1 Z 3: 20 % auf 30 % überschreitet die 25 %-Schwelle, 30 % auf 40 % keine, 40 % auf 55 % die 50 %-Schwelle, 10 % auf 55 % beide
    zugleich; 25 % auf 25 % ist kein Erwerb über der Schwelle. Z 4: drei von fünf Mitgliedern sind mehr als die Hälfte, zwei von fünf nicht, zwei von vier
    genau die Hälfte. -/
theorem anteilserwerb_beispiele :
    tatbestaende { beteiligungVorher := 200, beteiligungNachher := 300 } = [.anteile25] ∧
    tatbestaende { beteiligungVorher := 300, beteiligungNachher := 400 } = [] ∧
    tatbestaende { beteiligungVorher := 400, beteiligungNachher := 550 } = [.anteile50] ∧
    tatbestaende { beteiligungVorher := 100, beteiligungNachher := 550 } = [.anteile25, .anteile50] ∧
    tatbestaende { beteiligungVorher := 250, beteiligungNachher := 250 } = [] ∧
    haelfteGleich 3 5 = true ∧ haelfteGleich 2 5 = false ∧ haelfteGleich 2 4 = true ∧ haelfteGleich 0 0 = false := by
  decide

/-- Nicht-Leerheit: Jeder Tatbestand kommt in einem Beispiel vor, und die Gesamtfunktion unterscheidet „Zusammenschluss“ und „keiner“. -/
theorem tatbestaende_beispiele :
    tatbestaende { unternehmenserwerb := true } = [.unternehmenserwerb] ∧
    tatbestaende { betriebsueberlassung := true } = [.betriebsueberlassung] ∧
    tatbestaende { herbeigefuehrt := true, gleicheMitglieder := 2, mitgliederGesamt := 4 } = [.personengleichheit] ∧
    tatbestaende { herbeigefuehrt := false, gleicheMitglieder := 4, mitgliederGesamt := 4 } = [] ∧
    tatbestaende { beherrschenderEinfluss := true } = [.beherrschenderEinfluss] ∧
    tatbestaende { gemeinschaftsunternehmen := true } = [.gemeinschaftsunternehmen] ∧
    istZusammenschluss { unternehmenserwerb := true } = true ∧
    istZusammenschluss {} = false ∧
    istZusammenschluss { unternehmenserwerb := true, alleImKonzern := true } = false := by
  decide

/-- Beispiele zu § 8: Zwei Medienunternehmen (Abs 1); ein Medienhilfsunternehmen allein ist keiner; mit einem weiteren Beteiligten, an dem ein Medienunternehmen
    zu 25 % beteiligt ist, schon (Abs 3); ein einziger Mediendiensteanbieter ist ein einseitiger Medienzusammenschluss (Abs 4); sind zwei Beteiligte
    Medienunternehmen und zugleich Mediendiensteanbieter, gilt schon Abs 1. -/
theorem medien_beispiele :
    klassifiziere [⟨.medienunternehmen, false, false, false⟩, ⟨.medienunternehmen, false, false, false⟩] = .abs1bis3 ∧
    klassifiziere [⟨.medienhilfsunternehmen, false, false, false⟩, ⟨.keine, false, false, false⟩] = .keiner ∧
    klassifiziere [⟨.medienhilfsunternehmen, false, false, false⟩, ⟨.keine, false, true, false⟩] = .abs1bis3 ∧
    klassifiziere [⟨.keine, false, false, true⟩, ⟨.keine, false, false, false⟩] = .einseitig ∧
    klassifiziere [⟨.medienunternehmen, false, false, true⟩, ⟨.medienunternehmen, false, false, true⟩] = .abs1bis3 := by
  decide

end AustrianLawLean.KartG.Zusammenschluss

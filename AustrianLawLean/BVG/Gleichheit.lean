import AustrianLawLean.StGG.Grundrechte
import AustrianLawLean.EMRK.Diskriminierung

/-!
# Gleichheit vor dem Gesetz und Diskriminierungsverbote (Art 7 Abs 1 B-VG, BVG gegen rassische Diskriminierung)

Fassung: RIS, 10. Dezember 2026 (AP 191, Lauf 2), CC BY 4.0. Bundes-Verfassungsgesetz (Gesetzesnummer 10000138): Art 7 `NOR40152496`.
Bundesverfassungsgesetz zur Durchführung des Internationalen Übereinkommens über die Beseitigung aller Formen rassischer Diskriminierung
(Gesetzesnummer 10000533, BGBl. Nr. 390/1973): § 0 `NOR11000535`, Art I `NOR12007758`, Art II `NOR12007759`, Art III `NOR12007760`.

* **Art 7 Abs 1 B-VG:** „(1) Alle Staatsbürger sind vor dem Gesetz gleich. Vorrechte der Geburt, des Geschlechtes, des Standes, der Klasse und des
  Bekenntnisses sind ausgeschlossen. Niemand darf wegen seiner Behinderung benachteiligt werden. Die Republik (Bund, Länder und Gemeinden)
  bekennt sich dazu, die Gleichbehandlung von behinderten und nichtbehinderten Menschen in allen Bereichen des täglichen Lebens zu gewährleisten.“
  (Abs 2 bis 4: `BVG/Gleichstellung.lean`.)
* **BVG Rassendiskriminierung Art I:** „(1) Jede Form rassischer Diskriminierung ist – auch soweit ihr nicht bereits Art. 7 des
  Bundes-Verfassungsgesetzes in der Fassung von 1929 und Art. 14 der Konvention zum Schutz der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958,
  entgegenstehen – verboten. Gesetzgebung und Vollziehung haben jede Unterscheidung aus dem alleinigen Grund der Rasse, der Hautfarbe, der Abstammung
  oder der nationalen oder ethnischen Herkunft zu unterlassen. (2) Abs. 1 hindert nicht, österreichischen Staatsbürgern besondere Rechte
  einzuräumen oder besondere Verpflichtungen aufzuerlegen, soweit dem Art. 14 der Konvention zum Schutz der Menschenrechte und Grundfreiheiten
  nicht entgegensteht.“ Art II: Das Habsburg-Gesetz und Art 60 Abs 3 B-VG bleiben unberührt. Art III: Mit der Vollziehung ist die Bundesregierung
  betraut (beide hier nicht modelliert).

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art7" --gericht Vfgh`, 3432 Treffer; `ris.py judikatur "BVG-Rassendiskriminierung ArtI Abs1"`, 1096 Treffer;
gelesen sind die unten zitierten Rechtssätze und Entscheidungstexte):

* **VfGH G230/2021** (ECLI:AT:VFGH:2022:G230.2021, 30. 6. 2022), im Wortlaut: „Nur besonders schwerwiegende Gründe vermögen eine gesetzliche
  Ungleichbehandlung zu rechtfertigen, die an diskriminierungsverdächtigen Merkmalen anknüpft, wie sie in Art7 Abs1 Satz 2 B-VG oder auch in
  Art14 EMRK enthalten sind.“ Das trägt den Maßstab bei den Merkmalen des Satzes 2 (`Grundlage.besondersSchwerwiegend`).
* **VfGH E1909/2025** (7. 10. 2025, ECLI:AT:VFGH:2025:E1909.2025): „Art7 Abs1 Satz 3 B‑VG enthält ein Diskriminierungsverbot nicht nur
  gegenüber Staatsbürgern, sondern gegenüber Jedermann“; „staatliche Regelungen, die zu einer Benachteiligung behinderter Menschen führen, [bedürfen]
  einer besonderen sachlichen Rechtfertigung“ (sinngemäß aus den Randzahlen 27 bis 31 des Entscheidungstexts; Klammer vom Modell). Das trägt den
  Personenkreis „Jedermann“ und den Maßstab beim Merkmal Behinderung (`Grundlage.besondereSachlicheRechtfertigung`). **VfGH E151/2026**
  (ECLI:AT:VFGH:2026:E151.2026, 2. 10. 2026): Verletzung im Recht auf Gleichbehandlung von behinderten Menschen bei Abweisung der Verleihung wegen
  fehlender Deutsch- und Grundkenntnisnachweise (§ 10a Abs 2 Z 3 StbG): `Faelle/ZugangZumAmt.lean`, `Praxisfaelle/StaatsbuergerschaftBehinderung.lean`.
* **VfGH E4248/2017 ua** (ECLI:AT:VFGH:2018:E4248.2017): „Keine Bedenken im Hinblick auf Art14 iVm Art8 EMRK sowie das Recht auf Gleichbehandlung
  von Fremden untereinander“; das RIS führt diesen Rechtssatz unter der Norm „BVG-Rassendiskriminierung ArtI Abs1“ (Normenkette der Redaktion, keine Aussage des VfGH
  über den Inhalt des Art I; ein Rechtssatz zu Art I Abs 2 BVG ist **nicht gefunden**, `ris.py judikatur "BVG-Rassendiskriminierung ArtI Abs2"`: 0 Treffer).
* **VfGH G244/09 ua** (ECLI:AT:VFGH:2009:G244.2009, 16. 12. 2009, zu § 57 NAG), im Wortlaut: „Keine Unsachlichkeit der Regelung iSd ArtI Abs1 BVG-Rassendiskriminierung.“ und „… ein die
  aufenthaltsrechtliche Ungleichbehandlung rechtfertigender Unterschied im Tatsächlichen vorliegt.“ Der VfGH prüft hier die Differenzierung zwischen Fremden (Familienangehörige von
  Österreichern) auf Sachlichkeit am Art I Abs 1 BVG; siehe Spannung.
* **VfGH G129/2026 ua** (ECLI:AT:VFGH:2026:G129.2026, 7. 10. 2026, § 10 Z 1a RATG): Sachlichkeitsgebot bei pauschalierenden Regelungen; das Modell
  verwendet für Satz 1 nur die Prüffrage „sachlich gerechtfertigt?“ (wie `StGG.Grundrechte.gleichheit_pruefe`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Tatsachen (`Bool`): ob eine Person Staatsbürger ist, ob die Maßnahme unterscheidet. Wertungen (`Wertung`, Voreinstellung `offen`):
Vergleichbarkeit der Lagen, Rechtfertigung, „alleiniger Grund“ (BVG), ob eine Unterscheidung ein Staatsbürger-Vorrecht im Sinn des Art I Abs 2 BVG
ist und ob ihr Art 14 EMRK entgegensteht. Das Ergebnis hat den Ausgang `Ergebnis.offen` mit der Stufe, an der es hängt.

**Geschlossene Merkmalsliste, kein Umkehrschluss:** `Merkmal` ist die geschlossene Aufzählung des Wortlauts (Art 7 Abs 1 Satz 2 und 3, Art I Abs 1
BVG). Die Anknüpfung ist `Option Merkmal`: `none` heißt „kein Merkmal der Liste“ und führt **nicht** zu „erlaubt“, sondern zur allgemeinen
Gleichheitsprüfung des Satzes 1 (Sachlichkeit, `StGG.Grundrechte.gleichheit_pruefe`). Das ist **Lesart**: Der Wortlaut des Satzes 2 zählt nicht
ausdrücklich abschließend auf, und Art 14 EMRK nennt „insbesondere“ und „sonstigen Status“ (offene Liste, `EMRK/Diskriminierung.lean`); die Liste
des Modells ist die der **gelesenen** Merkmale, nicht die Behauptung, andere Merkmale seien gleichgültig.

**Personenkreis (Lesart, nicht entschieden):** Satz 1 spricht von „Staatsbürgern“. Satz 3 gilt nach E1909/2025 für „Jedermann“, das BVG nach
seinem Wortlaut für „jede Form rassischer Diskriminierung“. Für Satz 2 (Geburt, Geschlecht, Stand, Klasse, Bekenntnis) ist der Personenkreis für
Nicht-Staatsbürger in den gelesenen Quellen **nicht entschieden**: das Modell setzt `offen` (`Merkmal.betrifft`), ein Nicht-Staatsbürger bekommt hier
weder „verboten“ noch „erlaubt“ allein aus der Staatsbürgerschaft.

## Spannungen

### Satz 2 spricht von „ausgeschlossenen“ Vorrechten, der VfGH lässt eine Rechtfertigung durch besonders schwerwiegende Gründe zu
**Art:** Einschränkung

**Wortlaut:** Art 7 Abs 1 Satz 2 B-VG „Vorrechte der Geburt, des Geschlechtes, des Standes, der Klasse und des Bekenntnisses sind ausgeschlossen.“
(`NOR40152496`)

**Rechtsprechung:** VfGH G230/2021, 30. 6. 2022: „Nur besonders schwerwiegende Gründe vermögen eine gesetzliche Ungleichbehandlung zu
rechtfertigen, die an diskriminierungsverdächtigen Merkmalen anknüpft, wie sie in Art7 Abs1 Satz 2 B-VG oder auch in Art14 EMRK enthalten sind.“

**Modell:** Das Modell folgt der Rechtsprechung: Bei einem Merkmal des Satzes 2 ist `erlaubt` mit `Grundlage.besondersSchwerwiegend` möglich
(`satz2_rechtfertigung_moeglich`). Allein nach dem Wortlaut wäre jedes Vorrecht „ausgeschlossen“; das Modell kennt diese Lesart nicht.

### Das BVG verbietet „jede Unterscheidung aus dem alleinigen Grund“ der Herkunft, der VfGH prüft Differenzierungen zwischen Fremden auf Sachlichkeit
**Art:** Ergänzung

**Wortlaut:** Art I Abs 1 Satz 2 BVG „Gesetzgebung und Vollziehung haben jede Unterscheidung aus dem alleinigen Grund der Rasse, der Hautfarbe, der Abstammung oder der nationalen oder
ethnischen Herkunft zu unterlassen.“ (`NOR12007758`)

**Rechtsprechung:** VfGH G244/09 ua, 16. 12. 2009: „Keine Unsachlichkeit der Regelung iSd ArtI Abs1 BVG-Rassendiskriminierung.“; VfGH E4248/2017 ua, 10. 10. 2018: „Der VfGH kann in der
Differenzierung zwischen Asylberechtigten und subsidiär Schutzberechtigten keine unsachliche Ungleichbehandlung erblicken, …“ (das RIS führt den Rechtssatz unter ArtI Abs1 BVG).

**Modell:** Für die Merkmale der Liste folgt das Modell dem Wortlaut: ein alleiniger Grund und kein Staatsbürger-Vorrecht ergibt `verboten`, ohne Rechtfertigung
(`bvg_alleiniger_grund_verboten`). Die Sachlichkeitsprüfung der Rechtsprechung für die Gleichbehandlung von Fremden untereinander ist nicht modelliert: Für einen Nicht-Staatsbürger ohne
Merkmal der Liste gibt `pruefe` `nichtBetroffen`, das heißt weder „erlaubt“ noch „verboten“. In den gelesenen Rechtssätzen ist nicht ausgesprochen, ob der VfGH bei einer Unterscheidung
aus dem alleinigen Grund der nationalen Herkunft ebenso eine Rechtfertigung durch sachliche Unterschiede zulässt.

## Befunde

* **Kein Umkehrschluss aus der Liste (`ohne_merkmal_nicht_erlaubt`, `erlaubt_nur_mit_rechtfertigung`):** Ohne Merkmal der Liste ist ein
  `erlaubt` nur mit bejahter Sachlichkeit möglich; mit offener Sachlichkeit ergibt sich `offen`.
* **Satz 1 ist Art 2 StGG (`satz1_wie_art2_stgg`):** Die allgemeine Gleichheitsprüfung des Art 7 Abs 1 Satz 1 B-VG ist keine zweite Prüfung, sondern
  ruft `StGG.Grundrechte.gleichheit_pruefe` auf, dieselbe Prüffrage (Ungleichbehandlung, Sachlichkeit). **Lehre/Lesart:** Dass beide Normen dasselbe
  Sachlichkeitsgebot tragen, ist nicht Inhalt eines gelesenen Rechtssatzes.
* **Behinderung gilt für Jedermann (`behinderung_gilt_fuer_jedermann`):** Auch ein Nicht-Staatsbürger ist beim Merkmal Behinderung geschützt;
  bei den Merkmalen des Satzes 2 ist der Personenkreis offen (`satz2_fremde_offen`).
* **BVG Art I Abs 1 Satz 2 ist ohne Rechtfertigung (`bvg_alleiniger_grund_verboten`):** Wortlaut: „jede Unterscheidung aus dem alleinigen Grund
  … zu unterlassen“. Das Modell kennt hier keine Rechtfertigung durch Sachlichkeit (siehe Spannung); die einzige Ausnahme ist der Abs 2 (Vorrechte für Staatsbürger,
  soweit Art 14 EMRK nicht entgegensteht, `bvg_abs2_ausnahme`).
* **Eine getroffene Entscheidung kippt nicht (`pruefe_bestimmt_bleibt`):** Ist das Ergebnis bei offenen Wertungen schon entschieden (nicht
  `offen`), bleibt es bei jeder Entscheidung der offenen Wertungen gleich, bis auf den Grund einer Unanwendbarkeit.

## Nicht modelliert

* Die Abgrenzung der Merkmale selbst (was ist „Behinderung“, „Rasse“; mittelbare Diskriminierung; Merkmalskombination), die Staatsbürger-Fremden-
  Unterscheidung im Einzelnen (nur als Wertung `staatsbuergerVorrecht`), Rechtsfolgen (Aufhebung der Norm), Art II und III BVG.
* Der Maßstab beim Merkmal Behinderung ist „besondere sachliche Rechtfertigung“ (E1909/2025); ob er dem „besonders schwerwiegende Gründe“-Maßstab
  des Satzes 2 gleich streng ist, ist nicht entschieden, die Maßstäbe sind deshalb verschiedene `Grundlage`n.
* Art I Abs 1 Satz 1 BVG („Jede Form rassischer Diskriminierung ist … verboten“) ist weiter gefasst als Satz 2 („aus dem alleinigen Grund“); das Modell prüft nur Satz 2, `nichtBetroffen`
  mit `KeinFall.keinAlleinigerGrund` heißt daher nicht, dass Satz 1 nicht eingreift. Ebenso fehlt Art 7 Abs 1 Satz 4 B-VG (Bekenntnis zur Gleichbehandlung von behinderten und
  nichtbehinderten Menschen, ein Staatsziel) und die Sachlichkeitsprüfung der Gleichbehandlung von Fremden untereinander (siehe Spannung).
* `kernArt7` kennt für den Personenkreis `nein` keinen eigenen Zweig (er würde wie `ja` behandelt); `Merkmal.betrifft` liefert `nein` nie, der Fall ist unerreichbar.
* Die Frauenförderung (Art 7 Abs 2), Amtsbezeichnungen (Abs 3) und politische Rechte öffentlich Bediensteter (Abs 4): `BVG/Gleichstellung.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Gleichheit

open Grundlagen.Wertung
open StGG.Grundrechte (GleichheitsErgebnis gleichheit_pruefe)

/-- Die ausdrücklich genannten Merkmale (geschlossene Aufzählung des Wortlauts): Art 7 Abs 1 Satz 2 B-VG (Geburt, Geschlecht, Stand, Klasse, Bekenntnis),
    Satz 3 (Behinderung) und Art I Abs 1 BVG (Rasse, Hautfarbe, Abstammung, nationale oder ethnische Herkunft). -/
inductive Merkmal where
  | geburt
  | geschlecht
  | stand
  | klasse
  | bekenntnis
  | behinderung
  | rasse
  | hautfarbe
  | abstammung
  | nationaleHerkunft
  | ethnischeHerkunft
  deriving DecidableEq, Repr

/-- Aus welcher Bestimmung das Merkmal stammt. -/
inductive Herkunft where
  /-- Art 7 Abs 1 Satz 2 B-VG: Vorrechte sind ausgeschlossen. -/
  | satz2
  /-- Art 7 Abs 1 Satz 3 B-VG: Benachteiligung wegen der Behinderung. -/
  | satz3
  /-- Art I Abs 1 BVG gegen rassische Diskriminierung. -/
  | bvg
  deriving DecidableEq, Repr

/-- Die Bestimmung, aus der ein Verbot folgt (`Ergebnis.verboten`). -/
inductive Quelle where
  /-- Art 7 Abs 1 Satz 1 B-VG: Alle Staatsbürger sind vor dem Gesetz gleich (kein Merkmal der Liste). -/
  | satz1
  | satz2
  | satz3
  | bvg
  deriving DecidableEq, Repr

/-- Die Herkunft des Merkmals. -/
def Merkmal.herkunft : Merkmal → Herkunft
  | .geburt | .geschlecht | .stand | .klasse | .bekenntnis => .satz2
  | .behinderung => .satz3
  | .rasse | .hautfarbe | .abstammung | .nationaleHerkunft | .ethnischeHerkunft => .bvg

/-- Betrifft das Verbot die Person? Satz 3 und das BVG gelten für Jedermann (E1909/2025; Wortlaut „jede Form“), für Satz 2 steht der Personenkreis
    nur für Staatsbürger fest (Wortlaut Satz 1: „Alle Staatsbürger“); für Nicht-Staatsbürger ist er **nicht entschieden** (`offen`). -/
def Merkmal.betrifft (m : Merkmal) (staatsbuerger : Bool) : Wertung :=
  match m.herkunft with
  | .satz3 | .bvg => .ja
  | .satz2 => if staatsbuerger then .ja else .offen

/-- Worauf ein entschiedenes „erlaubt“ beruht. -/
inductive Grundlage where
  /-- Satz 2: besonders schwerwiegende Gründe (G230/2021). -/
  | besondersSchwerwiegend
  /-- Satz 3: besondere sachliche Rechtfertigung (E1909/2025). -/
  | besondereSachlicheRechtfertigung
  /-- Satz 1: Differenzierung sachlich gerechtfertigt (kein Merkmal der Liste). -/
  | sachlich
  /-- Art I Abs 2 BVG: Vorrecht für Staatsbürger, dem Art 14 EMRK nicht entgegensteht. -/
  | staatsbuergerVorrecht
  deriving DecidableEq, Repr

/-- Die Stufen der Prüfung. -/
inductive Stufe where
  | personenkreis
  | vergleichbarkeit
  | rechtfertigung
  | alleinigerGrund
  | staatsbuergerVorrecht
  | art14
  deriving DecidableEq, Repr

/-- Warum die Prüfung nicht eröffnet ist. -/
inductive KeinFall where
  /-- Es wird nicht unterschieden. -/
  | keineDifferenzierung
  /-- Die Lagen sind nicht vergleichbar. -/
  | nichtVergleichbar
  /-- Satz 1 ohne Staatsbürger (Art 7 Abs 1 Satz 1 spricht von „Staatsbürgern“). -/
  | keinStaatsbuerger
  /-- Die Unterscheidung ist nicht „aus dem alleinigen Grund“ (BVG Art I Abs 1 Satz 2) getroffen. -/
  | keinAlleinigerGrund
  deriving DecidableEq, Repr

/-- Ergebnis. `nichtBetroffen` ist weder „verboten“ noch „erlaubt“ (andere Normen bleiben); `offen` ist nie wie „zulässig“ zu lesen. -/
inductive Ergebnis where
  | nichtBetroffen (grund : KeinFall)
  | verboten (quelle : Quelle)
  | erlaubt (grundlage : Grundlage)
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- Ein Sachverhalt. -/
structure Sachverhalt where
  /-- Ist die betroffene Person Staatsbürger (Tatsache)? -/
  staatsbuerger : Bool
  /-- Woran die Unterscheidung anknüpft: ein Merkmal der Liste oder `none` („kein Merkmal der Liste“; das heißt **nicht** „erlaubt“). -/
  anknuepfung : Option Merkmal
  /-- Unterscheidet die Maßnahme zwischen Personen (Tatsache)? -/
  differenziert : Bool
  /-- Vergleichbare Lagen (Wertung). -/
  vergleichbar : Wertung := .offen
  /-- Gerechtfertigt (Satz 2: besonders schwerwiegende Gründe; Satz 3: besondere sachliche Rechtfertigung; Satz 1: sachlich) (Wertung). -/
  rechtfertigung : Wertung := .offen
  /-- BVG: Erfolgt die Unterscheidung „aus dem alleinigen Grund“ des Merkmals (Wertung)? -/
  alleinigerGrund : Wertung := .offen
  /-- BVG Art I Abs 2: Ist die Unterscheidung ein besonderes Recht oder eine besondere Verpflichtung für österreichische Staatsbürger (Wertung)? -/
  staatsbuergerVorrecht : Wertung := .offen
  /-- BVG Art I Abs 2: Steht Art 14 EMRK entgegen (Wertung)? -/
  art14Entgegen : Wertung := .offen
  deriving DecidableEq, Repr

/-- Satz 2 und Satz 3: Personenkreis `pk`, Differenzierung `d`, Vergleichbarkeit `v`, Rechtfertigung `r`, Grundlage `g`. -/
def kernArt7 (q : Quelle) (g : Grundlage) (pk : Wertung) (d : Bool) (v r : Wertung) : Ergebnis :=
  if d = false then .nichtBetroffen .keineDifferenzierung
  else if v = .nein then .nichtBetroffen .nichtVergleichbar
  else if pk = .offen then .offen .personenkreis
  else if v = .offen then .offen .vergleichbarkeit
  else match r with
    | .ja => .erlaubt g
    | .nein => .verboten q
    | .offen => .offen .rechtfertigung

/-- BVG Art I Abs 1 Satz 2 mit Abs 2: Differenzierung `d`, alleiniger Grund `a`, Staatsbürger-Vorrecht `vo`, Art 14 entgegen `e`. Ein alleiniger Grund
    verbietet die Unterscheidung **ohne Rechtfertigung**; nur Abs 2 nimmt aus (Vorrecht, dem Art 14 EMRK nicht entgegensteht). -/
def kernBvg (d : Bool) (a vo e : Wertung) : Ergebnis :=
  if d = false then .nichtBetroffen .keineDifferenzierung
  else if a = .nein then .nichtBetroffen .keinAlleinigerGrund
  else if a = .offen then .offen .alleinigerGrund
  else match vo with
    | .nein => .verboten .bvg
    | .offen => .offen .staatsbuergerVorrecht
    | .ja => match e with
      | .nein => .erlaubt .staatsbuergerVorrecht
      | .ja => .verboten .bvg
      | .offen => .offen .art14

/-- Satz 1 (kein Merkmal der Liste): ruft `StGG.Grundrechte.gleichheit_pruefe` auf, mit „ungleichbehandelt“ = unterscheidet und vergleichbar. -/
def kernSatz1 (sb d : Bool) (v r : Wertung) : Ergebnis :=
  match gleichheit_pruefe sb (Wertung.und (Wertung.ofBool d) v) r with
  | .nichtBetroffen => .nichtBetroffen .keinStaatsbuerger
  | .keineUngleichbehandlung => .nichtBetroffen (if d = false then .keineDifferenzierung else .nichtVergleichbar)
  | .unsachlich => .verboten .satz1
  | .sachlichGerechtfertigt => .erlaubt .sachlich
  | .offen => .offen (if Wertung.und (Wertung.ofBool d) v = .offen then .vergleichbarkeit else .rechtfertigung)

/-- Die Prüfung. Anknüpfung `none` (kein Merkmal der Liste): Satz 1. Sonst je nach Quelle des Merkmals. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  match s.anknuepfung with
  | none => kernSatz1 s.staatsbuerger s.differenziert s.vergleichbar s.rechtfertigung
  | some m =>
    match m.herkunft with
    | .satz2 => kernArt7 .satz2 .besondersSchwerwiegend (m.betrifft s.staatsbuerger) s.differenziert s.vergleichbar s.rechtfertigung
    | .satz3 => kernArt7 .satz3 .besondereSachlicheRechtfertigung (m.betrifft s.staatsbuerger) s.differenziert s.vergleichbar s.rechtfertigung
    | .bvg => kernBvg s.differenziert s.alleinigerGrund s.staatsbuergerVorrecht s.art14Entgegen

/-! ## Sätze -/

/-- Ein Beispielsachverhalt: Staatsbürger, Anknüpfung am Geschlecht, unterscheidet, vergleichbare Lagen; die Rechtfertigung ist offen. -/
def beispiel : Sachverhalt :=
  { staatsbuerger := true, anknuepfung := some .geschlecht, differenziert := true, vergleichbar := .ja }

/-- **Satz 1 ist Art 2 StGG:** Ohne Merkmal der Liste entscheidet `StGG.Grundrechte.gleichheit_pruefe` (mit „ungleichbehandelt“ = unterscheidet und
    vergleichbar): Sachlichkeit `ja` ist `erlaubt .sachlich`, `unsachlich` ist `verboten .satz1`. -/
theorem satz1_wie_art2_stgg (s : Sachverhalt) (h : s.anknuepfung = none) :
    (pruefe s = .erlaubt .sachlich ↔
      gleichheit_pruefe s.staatsbuerger (Wertung.und (Wertung.ofBool s.differenziert) s.vergleichbar) s.rechtfertigung =
        .sachlichGerechtfertigt) ∧
    (pruefe s = .verboten .satz1 ↔
      gleichheit_pruefe s.staatsbuerger (Wertung.und (Wertung.ofBool s.differenziert) s.vergleichbar) s.rechtfertigung = .unsachlich) := by
  obtain ⟨sb, a, d, v, r, al, vo, e⟩ := s
  simp only at h
  subst h
  cases sb <;> cases d <;> cases v <;> cases r <;>
    simp [pruefe, kernSatz1, gleichheit_pruefe, Wertung.und, Wertung.ofBool]

/-- **Erlaubt nur mit Rechtfertigung:** Ein `erlaubt` gibt es nur mit bejahter Rechtfertigung, oder (allein im BVG) als Staatsbürger-Vorrecht nach
    Art I Abs 2, das dem Art 14 EMRK nicht entgegensteht. Aus „kein Merkmal der Liste“ folgt es nie. -/
theorem erlaubt_nur_mit_rechtfertigung (s : Sachverhalt) (g : Grundlage) (h : pruefe s = .erlaubt g) :
    s.rechtfertigung = .ja ∨ g = .staatsbuergerVorrecht := by
  obtain ⟨sb, a, d, v, r, al, vo, e⟩ := s
  rcases a with _ | m
  · cases sb <;> cases d <;> cases v <;> cases r <;>
      simp_all [pruefe, kernSatz1, gleichheit_pruefe, Wertung.und, Wertung.ofBool]
  · simp only [pruefe] at h
    cases hq : m.herkunft <;> rw [hq] at h <;> simp only at h <;> generalize m.betrifft sb = pk at h <;>
      cases pk <;> cases d <;> cases v <;> cases r <;> cases al <;> cases vo <;> cases e <;>
      simp_all [kernArt7, kernBvg]

/-- Kein Merkmal der Liste und nicht entschiedene Sachlichkeit: nie `erlaubt`. -/
theorem ohne_merkmal_nicht_erlaubt (s : Sachverhalt) (h : s.anknuepfung = none) (hr : s.rechtfertigung ≠ .ja) (g : Grundlage) :
    pruefe s ≠ .erlaubt g := by
  intro hp
  rcases erlaubt_nur_mit_rechtfertigung s g hp with h1 | h1
  · exact hr h1
  · subst h1
    obtain ⟨sb, a, d, v, r, al, vo, e⟩ := s
    simp only at h
    subst h
    cases sb <;> cases d <;> cases v <;> cases r <;>
      simp_all [pruefe, kernSatz1, gleichheit_pruefe, Wertung.und, Wertung.ofBool]

/-- Satz 3 und das BVG gelten für Jedermann: auch ein Nicht-Staatsbürger ist betroffen. -/
theorem behinderung_gilt_fuer_jedermann (sb : Bool) : Merkmal.betrifft .behinderung sb = .ja := by
  cases sb <;> rfl

/-- Satz 2: Für einen Nicht-Staatsbürger ist der Personenkreis offen, nie „betroffen“ und nie „nicht betroffen“. -/
theorem satz2_fremde_offen (m : Merkmal) (h : m.herkunft = .satz2) : Merkmal.betrifft m false = .offen := by
  simp [Merkmal.betrifft, h]

/-- Für Satz 2 ist beim Nicht-Staatsbürger mit unterscheidender Maßnahme das Ergebnis offen (an der Stufe Personenkreis). -/
example : pruefe { beispiel with staatsbuerger := false } = .offen .personenkreis := by decide

/-- Eine Rechtfertigung durch besonders schwerwiegende Gründe ist bei einem Merkmal des Satzes 2 möglich (Spannung zum Wortlaut „ausgeschlossen“). -/
theorem satz2_rechtfertigung_moeglich :
    pruefe { beispiel with rechtfertigung := .ja } = .erlaubt .besondersSchwerwiegend := by decide

/-- BVG Art I Abs 1 Satz 2: „aus dem alleinigen Grund“ und kein Vorrecht für Staatsbürger: verboten, **was auch immer die Rechtfertigung ist**
    (die Rechtfertigung kommt in der Voraussetzung nicht vor). -/
theorem bvg_alleiniger_grund_verboten (s : Sachverhalt) (m : Merkmal) (hm : s.anknuepfung = some m) (hq : m.herkunft = .bvg)
    (hd : s.differenziert = true) (ha : s.alleinigerGrund = .ja) (hv : s.staatsbuergerVorrecht = .nein) :
    pruefe s = .verboten .bvg := by
  simp [pruefe, hm, hq, kernBvg, hd, ha, hv]

/-- BVG Art I Abs 2: Ein Vorrecht für Staatsbürger ist erlaubt, wenn Art 14 EMRK nicht entgegensteht, verboten, wenn er entgegensteht, und sonst offen. -/
theorem bvg_abs2_ausnahme (s : Sachverhalt) (m : Merkmal) (hm : s.anknuepfung = some m) (hq : m.herkunft = .bvg)
    (hd : s.differenziert = true) (ha : s.alleinigerGrund = .ja) (hv : s.staatsbuergerVorrecht = .ja) :
    (s.art14Entgegen = .nein → pruefe s = .erlaubt .staatsbuergerVorrecht) ∧
    (s.art14Entgegen = .ja → pruefe s = .verboten .bvg) ∧
    (s.art14Entgegen = .offen → pruefe s = .offen .art14) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;> simp [pruefe, hm, hq, kernBvg, hd, ha, hv, h]

/-- Nicht-Leerheit: Jeder Ausgang ist erreichbar; die Merkmale der drei Quellen und der Personenkreis wirken. -/
example :
    pruefe { beispiel with rechtfertigung := .nein } = .verboten .satz2 ∧
    pruefe { beispiel with anknuepfung := some .behinderung, rechtfertigung := .ja } = .erlaubt .besondereSachlicheRechtfertigung ∧
    pruefe { beispiel with anknuepfung := some .behinderung, staatsbuerger := false, rechtfertigung := .nein } = .verboten .satz3 ∧
    pruefe { beispiel with anknuepfung := none, rechtfertigung := .ja } = .erlaubt .sachlich ∧
    pruefe { beispiel with anknuepfung := none, rechtfertigung := .nein } = .verboten .satz1 ∧
    pruefe { beispiel with anknuepfung := none, rechtfertigung := .offen } = .offen .rechtfertigung ∧
    pruefe { beispiel with anknuepfung := none, staatsbuerger := false } = .nichtBetroffen .keinStaatsbuerger ∧
    pruefe { beispiel with differenziert := false } = .nichtBetroffen .keineDifferenzierung ∧
    pruefe { beispiel with vergleichbar := .nein } = .nichtBetroffen .nichtVergleichbar ∧
    pruefe { beispiel with vergleichbar := .offen } = .offen .vergleichbarkeit ∧
    pruefe { beispiel with anknuepfung := some .rasse, alleinigerGrund := .nein } = .nichtBetroffen .keinAlleinigerGrund ∧
    pruefe { beispiel with anknuepfung := some .rasse, alleinigerGrund := .offen } = .offen .alleinigerGrund := by
  decide

/-- Eine Verfeinerung der Wertungen (Tatsachen und Anknüpfung gleich, jede Wertung bleibt oder wird entschieden). -/
def Sachverhalt.Verfeinert (s s' : Sachverhalt) : Prop :=
  s.staatsbuerger = s'.staatsbuerger ∧ s.anknuepfung = s'.anknuepfung ∧ s.differenziert = s'.differenziert ∧
  Wertung.Verfeinert s.vergleichbar s'.vergleichbar ∧ Wertung.Verfeinert s.rechtfertigung s'.rechtfertigung ∧
  Wertung.Verfeinert s.alleinigerGrund s'.alleinigerGrund ∧ Wertung.Verfeinert s.staatsbuergerVorrecht s'.staatsbuergerVorrecht ∧
  Wertung.Verfeinert s.art14Entgegen s'.art14Entgegen

/-- Gleich bis auf den Grund: dasselbe Ergebnis, bei `nichtBetroffen` auch mit anderem Grund. -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  match e, e' with
  | .nichtBetroffen _, .nichtBetroffen _ => True
  | .verboten q, .verboten q' => q = q'
  | .erlaubt g, .erlaubt g' => g = g'
  | _, _ => False

theorem kernArt7_bestimmt_bleibt (q : Quelle) (g : Grundlage) (pk : Wertung) (d : Bool) {v v' r r' : Wertung}
    (hv : Wertung.Verfeinert v v') (hr : Wertung.Verfeinert r r') (hb : ∀ x, kernArt7 q g pk d v r ≠ .offen x) :
    (kernArt7 q g pk d v r).GleichBisAufGrund (kernArt7 q g pk d v' r') := by
  unfold Wertung.Verfeinert at hv hr
  cases d <;> cases pk <;> cases v <;> cases v' <;> simp at hv <;> cases r <;> cases r' <;> simp at hr <;>
    simp_all [kernArt7, Ergebnis.GleichBisAufGrund]

theorem kernBvg_bestimmt_bleibt (d : Bool) {a a' vo vo' e e' : Wertung}
    (ha : Wertung.Verfeinert a a') (hv : Wertung.Verfeinert vo vo') (he : Wertung.Verfeinert e e')
    (hb : ∀ x, kernBvg d a vo e ≠ .offen x) :
    (kernBvg d a vo e).GleichBisAufGrund (kernBvg d a' vo' e') := by
  unfold Wertung.Verfeinert at ha hv he
  cases d <;> cases a <;> cases a' <;> simp at ha <;> cases vo <;> cases vo' <;> simp at hv <;> cases e <;> cases e' <;> simp at he <;>
    simp_all [kernBvg, Ergebnis.GleichBisAufGrund]

theorem kernSatz1_bestimmt_bleibt (sb d : Bool) {v v' r r' : Wertung}
    (hv : Wertung.Verfeinert v v') (hr : Wertung.Verfeinert r r') (hb : ∀ x, kernSatz1 sb d v r ≠ .offen x) :
    (kernSatz1 sb d v r).GleichBisAufGrund (kernSatz1 sb d v' r') := by
  unfold Wertung.Verfeinert at hv hr
  cases sb <;> cases d <;> cases v <;> cases v' <;> simp at hv <;> cases r <;> cases r' <;> simp at hr <;>
    simp_all [kernSatz1, gleichheit_pruefe, Wertung.und, Wertung.ofBool, Ergebnis.GleichBisAufGrund]

/-- **Eine getroffene Entscheidung kippt nie:** Ist das Ergebnis bei offenen Wertungen schon entschieden (nicht `offen`), ergibt jede
    Entscheidung der offenen Wertungen dasselbe Ergebnis, bis auf den Grund einer Unanwendbarkeit. -/
theorem pruefe_bestimmt_bleibt {s s' : Sachverhalt} (h : s.Verfeinert s') (hb : ∀ st, pruefe s ≠ .offen st) :
    (pruefe s).GleichBisAufGrund (pruefe s') := by
  obtain ⟨sb, a, d, v, r, al, vo, e⟩ := s
  obtain ⟨sb', a', d', v', r', al', vo', e'⟩ := s'
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := h
  simp only at h1 h2 h3 h4 h5 h6 h7 h8
  subst h1 h2 h3
  rcases a with _ | m
  · exact kernSatz1_bestimmt_bleibt sb d h4 h5 hb
  · simp only [pruefe] at hb ⊢
    cases hq : m.herkunft <;> simp only [hq] at hb ⊢
    · exact kernArt7_bestimmt_bleibt _ _ _ _ h4 h5 hb
    · exact kernArt7_bestimmt_bleibt _ _ _ _ h4 h5 hb
    · exact kernBvg_bestimmt_bleibt _ h6 h7 h8 hb

end AustrianLawLean.BVG.Gleichheit

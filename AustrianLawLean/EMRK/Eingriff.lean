import AustrianLawLean.Grundlagen.Wertung

/-!
# Grundrechts-Eingriffsprüfung (Art 8, 10, 11 EMRK)

Fassung: RIS, 4. Dezember 2026 (Umstellung auf Wertungen: 10. Dezember 2026, AP 191, Lauf 1), CC BY 4.0. Die Europäische Menschenrechtskonvention steht im RIS als
Bundesrecht (Gesetzesnummer 10000308; Art 8 `NOR12016939`, Art 10 `NOR12016941`, Art 11
`NOR12016942`) und hat in Österreich Verfassungsrang.

* **Art 8 Abs 1 EMRK:** „Jedermann hat Anspruch auf Achtung seines Privat- und Familienlebens, seiner
  Wohnung und seines Briefverkehrs.“
* **Art 8 Abs 2 EMRK:** „Der Eingriff einer öffentlichen Behörde in die Ausübung dieses Rechts ist nur
  statthaft, insoweit dieser Eingriff gesetzlich vorgesehen ist und eine Maßnahme darstellt, die in
  einer demokratischen Gesellschaft für die nationale Sicherheit, die öffentliche Ruhe und Ordnung,
  das wirtschaftliche Wohl des Landes, die Verteidigung der Ordnung und zur Verhinderung von
  strafbaren Handlungen, zum Schutz der Gesundheit und der Moral oder zum Schutz der Rechte und
  Freiheiten anderer notwendig ist.“
* **Art 10 Abs 1 EMRK:** „Jedermann hat Anspruch auf freie Meinungsäußerung.“
* **Art 10 Abs 2 EMRK:** „Da die Ausübung dieser Freiheiten Pflichten und Verantwortung mit sich
  bringt, kann sie bestimmten, vom Gesetz vorgesehenen Formvorschriften, Bedingungen,
  Einschränkungen oder Strafdrohungen unterworfen werden, wie sie in einer demokratischen Gesellschaft
  im Interesse der nationalen Sicherheit, der territorialen Unversehrtheit oder der öffentlichen
  Sicherheit, der Aufrechterhaltung der Ordnung und der Verbrechensverhütung, des Schutzes der
  Gesundheit und der Moral, des Schutzes des guten Rufes oder der Rechte anderer unentbehrlich sind,
  um die Verbreitung von vertraulichen Nachrichten zu verhindern oder das Ansehen und die
  Unparteilichkeit der Rechtsprechung zu gewährleisten.“
* **Art 11 Abs 1 EMRK:** „Alle Menschen haben das Recht, sich friedlich zu versammeln und sich frei mit
  anderen zusammenzuschließen, einschließlich des Rechts, zum Schutze ihrer Interessen Gewerkschaften
  zu bilden und diesen beizutreten.“
* **Art 11 Abs 2 Satz 1 EMRK:** „Die Ausübung dieser Rechte darf keinen anderen Einschränkungen
  unterworfen werden als den vom Gesetz vorgesehenen, die in einer demokratischen Gesellschaft im
  Interesse der nationalen und öffentlichen Sicherheit, der Aufrechterhaltung der Ordnung und der
  Verbrechensverhütung, des Schutzes der Gesundheit und der Moral oder des Schutzes der Rechte und
  Freiheiten anderer notwendig sind.“

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "EMRK Art11" --gericht Vfgh`):

* **VfGH E1446/2025 ua** (ECLI:AT:VFGH:2025:E1446.2025, 27. 11. 2025): „Die Untersagung einer
  Versammlung ist nur zulässig, wenn sie zur Erreichung der in Art11 Abs2 EMRK genannten Ziele
  zwingend notwendig ist. Sie kann stets nur ultima ratio sein.“ Dort auch: „In der Abwägung zwischen
  dem Interesse des Veranstalters an der Abhaltung der Versammlung und dem öffentlichen Interesse an
  der Aufrechterhaltung der öffentlichen Sicherheit kommt letzterem in diesem Fall der Vorrang zu.“
  Das ist die Abwägung im Einzelfall; sie bleibt im Modell eine Wertung (`Sachverhalt.verhaeltnismaessig`). Derselbe Rechtssatz prüft
  das Ziel als eigene Stufe: „Der durch die Untersagung bewirkte Eingriff in das Grundrecht auf Versammlungsfreiheit dient einem
  legitimen Ziel iSd Art11 Abs2 EMRK, in concreto (jedenfalls) der Aufrechterhaltung der öffentlichen Sicherheit.“ Das ist die Stufe
  „Zielverfolgung“ im Modell (`Sachverhalt.zielVerfolgt`).
* **VfGH E1396/2026** (ECLI:AT:VFGH:2026:E1396.2026, 30. 9. 2026, Ablehnung der Behandlung einer Beschwerde): „Nach dem Wortlaut der – auf das Nö
  Veranstaltungsgesetz gestützten – Anmeldung war auch offenkundig keine Versammlung iSd Art11 EMRK
  geplant.“ Der Beschluss entscheidet die Sache nicht (die gerügten Rechtsverletzungen wären nur die Folge einer allenfalls grob unrichtigen
  Anwendung des einfachen Gesetzes); der Satz zeigt, dass der VfGH die Frage, ob überhaupt eine Versammlung iSd Art 11 EMRK vorliegt, vor
  allem anderen stellt. Im Modell ist das der Schutzbereich (`schutzbereich`); dass er eine eigene Vorfrage ist, ist Lehre und Schema, nicht Inhalt des Rechtssatzes.
* **VfGH E3165/2025** (ECLI:AT:VFGH:2026:E3165.2025): „Ein Eingriff in die verfassungsgesetzlich
  gewährleistete Versammlungsfreiheit liegt nicht nur dann vor, wenn die Versammlungsbehörde eine
  Versammlung förmlich untersagt, sondern auch dann, wenn sie die Teilnahme an einer gesetzmäßig
  veranstalteten Versammlung intentional verunmöglicht“ (Rechtssatz vom 1. 7. 2026). Der Eingriff ist im Modell ein `Bool`
  (`Sachverhalt.eingriff`): Ob ein Verhalten der Behörde als Eingriff zählt (hier: das intentionale Verunmöglichen der Teilnahme, nicht nur die
  förmliche Untersagung), ordnet der Aufrufer nach der Rechtsprechung ein; das Modell rechnet es nicht.
* **VfGH E1498/2026** (ECLI:AT:VFGH:2026:E1498.2026, 22. 9. 2026, Ablehnung der Behandlung einer Beschwerde zur
  Kollektivvertragsfähigkeit nach § 4 Abs 2 Z 2 ArbVG): „Nach der Rsp des EGMR kommt den Mitgliedstaaten bei Eingriffen
  in die – von Art11 EMRK mitumfasste – Koalitionsfreiheit angesichts dessen, dass in diesem Bereich ‚heikle soziale und
  politische Fragestellungen berührt werden und ein angemessener Ausgleich zwischen den Interessen von Arbeitnehmern und
  Arbeitgebern gefunden werden muss‘, grundsätzlich ein weiter Beurteilungsspielraum zu.“ Das betrifft die Koalitionsfreiheit
  (Art 11 Abs 1, Gewerkschaften), nicht die Versammlungsfreiheit; das Modell prüft Art 11 nur im Schema (Schutzbereich,
  Eingriff, gesetzliche Grundlage, Ziel, Verhältnismäßigkeit). Den Beurteilungsspielraum der Staaten rechnet es nicht
  (siehe „Nicht modelliert“); die Verhältnismäßigkeit bleibt eine Wertung. Der Beschluss lehnt die Behandlung ab und
  entscheidet die Sache nicht; der Rechtssatz gibt nur die Begründung wieder.

Was eine „Versammlung“ im Sinn des VersG ist und ob eine einzelne Person sie bildet, steht in
`VersG/Begriff.lean`; der Schutzbereich des Art 11 EMRK (ein „weiter“ Versammlungsbegriff) ist damit nicht
gleichgesetzt. Anwendungen dieses Schemas: `Faelle/Versammlung.lean` (Fall 7.2, Untersagung) und
`Faelle/Einzelkundgebung.lean` (Fall 7.13, Bestrafung nach § 99 StVO, Art 10 EMRK).

Die Prüfungsstufen selbst (Schutzbereich, Eingriff, gesetzliche Grundlage, legitimes Ziel,
Verhältnismäßigkeit) sind das übliche Schema der Lehre und der Rechtsprechung; sie folgen für Art 8
bis 11 EMRK aus dem Aufbau von Abs 1 und Abs 2. Ein einzelner Rechtssatz, der das Schema als Ganzes
formuliert, wurde nicht herangezogen (**Lehre**).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Was eine Auslegung oder Abwägung verlangt, ist eine `Wertung` (`ja`, `nein`, `offen`) mit der **Voreinstellung `offen`**; der
Aufrufer entscheidet ausdrücklich und nennt die Annahme dort, wo der Leser das Ergebnis liest. Das Ergebnis hat dafür einen eigenen
Offen-Ausgang (`Ergebnis.offen` mit der Stufe, an der es hängt); `offen` ist weder „gerechtfertigt“ noch „verletzt“ und
nie „zulässig“. Welche Stufen Wertung sind und welche nicht:

* **Wertung:** der **Schutzbereich** (Auslegung unbestimmter Begriffe: „Privat- und Familienleben“, „friedlich“; VfGH E1396/2026 stellt die
  Frage, ob überhaupt eine Versammlung iSd Art 11 EMRK geplant war, vor allem anderen), die **gesetzliche Grundlage** (sie hängt in den Fällen oft an unbestimmten Tatbestandsmerkmalen der Ermächtigung, etwa
  § 6 Abs 1 VersG; ob das Gesetz bestimmt und zugänglich genug ist, ist nicht modelliert), die **Zielverfolgung** (verfolgt der Eingriff das genannte Ziel
  tatsächlich: legitimes Ziel; bei den StGG-Rechten das öffentliche Interesse) und die **Verhältnismäßigkeit** („in einer demokratischen
  Gesellschaft notwendig“, „unentbehrlich“).
* **Bool bzw. Option:** der **Eingriff** (der Staat hat gehandelt: der Aufrufer entnimmt das dem Fall; die Einordnung eines Verhaltens als Eingriff
  ist nach VfGH E3165/2025 weiter als die förmliche Untersagung und eine Rechtsfrage des Aufrufers, keine bloße Tatsache) und das **genannte Ziel** (`none`: keines
  genannt; ob es im Katalog des Abs 2 steht, ist eine Formalie, `zielZulaessig`).
* **Reihenfolge, Vorrang des Feststehenden:** Ist der Schutzbereich `nein`, ist das Grundrecht nicht betroffen; ist er `offen`, ist das Ergebnis offen
  (es kann `nichtBetroffen`, `keinEingriff`, `verletzt` oder `gerechtfertigt` werden), auch wenn schon feststeht, dass der Eingriff nicht gerechtfertigt ist
  (`nichtGerechtfertigtFeststehend`). Ist er `ja` und gibt es einen Eingriff, schlägt ein **feststehender Mangel** (`nein` bei Grundlage,
  Zielverfolgung oder Verhältnismäßigkeit, oder ein Ziel außerhalb des Katalogs) die offenen Wertungen: das Ergebnis ist `verletzt` (`mangel?`). Sonst
  ist es `gerechtfertigt`, wenn alles `ja` ist, und andernfalls `offen` an der ersten offenen Stufe (`erstOffen`). Wie bei `VGG.Mangel.befund` und im
  UIG kann der **Grund** einer Verletzung bei Verfeinerung wechseln, die Verletzung selbst nicht (`pruefe_bestimmt_bleibt`).
* **Verhaltenserhalt:** Bei vollständig entschiedenen Wertungen (nur `ja` und `nein`) gibt es nie `offen` (`pruefe_entschieden_nie_offen`),
  und das Ergebnis ist das der früheren Fassung mit `Bool`-Stufen (das erste Scheitern bestimmt; mechanisch belegt für alle 720 Eingaben der
  Schemata Art 8, 10 und 11, verglichen mit der Fassung vor der Umstellung).

## Befunde

* **Sechs Bedingungen, ein Ergebnis (`gerechtfertigt_iff`):** Ein Eingriff ist nur gerechtfertigt, wenn
  Schutzbereich, Eingriff, gesetzliche Grundlage, ein zulässiges Ziel nach Abs 2, dessen Verfolgung und
  Verhältnismäßigkeit zusammentreffen (jede Wertung `ja`).
* **Ohne Gesetz nie gerechtfertigt (`ohne_grundlage_nie_gerechtfertigt`, `ohne_grundlage_verletzt`):** Fehlt die gesetzliche
  Grundlage, kann auch die beste Abwägung den Eingriff nicht retten; mit Schutzbereich und Eingriff ist er verletzt, unabhängig davon,
  ob Zielverfolgung und Verhältnismäßigkeit `ja`, `nein` oder `offen` sind. Entsprechend für ein Ziel außerhalb des Katalogs
  (`ziel_ausserhalb_katalog_verletzt`).
* **Die Abwägung entscheidet erst am Ende (`entscheidet_verhaeltnismaessig`):** Sind die
  übrigen Stufen erfüllt, ist das Ergebnis „gerechtfertigt“, „verletzt“ oder „offen“, je nachdem, ob die
  Verhältnismäßigkeit bejaht, verneint oder offen ist. Das Modell gibt sie nicht vor.
* **Offen ist nie „gerechtfertigt“ (`offen_ist_nie_gerechtfertigt`, `feststehend_nie_gerechtfertigt`):** Ein offenes Ergebnis ist weder
  gerechtfertigt noch verletzt; schon feststehende Mängel schließen „gerechtfertigt“ aus, gleich wie die offenen Wertungen ausfallen.
* **Eine getroffene Entscheidung kippt nicht (`pruefe_bestimmt_bleibt`):** Ist das Ergebnis bei offenen Wertungen schon
  entschieden, bleibt es bei jeder Entscheidung der offenen Wertungen gleich, bis auf den Grund einer Verletzung.
* **Die Zielkataloge sind verschieden (`art8_kennt_keine_territoriale_unversehrtheit`,
  `art11_kennt_keinen_guten_ruf`):** Art 10 Abs 2 kennt den guten Ruf und die territoriale
  Unversehrtheit, Art 8 Abs 2 und Art 11 Abs 2 nicht. Ein im Katalog fehlendes Ziel macht den Eingriff
  nicht rechtfertigungsfähig, auch wenn Gesetz und Verhältnismäßigkeit vorliegen.
* **„Nicht betroffen“ ist kein „erlaubt“:** Das Ergebnis `nichtBetroffen` sagt nur, dass dieses
  Grundrecht nicht einschlägig ist; `ist_nie_verletzung_und_gerechtfertigt` hält fest, dass kein
  Ergebnis beides zugleich ist.

## Nicht modelliert

* Die Abwägung selbst (die Wertung `verhaeltnismaessig` ist eine Eingabe), die Prüfung, ob das Gesetz bestimmt und
  zugänglich genug ist („gesetzlich vorgesehen“ im Sinn der Rechtsprechung des EGMR), der
  Beurteilungsspielraum der Staaten, positive Schutzpflichten, Drittwirkung.
* Art 8 Abs 1: was zum Privat- und Familienleben, zur Wohnung und zum Briefverkehr zählt; Art 10
  Abs 1 Satz 3 (Genehmigungsverfahren für Rundfunk); Art 11 Abs 2 Satz 2 (Einschränkungen für
  Mitglieder der Streitkräfte, der Polizei oder der Staatsverwaltung); Art 17 und Art 18 EMRK.
* Art 10 Abs 2 verbindet die Ziele „im Interesse“ mit „unentbehrlich“, Art 8 Abs 2 und Art 11 Abs 2
  mit „notwendig“. Das Modell fasst beides in der Verhältnismäßigkeit zusammen.
* Die Ziele „Verhinderung von strafbaren Handlungen“ (Art 8) und „Verbrechensverhütung“ (Art 10, 11)
  sind ein gemeinsamer Konstruktor `verbrechensverhuetung`; „Rechte und Freiheiten anderer“ und
  „Rechte anderer“ ebenso (`rechteAnderer`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Eingriff

open Grundlagen.Wertung

/-- Die Ziele, die Art 8 Abs 2, Art 10 Abs 2 und Art 11 Abs 2 EMRK nennen (Vereinigung der Kataloge).
    Welche davon bei welchem Artikel zulässig sind, steht in `art8`, `art10`, `art11`. -/
inductive Ziel where
  | nationaleSicherheit
  | oeffentlicheSicherheit
  | territorialeUnversehrtheit
  | oeffentlicheRuheUndOrdnung
  | aufrechterhaltungDerOrdnung
  | verteidigungDerOrdnung
  | wirtschaftlichesWohl
  | verbrechensverhuetung
  | gesundheit
  | moral
  | rechteAnderer
  | gutenRufSchuetzen
  | vertraulicheNachrichten
  | ansehenDerRechtsprechung
  deriving DecidableEq, Repr

/-- Ein Grundrecht mit Gesetzesvorbehalt: die Ziele, die der zweite Absatz zulässt. -/
structure Schema (Z : Type) where
  /-- Die Ziele des jeweiligen Abs 2. -/
  ziele : List Z

/-- Art 8 Abs 2 EMRK: nationale Sicherheit, öffentliche Ruhe und Ordnung, wirtschaftliches Wohl des
    Landes, Verteidigung der Ordnung, Verhinderung von strafbaren Handlungen, Gesundheit, Moral,
    Rechte und Freiheiten anderer. -/
def art8 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .oeffentlicheRuheUndOrdnung, .wirtschaftlichesWohl, .verteidigungDerOrdnung,
    .verbrechensverhuetung, .gesundheit, .moral, .rechteAnderer]⟩

/-- Art 10 Abs 2 EMRK: nationale Sicherheit, territoriale Unversehrtheit, öffentliche Sicherheit,
    Aufrechterhaltung der Ordnung, Verbrechensverhütung, Gesundheit, Moral, guter Ruf, Rechte anderer,
    Verbreitung vertraulicher Nachrichten, Ansehen und Unparteilichkeit der Rechtsprechung. -/
def art10 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .territorialeUnversehrtheit, .oeffentlicheSicherheit,
    .aufrechterhaltungDerOrdnung, .verbrechensverhuetung, .gesundheit, .moral, .gutenRufSchuetzen,
    .rechteAnderer, .vertraulicheNachrichten, .ansehenDerRechtsprechung]⟩

/-- Art 11 Abs 2 Satz 1 EMRK: nationale und öffentliche Sicherheit, Aufrechterhaltung der Ordnung,
    Verbrechensverhütung, Gesundheit, Moral, Rechte und Freiheiten anderer. -/
def art11 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .oeffentlicheSicherheit, .aufrechterhaltungDerOrdnung,
    .verbrechensverhuetung, .gesundheit, .moral, .rechteAnderer]⟩

/-- Die Stufen, an denen eine Prüfung offen bleiben kann (`Ergebnis.offen`): Auslegung des Schutzbereichs, gesetzliche Grundlage,
    legitimes Ziel (bei den StGG-Rechten: öffentliches Interesse) und Verhältnismäßigkeit. Der Eingriff ist eine Tatsache und steht
    nicht darunter (`Sachverhalt.eingriff`). -/
inductive Stufe where
  /-- Stufe 1: Auslegung des Schutzbereichs (Abs 1). -/
  | schutzbereich
  /-- Stufe 3: gesetzliche Grundlage. -/
  | gesetzlicheGrundlage
  /-- Stufe 4: Verfolgt der Eingriff das genannte Ziel tatsächlich? -/
  | ziel
  /-- Stufe 5: Verhältnismäßigkeit (notwendig in einer demokratischen Gesellschaft). -/
  | verhaeltnismaessigkeit
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Eingriffsprüfung; jede Stufe ist ein Parameter, den der Aufrufer aus dem Fall beantwortet.

    **Wertungen und Voreinstellung (AGENTS.md 3.2):** Was eine Auslegung oder Abwägung verlangt, ist eine `Wertung` mit der
    Voreinstellung `Wertung.offen` (Schutzbereich, gesetzliche Grundlage, Zielverfolgung, Verhältnismäßigkeit). Ein Aufrufer, der
    `ja` oder `nein` einsetzt, nennt die Annahme dort, wo der Leser das Ergebnis liest. Bool bleibt nur für den Eingriff (die
    Behörde hat gehandelt: Tatsache) und, als Formalie, für die Frage, ob das genannte Ziel im Katalog des Abs 2 steht. -/
structure Sachverhalt (Z : Type) where
  /-- Stufe 1: Ist der Schutzbereich des Grundrechts eröffnet (Abs 1)? Auslegung unbestimmter Begriffe (Privat- und
      Familienleben, friedliche Versammlung): Wertung. -/
  schutzbereich : Wertung := .offen
  /-- Stufe 2: Liegt ein Eingriff in die Ausübung vor? Der Aufrufer entnimmt das dem Fall (der Staat hat gehandelt); was als Eingriff
      zählt, ist nach VfGH E3165/2025 weiter als die förmliche Untersagung und vom Aufrufer einzuordnen. -/
  eingriff : Bool
  /-- Stufe 3: Ist der Eingriff „gesetzlich vorgesehen“ (Abs 2)? Hängt in den Fällen oft an unbestimmten Tatbestandsmerkmalen
      der Ermächtigung (etwa „gefährdet die öffentliche Sicherheit“ in § 6 Abs 1 VersG), daher eine Wertung. -/
  gesetzlicheGrundlage : Wertung := .offen
  /-- Stufe 4a: Das Ziel, auf das der Eingriff gestützt wird (`none`: keines genannt). Ob es im Katalog des Abs 2 steht,
      ist eine Formalie (`zielZulaessig`). -/
  ziel : Option Z
  /-- Stufe 4b: Verfolgt der Eingriff das genannte Ziel tatsächlich (legitimes Ziel; bei den StGG-Rechten: liegt er im
      öffentlichen Interesse)? Wertung. -/
  zielVerfolgt : Wertung := .offen
  /-- Stufe 5: Die Abwägung (notwendig in einer demokratischen Gesellschaft): Wertung. -/
  verhaeltnismaessig : Wertung := .offen

/-- Woran ein Eingriff scheitert. -/
inductive Mangel where
  | keineGesetzlicheGrundlage
  | keinLegitimesZiel
  | unverhaeltnismaessig
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. `nichtBetroffen` und `keinEingriff` heißen nur: dieses Grundrecht ist nicht
    verletzt, weil es nicht berührt wird. Das ist keine Aussage, dass die Maßnahme sonst erlaubt wäre.
    `offen` heißt: Das Modell entscheidet nicht; die Stufe nennt, woran es hängt. `offen` ist weder „gerechtfertigt“ noch
    „verletzt“ und darf nie wie „zulässig“ gelesen werden. -/
inductive Ergebnis where
  | nichtBetroffen
  | keinEingriff
  | verletzt (grund : Mangel)
  | gerechtfertigt
  /-- Nicht entschieden: Die genannte Stufe (die erste, an der es hängt) ist offen. -/
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- Formalie: Steht das genannte Ziel im Katalog des Abs 2? `false` auch, wenn kein Ziel genannt ist. -/
def zielZulaessig {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Bool :=
  match s.ziel with
  | none => false
  | some z => decide (z ∈ g.ziele)

/-- Der feststehende Mangel, falls es einen gibt: das erste `nein` unter gesetzlicher Grundlage, Katalog des Abs 2,
    Zielverfolgung und Verhältnismäßigkeit (in dieser Reihenfolge). Ein offener Wert davor ändert daran nichts: ein feststehender
    Mangel schlägt `offen`. -/
def mangel? {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Option Mangel :=
  if s.gesetzlicheGrundlage = .nein then some .keineGesetzlicheGrundlage
  else if zielZulaessig g s = false then some .keinLegitimesZiel
  else if s.zielVerfolgt = .nein then some .keinLegitimesZiel
  else if s.verhaeltnismaessig = .nein then some .unverhaeltnismaessig
  else none

/-- Die erste Stufe nach dem Eingriff, die offen ist (gesetzliche Grundlage, Zielverfolgung, Verhältnismäßigkeit). -/
def erstOffen {Z : Type} (s : Sachverhalt Z) : Option Stufe :=
  if s.gesetzlicheGrundlage = .offen then some .gesetzlicheGrundlage
  else if s.zielVerfolgt = .offen then some .ziel
  else if s.verhaeltnismaessig = .offen then some .verhaeltnismaessigkeit
  else none

/-- Das Schema: Schutzbereich, Eingriff, gesetzliche Grundlage, legitimes Ziel, Verhältnismäßigkeit
    (Art 8 bis 11 EMRK, jeweils Abs 1 und Abs 2). **Reihenfolge:** Ist der Schutzbereich `nein`, ist das Grundrecht nicht betroffen;
    ist er `offen`, ist das Ergebnis `offen` (es kann `nichtBetroffen`, `keinEingriff`, `verletzt` oder `gerechtfertigt` werden). Ist er `ja` und
    kein Eingriff, ist es `keinEingriff`. Sonst gilt: Ein **feststehender Mangel** (`mangel?`) ergibt `verletzt` auch dann, wenn eine
    andere Stufe offen ist; ohne Mangel ist das Ergebnis `gerechtfertigt`, wenn alle Stufen `ja` sind, und sonst `offen` an der ersten
    offenen Stufe. Bei vollständig entschiedenen Werten (nur `ja` und `nein`) kommt nie `offen` heraus (`pruefe_entschieden_nie_offen`)
    und das Ergebnis ist das des früheren Schemas mit `Bool`-Stufen (das erste Scheitern bestimmt). -/
def pruefe {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Ergebnis :=
  match s.schutzbereich with
  | .nein => .nichtBetroffen
  | .offen => .offen .schutzbereich
  | .ja =>
    if s.eingriff = false then .keinEingriff
    else match mangel? g s with
      | some m => .verletzt m
      | none => match erstOffen s with
        | some st => .offen st
        | none => .gerechtfertigt

/-- Steht schon fest, dass der Eingriff **nicht** gerechtfertigt ist, gleich wie die offenen Wertungen ausfallen? Das gilt bei
    `nein` im Schutzbereich, ohne Eingriff und bei einem feststehenden Mangel. Ein `false` heißt nur: noch nicht festgestellt
    (kein „gerechtfertigt“). -/
def nichtGerechtfertigtFeststehend {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Bool :=
  decide (s.schutzbereich = .nein) || !s.eingriff || (mangel? g s).isSome

/-- Das Ziel steht im Katalog genau dann, wenn eines genannt ist und es dort vorkommt. -/
theorem zielZulaessig_iff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    zielZulaessig g s = true ↔ ∃ z, s.ziel = some z ∧ z ∈ g.ziele := by
  unfold zielZulaessig
  cases h : s.ziel with
  | none => simp
  | some z => simp

/-- Gerechtfertigt genau dann, wenn alle Stufen bestanden sind: Schutzbereich `ja`, Eingriff, gesetzliche Grundlage `ja`,
    ein Ziel im Katalog, Zielverfolgung `ja` und Verhältnismäßigkeit `ja`. -/
theorem gerechtfertigt_iff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    pruefe g s = .gerechtfertigt ↔
      (s.schutzbereich = .ja ∧ s.eingriff = true ∧ s.gesetzlicheGrundlage = .ja ∧
        (∃ z, s.ziel = some z ∧ z ∈ g.ziele) ∧ s.zielVerfolgt = .ja ∧ s.verhaeltnismaessig = .ja) := by
  rw [← zielZulaessig_iff]
  obtain ⟨a, b, c, d, e, f⟩ := s
  cases a <;> cases b <;> cases c <;> cases e <;> cases f <;> cases d <;>
    simp [pruefe, mangel?, erstOffen, zielZulaessig] <;>
    (rename_i z; by_cases hm : z ∈ g.ziele <;> simp [hm])

/-- Ohne gesetzliche Grundlage (`nein`) ist ein Eingriff nie gerechtfertigt (Gesetzesvorbehalt), auch wenn die übrigen Stufen
    offen sind. -/
theorem ohne_grundlage_nie_gerechtfertigt {Z : Type} [DecidableEq Z] (g : Schema Z)
    (s : Sachverhalt Z) (h : s.gesetzlicheGrundlage = .nein) : pruefe g s ≠ .gerechtfertigt := by
  intro hg
  have := (gerechtfertigt_iff g s).1 hg
  simp_all

/-- **Was bei offener Wertung feststeht (Gesetzesvorbehalt):** Sind Schutzbereich und Eingriff gegeben und fehlt die gesetzliche
    Grundlage (`nein`), ist der Eingriff verletzt, unabhängig davon, ob Zielverfolgung und Verhältnismäßigkeit `ja`, `nein` oder
    `offen` sind. Die Abwägung muss dann nicht entschieden werden. -/
theorem ohne_grundlage_verletzt {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = true) (h3 : s.gesetzlicheGrundlage = .nein) :
    pruefe g s = .verletzt .keineGesetzlicheGrundlage := by
  simp [pruefe, mangel?, h1, h2, h3]

/-- **Was bei offener Wertung feststeht (Katalog):** Steht das genannte Ziel nicht im Katalog des Abs 2 (oder ist keines genannt)
    und fehlt die Grundlage nicht, ist der Eingriff verletzt (`keinLegitimesZiel`), auch wenn Zielverfolgung und
    Verhältnismäßigkeit offen sind. -/
theorem ziel_ausserhalb_katalog_verletzt {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = true) (h3 : s.gesetzlicheGrundlage ≠ .nein)
    (h4 : zielZulaessig g s = false) : pruefe g s = .verletzt .keinLegitimesZiel := by
  simp [pruefe, mangel?, h1, h2, h3, h4]

/-- Sind Schutzbereich, Eingriff, Grundlage, ein zulässiges Ziel und dessen Verfolgung gegeben, entscheidet allein die
    Verhältnismäßigkeit: `ja` gibt `gerechtfertigt`, `nein` gibt `verletzt` (`unverhaeltnismaessig`), `offen` gibt `offen` an dieser Stufe. -/
theorem entscheidet_verhaeltnismaessig {Z : Type} [DecidableEq Z] (g : Schema Z)
    (s : Sachverhalt Z) (z : Z) (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = true)
    (h3 : s.gesetzlicheGrundlage = .ja) (h4 : s.ziel = some z) (h5 : z ∈ g.ziele)
    (h6 : s.zielVerfolgt = .ja) :
    (s.verhaeltnismaessig = .ja → pruefe g s = .gerechtfertigt) ∧
    (s.verhaeltnismaessig = .nein → pruefe g s = .verletzt .unverhaeltnismaessig) ∧
    (s.verhaeltnismaessig = .offen → pruefe g s = .offen .verhaeltnismaessigkeit) := by
  have hz : zielZulaessig g s = true := (zielZulaessig_iff g s).2 ⟨z, h4, h5⟩
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩ <;> simp [pruefe, mangel?, erstOffen, h1, h2, h3, h6, hz, h]

/-- Ist schon festgestellt, dass der Eingriff nicht gerechtfertigt ist, kommt nie `gerechtfertigt` heraus. -/
theorem feststehend_nie_gerechtfertigt {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h : nichtGerechtfertigtFeststehend g s = true) : pruefe g s ≠ .gerechtfertigt := by
  intro hg
  have := (gerechtfertigt_iff g s).1 hg
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := this
  have hz : zielZulaessig g s = true := (zielZulaessig_iff g s).2 h4
  simp [nichtGerechtfertigtFeststehend, mangel?, h1, h2, h3, h5, h6, hz] at h

/-- Kein Ergebnis ist zugleich Verletzung und gerechtfertigt: die Konstruktoren sind verschieden. -/
theorem ist_nie_verletzung_und_gerechtfertigt (m : Mangel) :
    Ergebnis.verletzt m ≠ Ergebnis.gerechtfertigt := by
  intro h; cases h

/-- Ein offenes Ergebnis ist nie „gerechtfertigt“ und nie „verletzt“: `offen` darf nicht wie „zulässig“ gelesen werden. -/
theorem offen_ist_nie_gerechtfertigt (st : Stufe) :
    Ergebnis.offen st ≠ Ergebnis.gerechtfertigt ∧ ∀ m, Ergebnis.offen st ≠ Ergebnis.verletzt m := by
  refine ⟨?_, fun m => ?_⟩ <;> intro h <;> cases h

/-- Sind alle Wertungen entschieden (`ja` oder `nein`), gibt es keinen Offen-Ausgang. -/
theorem pruefe_entschieden_nie_offen {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich ≠ .offen) (h3 : s.gesetzlicheGrundlage ≠ .offen) (h5 : s.zielVerfolgt ≠ .offen)
    (h6 : s.verhaeltnismaessig ≠ .offen) (st : Stufe) : pruefe g s ≠ .offen st := by
  obtain ⟨a, b, c, d, e, f⟩ := s
  simp only at h1 h3 h5 h6
  cases a <;> cases b <;> cases c <;> cases e <;> cases f <;> simp_all [pruefe, mangel?, erstOffen] <;>
    (split <;> simp_all)

/-! ## Verfeinerung: Eine getroffene Entscheidung kippt nie -/

/-- `s'` verfeinert `s`: dieselben Tatsachen (Eingriff, genanntes Ziel), und jede Wertung von `s` ist in `s'` entweder
    geblieben oder, wenn sie offen war, entschieden (`Wertung.Verfeinert`). -/
def Sachverhalt.Verfeinert {Z : Type} (s s' : Sachverhalt Z) : Prop :=
  Wertung.Verfeinert s.schutzbereich s'.schutzbereich ∧ s.eingriff = s'.eingriff ∧
    Wertung.Verfeinert s.gesetzlicheGrundlage s'.gesetzlicheGrundlage ∧ s.ziel = s'.ziel ∧
    Wertung.Verfeinert s.zielVerfolgt s'.zielVerfolgt ∧ Wertung.Verfeinert s.verhaeltnismaessig s'.verhaeltnismaessig

/-- Zwei Ergebnisse gleich bis auf den Grund einer Verletzung. -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  e = e' ∨ ∃ m m', e = .verletzt m ∧ e' = .verletzt m'

/-- **Monotonie (eine getroffene Entscheidung kippt nie):** Ist das Ergebnis bei offenen Wertungen schon entschieden (nicht
    `offen`), ergibt jede Verfeinerung der Wertungen dasselbe Ergebnis. Einzige Ausnahme: Bei `verletzt` kann der **Grund** wechseln,
    wenn eine zuvor offene frühere Stufe nun auch `nein` ist (etwa Zielverfolgung offen und Verhältnismäßigkeit `nein`:
    `unverhaeltnismaessig`; wird die Zielverfolgung `nein`, steht `keinLegitimesZiel`); dass der Eingriff verletzt ist, bleibt. -/
theorem pruefe_bestimmt_bleibt {Z : Type} [DecidableEq Z] (g : Schema Z) {s s' : Sachverhalt Z}
    (h : s.Verfeinert s') (hb : ∀ st, pruefe g s ≠ .offen st) : (pruefe g s).GleichBisAufGrund (pruefe g s') := by
  obtain ⟨a, b, c, d, e, f⟩ := s
  obtain ⟨a', b', c', d', e', f'⟩ := s'
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  simp only at h1 h2 h3 h4 h5 h6
  subst h2 h4
  unfold Wertung.Verfeinert at h1 h3 h5 h6
  cases a <;> cases a' <;> simp_all [pruefe, Ergebnis.GleichBisAufGrund] <;>
    (cases c <;> cases c' <;> cases e <;> cases e' <;> cases f <;> cases f' <;> cases b <;>
      simp_all [mangel?, erstOffen, zielZulaessig] <;> split <;> simp_all)

/-! ## Beispiele (alle Ausgänge) -/

/-- Beispielsachverhalt: alle Stufen bestanden. -/
def vollstaendig (z : Ziel) : Sachverhalt Ziel :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .ja, ziel := some z, zielVerfolgt := .ja,
    verhaeltnismaessig := .ja }

/-- Art 8: Eingriff zum Schutz der Gesundheit, mit Gesetz, verhältnismäßig: gerechtfertigt. -/
example : pruefe art8 (vollstaendig .gesundheit) = .gerechtfertigt := by decide

/-- Art 8: dasselbe, aber unverhältnismäßig: verletzt (die Abwägung ist hier die Wertung `nein`). -/
example : pruefe art8 { vollstaendig .gesundheit with verhaeltnismaessig := .nein }
    = .verletzt .unverhaeltnismaessig := by decide

/-- Art 8: dasselbe, aber die Abwägung ist nicht entschieden: offen an der Verhältnismäßigkeit, nie „gerechtfertigt“. -/
example : pruefe art8 { vollstaendig .gesundheit with verhaeltnismaessig := .offen }
    = .offen .verhaeltnismaessigkeit := by decide

/-- Art 8: ohne Gesetz verletzt, auch wenn die Abwägung offen ist (der Eingriff scheitert vor der Abwägung). -/
example : pruefe art8 { vollstaendig .gesundheit with gesetzlicheGrundlage := .nein }
    = .verletzt .keineGesetzlicheGrundlage ∧
    pruefe art8 { vollstaendig .gesundheit with gesetzlicheGrundlage := .nein, verhaeltnismaessig := .offen }
    = .verletzt .keineGesetzlicheGrundlage := by decide

/-- Art 8: Gesetzliche Grundlage offen: offen an dieser Stufe; mit unverhältnismäßigem Eingriff dennoch verletzt (feststehender
    Mangel). -/
example : pruefe art8 { vollstaendig .gesundheit with gesetzlicheGrundlage := .offen }
    = .offen .gesetzlicheGrundlage ∧
    pruefe art8 { vollstaendig .gesundheit with gesetzlicheGrundlage := .offen, verhaeltnismaessig := .nein }
    = .verletzt .unverhaeltnismaessig := by decide

/-- Art 8: Schutzbereich nicht eröffnet. -/
example : pruefe art8 { vollstaendig .gesundheit with schutzbereich := .nein } = .nichtBetroffen := by
  decide

/-- Art 8: Schutzbereich offen: offen (auch bei fehlender Grundlage, weil dann `nichtBetroffen` oder `verletzt` möglich ist),
    aber schon feststehend nicht gerechtfertigt. -/
example : pruefe art8 { vollstaendig .gesundheit with schutzbereich := .offen } = .offen .schutzbereich ∧
    pruefe art8 { vollstaendig .gesundheit with schutzbereich := .offen, gesetzlicheGrundlage := .nein }
      = .offen .schutzbereich ∧
    nichtGerechtfertigtFeststehend art8
      { vollstaendig .gesundheit with schutzbereich := .offen, gesetzlicheGrundlage := .nein } = true ∧
    nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with schutzbereich := .offen } = false := by
  decide

/-- Art 8: kein Eingriff. -/
example : pruefe art8 { vollstaendig .gesundheit with eingriff := false } = .keinEingriff := by
  decide

/-- Art 8: kein Ziel genannt: verletzt (auch bei offener Abwägung). -/
example : pruefe art8 { vollstaendig .gesundheit with ziel := none }
    = .verletzt .keinLegitimesZiel ∧
    pruefe art8 { vollstaendig .gesundheit with ziel := none, verhaeltnismaessig := .offen }
    = .verletzt .keinLegitimesZiel := by decide

/-- Art 8: Das Ziel wird nur vorgeschoben (Zielverfolgung `nein`): verletzt; offen: offen am Ziel. -/
example : pruefe art8 { vollstaendig .gesundheit with zielVerfolgt := .nein }
    = .verletzt .keinLegitimesZiel ∧
    pruefe art8 { vollstaendig .gesundheit with zielVerfolgt := .offen } = .offen .ziel := by decide

/-- Der Grund wechselt bei Verfeinerung (siehe `pruefe_bestimmt_bleibt`): Mit offener Zielverfolgung und `nein` bei der Abwägung
    ist es `unverhaeltnismaessig`; wird die Zielverfolgung `nein`, ist es `keinLegitimesZiel`; verletzt bleibt es beide Male. -/
example : pruefe art8 { vollstaendig .gesundheit with zielVerfolgt := .offen, verhaeltnismaessig := .nein }
    = .verletzt .unverhaeltnismaessig ∧
    pruefe art8 { vollstaendig .gesundheit with zielVerfolgt := .nein, verhaeltnismaessig := .nein }
    = .verletzt .keinLegitimesZiel := by decide

/-- Art 10 kennt den Schutz des guten Rufes. -/
example : pruefe art10 (vollstaendig .gutenRufSchuetzen) = .gerechtfertigt := by decide

/-- Art 8 kennt die territoriale Unversehrtheit nicht. -/
theorem art8_kennt_keine_territoriale_unversehrtheit :
    pruefe art8 (vollstaendig .territorialeUnversehrtheit) = .verletzt .keinLegitimesZiel := by
  decide

/-- Art 11 kennt den Schutz des guten Rufes nicht, Art 10 schon. -/
theorem art11_kennt_keinen_guten_ruf :
    pruefe art11 (vollstaendig .gutenRufSchuetzen) = .verletzt .keinLegitimesZiel ∧
    pruefe art10 (vollstaendig .gutenRufSchuetzen) = .gerechtfertigt := by
  decide

/-- Art 11: Untersagung zur Wahrung der öffentlichen Sicherheit, gesetzlich vorgesehen,
    verhältnismäßig: gerechtfertigt; sonst nicht; offen bleibt offen. -/
example : pruefe art11 (vollstaendig .oeffentlicheSicherheit) = .gerechtfertigt ∧
    pruefe art11 { vollstaendig .oeffentlicheSicherheit with verhaeltnismaessig := .nein }
      = .verletzt .unverhaeltnismaessig ∧
    pruefe art11 { vollstaendig .oeffentlicheSicherheit with verhaeltnismaessig := .offen }
      = .offen .verhaeltnismaessigkeit := by decide

/-- Die Voreinstellung der Wertungen ist `offen`: Ein Sachverhalt, der nur den Eingriff und das Ziel nennt, ist offen am
    Schutzbereich; es wird nichts still entschieden. -/
example : pruefe art8 ({ eingriff := true, ziel := some .gesundheit } : Sachverhalt Ziel)
    = .offen .schutzbereich := by decide

/-- Die Monotonie an einem Beispiel: Ist die Abwägung bei offener Zielverfolgung `nein`, bleibt „verletzt“ bei jeder Entscheidung
    der Zielverfolgung (`pruefe_bestimmt_bleibt`). -/
example :
    (pruefe art8 { vollstaendig .gesundheit with zielVerfolgt := .offen, verhaeltnismaessig := .nein }).GleichBisAufGrund
      (pruefe art8 { vollstaendig .gesundheit with zielVerfolgt := .ja, verhaeltnismaessig := .nein }) :=
  pruefe_bestimmt_bleibt art8
    (s := { vollstaendig .gesundheit with zielVerfolgt := .offen, verhaeltnismaessig := .nein })
    (s' := { vollstaendig .gesundheit with zielVerfolgt := .ja, verhaeltnismaessig := .nein })
    (by simp [Sachverhalt.Verfeinert, vollstaendig, Wertung.Verfeinert]) (by intro st; cases st <;> decide)

end AustrianLawLean.EMRK.Eingriff

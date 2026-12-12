import AustrianLawLean.Grundlagen.Wertung

/-!
# Grundrechts-Eingriffsprüfung (Art 8, 10, 11 EMRK)

Fassung: RIS, 4. Dezember 2026 (Umstellung auf Wertungen: 10. Dezember 2026, AP 191, Lauf 1; der Eingriff als Wertung: 12. Dezember 2026, AP 204), CC BY 4.0. Die Europäische Menschenrechtskonvention steht im RIS als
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
  veranstalteten Versammlung intentional verunmöglicht“ (Rechtssatz vom 1. 7. 2026). Der Eingriff ist im Modell eine `Wertung`
  (`Sachverhalt.eingriff`, AP 204, Issue #572): Ob ein Verhalten der Behörde als Eingriff zählt (hier: das intentionale Verunmöglichen der Teilnahme,
  nicht nur die förmliche Untersagung), ist eine Rechtsfrage, die der Aufrufer nach der Rechtsprechung einordnet; das Modell rechnet es nicht.
  Bleibt die Einordnung offen, ist es auch das Ergebnis (`Ergebnis.offen .eingriff`).
* **VfGH G26/2025** (ECLI:AT:VFGH:2025:G26.2025, Rechtssatz vom 7. 10. 2025, Art 10 EMRK; RIS-Dokumentnummer `JFR_20251007_25G00026_01`): „§21 Abs5
  BilDokG 2020 greift in Art10 Abs1 EMRK ein, weil die Anordnung, dass eine Auskunft auf Grund eines Verbotes wie in §21 Abs5 BilDokG 2020 nicht
  zu erteilen ist, auch auf Fälle zur Anwendung kommt, in denen nach Art10 Abs1 EMRK ein Recht auf Zugang zu Informationen besteht.“ Der Eingriff
  (hier durch ein Gesetz) hängt dort an der Reichweite des Rechts auf Zugang zu Informationen, also des Schutzbereichs; daraus schließt das Modell (Schluss, nicht Inhalt
  des Rechtssatzes), dass die Einordnung als Eingriff eine Rechtsfrage und nicht bloß eine Tatsache ist. Ein Rechtssatz, der den Eingriffsbegriff des Art 10 allgemein
  umschreibt, wurde im RIS nicht gefunden (abgefragt: `ris.py judikatur "EMRK Art10" --gericht Vfgh --anzahl 20 --text`).
* **VfGH E2102/2025** (ECLI:AT:VFGH:2026:E2102.2025, Rechtssatz vom 16. 6. 2026, Art 8 EMRK; RIS-Dokumentnummer `JFR_20260616_25E02102_01`): Der
  Rechtssatz gibt eine Aussage des VwGH wieder, nach der die Beschwerdeführerin hinsichtlich ihres Waffenschranks und Spinds „legitime Erwartungen
  der Privatheit haben können“ und die bekämpften Maßnahmen daher „(durchaus) einen Eingriff in das durch Art8 Abs1 EMRK gewährleistete Recht auf
  Achtung des Privatlebens darstellen“ könnten; das Verwaltungsgericht habe zu klären, „inwieweit der Waffenschrank und der Spind der
  Revisionswerberin tatsächlich auch zur Aufbewahrung privater Gegenstände vorgesehen gewesen seien“. Das ist ein Fall, in dem der Eingriff **noch
  offen** ist, bis feststeht, ob die Behältnisse auch für Privates bestimmt waren (dort eine Tatfrage; ob daraus „legitime Erwartungen der Privatheit“ folgen, ist die Rechtsfrage; Wiedergabe der Aussage des VwGH im Rechtssatz des VfGH, keine
  eigene Aussage des VfGH zum Eingriffsbegriff; abgefragt: `ris.py judikatur "EMRK Art8" --gericht Vfgh --anzahl 20 --text`). Ein Rechtssatz, der den
  Eingriffsbegriff des Art 8 allgemein umschreibt, wurde nicht gefunden.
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

* **Wertung:** der **Eingriff** (hat die Behörde gehandelt und zählt das als Eingriff? Nach VfGH E3165/2025 ist das weiter als die förmliche
  Untersagung, nach VfGH G26/2025 und E2102/2025 hängt es teils an der Reichweite des Schutzbereichs und an noch festzustellenden Umständen: eine
  Einordnung des Aufrufers, keine bloße Tatsache; **Pflichtfeld ohne Voreinstellung**, damit ein vergessenes Feld nie still `ja`, `nein` oder
  `offen` heißt), der **Schutzbereich** (Auslegung unbestimmter Begriffe: „Privat- und Familienleben“, „friedlich“; VfGH E1396/2026 stellt die
  Frage, ob überhaupt eine Versammlung iSd Art 11 EMRK geplant war, vor allem anderen), die **gesetzliche Grundlage** (sie hängt in den Fällen oft an unbestimmten Tatbestandsmerkmalen der Ermächtigung, etwa
  § 6 Abs 1 VersG; ob das Gesetz bestimmt und zugänglich genug ist, ist nicht modelliert), die **Zielverfolgung** (verfolgt der Eingriff das genannte Ziel
  tatsächlich: legitimes Ziel; bei den StGG-Rechten das öffentliche Interesse) und die **Verhältnismäßigkeit** („in einer demokratischen
  Gesellschaft notwendig“, „unentbehrlich“).
* **Option:** das **genannte Ziel** (`none`: keines genannt; ob es im Katalog des Abs 2 steht, ist eine Formalie, `zielZulaessig`).
* **Reihenfolge, Vorrang des Feststehenden:** Ist der Schutzbereich `nein`, ist das Grundrecht nicht betroffen (auch bei offenem Eingriff: der Eingriff
  ist dann kein Thema); ist er `offen`, ist das Ergebnis offen (es kann `nichtBetroffen`, `keinEingriff`, `verletzt` oder `gerechtfertigt` werden), auch wenn
  schon feststeht, dass der Eingriff nicht gerechtfertigt ist (`nichtGerechtfertigtFeststehend`). Ist er `ja`, entscheidet der Eingriff: `nein` ergibt
  `keinEingriff`, **`offen` ergibt `offen .eingriff`** (`pruefe_eingriff_offen`: je nachdem, wie der Eingriff eingeordnet wird, ist das Ergebnis
  `keinEingriff` oder eines der übrigen; ein feststehender Mangel ändert daran nichts, weil er nur bei einem Eingriff zählt), `ja` führt zur weiteren
  Prüfung. Ist er `ja` und gibt es einen Eingriff, schlägt ein **feststehender Mangel** (`nein` bei Grundlage,
  Zielverfolgung oder Verhältnismäßigkeit, oder ein Ziel außerhalb des Katalogs) die offenen Wertungen: das Ergebnis ist `verletzt` (`mangel?`). Sonst
  ist es `gerechtfertigt`, wenn alles `ja` ist, und andernfalls `offen` an der ersten offenen Stufe (`erstOffen`). Wie bei `VGG.Mangel.befund` und im
  UIG kann der **Grund** einer Verletzung bei Verfeinerung wechseln, die Verletzung selbst nicht (`pruefe_bestimmt_bleibt`).
* **Verhaltenserhalt:** Bei vollständig entschiedenen Wertungen (nur `ja` und `nein`) gibt es nie `offen` (`pruefe_entschieden_nie_offen`),
  und das Ergebnis ist das der früheren Fassung mit `Bool`-Stufen (das erste Scheitern bestimmt; mechanisch belegt für alle 720 Eingaben der
  Schemata Art 8, 10 und 11, verglichen mit der Fassung vor der Umstellung). Mit AP 204 ist der Eingriff selbst eine Wertung: bei `ja` und `nein`
  ist das Ergebnis das der Fassung mit `Bool` (`pruefe_wie_bisher`; mechanisch belegt für alle 7 290 Eingaben, nämlich die Schemata Art 8, 10 und 11
  mit je 1 215 Sachverhalten (alle Wertungen `ja`, `nein`, `offen`, jedes der 14 Ziele und keines) und Eingriff `ja` oder `nein`, verglichen mit
  der Fassung vor AP 204 unter anderem Namensraum; keine Abweichung). Bei `offen` ist das Ergebnis genau die Supervaluation der alten Fassung: gleich,
  wenn die Fassung mit `true` und die mit `false` dasselbe ergeben (Schutzbereich `nein` oder `offen`), sonst `offen .eingriff` (3 645 Eingaben, keine
  Abweichung; in 405 davon, nämlich bei Schutzbereich `ja`, kommt `offen .eingriff` heraus).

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
  entschieden, bleibt es bei jeder Entscheidung der offenen Wertungen gleich, bis auf den Grund einer Verletzung. Das gilt auch für den Eingriff.
* **Offen heißt: zwei Verfeinerungen gehen verschieden aus (`pruefe_offen_exakt`):** Ist das Ergebnis `offen` (an welcher Stufe auch immer), gibt es zwei
  Verfeinerungen des Sachverhalts mit entschiedenen und verschiedenen Ergebnissen (nicht nur im Grund einer Verletzung). Das ist die Exaktheit der Offen-Ausgänge
  im Sinn von `Grundlagen.WertungSchnittstelle`, aber ohne deren Instanzen: `Ergebnis` ist kein flacher Ergebnistyp, weil der Grund einer Verletzung wechseln kann;
  die Schnittstellen `Monoton` und `Exakt` sind deshalb hier nicht angeschlossen. Der Beweis geht die Fälle der festen Reihenfolge der Stufen durch; die Aussage ist
  nicht eingeschränkt (kein Vorbehalt bei mehrfach vorkommenden Wertungen nötig).
* **Der offene Eingriff (`pruefe_eingriff_offen`, `eingriff_nein_keinEingriff`, `eingriff_offen_entscheidet`, `eingriff_offen_nie_verletzt_nie_gerechtfertigt`,
  `eingriff_offen_schutzbereich_nein`):** Bei Schutzbereich `ja` und offenem Eingriff ist das Ergebnis `offen .eingriff`, nie „verletzt“ und nie „gerechtfertigt“: Mit
  `nein` wäre es `keinEingriff`, mit `ja` nie (`eingriff_offen_entscheidet`). Ein feststehender Mangel ändert daran nichts, weil er nur bei einem Eingriff zählt
  (ohne Eingriff ist „keinEingriff“ richtig, mit Eingriff „verletzt“). Feststehendes schlägt Offenes dort, wo es ohne den Eingriff feststeht: Ist der Schutzbereich
  `nein`, ist es `nichtBetroffen`, gleich wie es um den Eingriff steht.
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

/-- Die Stufen, an denen eine Prüfung offen bleiben kann (`Ergebnis.offen`): Auslegung des Schutzbereichs, Einordnung als Eingriff
    (seit AP 204: `Sachverhalt.eingriff` ist eine Wertung), gesetzliche Grundlage, legitimes Ziel (bei den StGG-Rechten: öffentliches
    Interesse) und Verhältnismäßigkeit. -/
inductive Stufe where
  /-- Stufe 1: Auslegung des Schutzbereichs (Abs 1). -/
  | schutzbereich
  /-- Stufe 2: Einordnung des staatlichen Verhaltens als Eingriff in die Ausübung. -/
  | eingriff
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
    `ja` oder `nein` einsetzt, nennt die Annahme dort, wo der Leser das Ergebnis liest. Der **Eingriff** ist seit AP 204 ebenfalls eine
    `Wertung`, aber ein **Pflichtfeld ohne Voreinstellung**: ob das Verhalten der Behörde als Eingriff zählt, ist eine Einordnung des
    Aufrufers (VfGH E3165/2025), und ein vergessenes Feld darf nicht still `ja`, `nein` oder `offen` heißen. Als Formalie bleibt die
    Frage, ob das genannte Ziel im Katalog des Abs 2 steht, ein `Bool` (`zielZulaessig`). -/
structure Sachverhalt (Z : Type) where
  /-- Stufe 1: Ist der Schutzbereich des Grundrechts eröffnet (Abs 1)? Auslegung unbestimmter Begriffe (Privat- und
      Familienleben, friedliche Versammlung): Wertung. -/
  schutzbereich : Wertung := .offen
  /-- Stufe 2: Liegt ein Eingriff in die Ausübung vor? Der Aufrufer entnimmt dem Fall, was der Staat getan hat, und ordnet es ein; was als
      Eingriff zählt, ist nach VfGH E3165/2025 weiter als die förmliche Untersagung (Rechtsfrage, daher Wertung). **Ohne Voreinstellung**:
      Der Aufrufer muss `ja`, `nein` oder `offen` ausdrücklich nennen. `offen` ergibt `Ergebnis.offen .eingriff`, wenn der Schutzbereich
      `ja` ist. -/
  eingriff : Wertung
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
    der Eingriff `nein`, ist es `keinEingriff`; ist der Eingriff `offen`, ist das Ergebnis `offen .eingriff`: Es ist `keinEingriff` oder eines der
    übrigen Ergebnisse (verletzt, gerechtfertigt, offen an einer späteren Stufe), je nachdem, wie der Eingriff eingeordnet wird, und ein
    feststehender Mangel ändert daran nichts, weil er nur bei einem Eingriff zählt. Ist der Eingriff `ja`, gilt: Ein **feststehender Mangel** (`mangel?`) ergibt `verletzt` auch dann, wenn eine
    andere Stufe offen ist; ohne Mangel ist das Ergebnis `gerechtfertigt`, wenn alle Stufen `ja` sind, und sonst `offen` an der ersten
    offenen Stufe. Bei vollständig entschiedenen Werten (nur `ja` und `nein`) kommt nie `offen` heraus (`pruefe_entschieden_nie_offen`)
    und das Ergebnis ist das des früheren Schemas mit `Bool`-Stufen (das erste Scheitern bestimmt). -/
def pruefe {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Ergebnis :=
  match s.schutzbereich with
  | .nein => .nichtBetroffen
  | .offen => .offen .schutzbereich
  | .ja =>
    match s.eingriff with
    | .nein => .keinEingriff
    | .offen => .offen .eingriff
    | .ja =>
      match mangel? g s with
      | some m => .verletzt m
      | none => match erstOffen s with
        | some st => .offen st
        | none => .gerechtfertigt

/-- Die Prüfung in der Fassung **vor AP 204**, als Bezugspunkt für den Verhaltenserhalt: der Eingriff ist ein eigener `Bool`-Parameter `e`
    (das Feld `Sachverhalt.eingriff` wird nicht gelesen). `pruefe_wie_bisher` zeigt: Wo der Eingriff `ja` oder `nein` ist, gibt `pruefe`
    dasselbe wie diese Fassung (mit `e = true` für `ja`, `e = false` für `nein`). Die Definition dient nur dem Beweis; Aufrufer benutzen `pruefe`. -/
def pruefeMitBool {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) (e : Bool) : Ergebnis :=
  match s.schutzbereich with
  | .nein => .nichtBetroffen
  | .offen => .offen .schutzbereich
  | .ja =>
    if e = false then .keinEingriff
    else match mangel? g s with
      | some m => .verletzt m
      | none => match erstOffen s with
        | some st => .offen st
        | none => .gerechtfertigt

/-- Steht schon fest, dass der Eingriff **nicht** gerechtfertigt ist, gleich wie die offenen Wertungen ausfallen? Das gilt bei
    `nein` im Schutzbereich, bei `nein` beim Eingriff und bei einem feststehenden Mangel (der bei offenem Eingriff nur sagt: auch mit Eingriff
    ist es nicht gerechtfertigt, und ohne Eingriff ist es `keinEingriff`). Ein `false` heißt nur: noch nicht festgestellt (kein „gerechtfertigt“). -/
def nichtGerechtfertigtFeststehend {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Bool :=
  decide (s.schutzbereich = .nein) || decide (s.eingriff = .nein) || (mangel? g s).isSome

/-- Das Ziel steht im Katalog genau dann, wenn eines genannt ist und es dort vorkommt. -/
theorem zielZulaessig_iff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    zielZulaessig g s = true ↔ ∃ z, s.ziel = some z ∧ z ∈ g.ziele := by
  unfold zielZulaessig
  cases h : s.ziel with
  | none => simp
  | some z => simp

/-- Gerechtfertigt genau dann, wenn alle Stufen bestanden sind: Schutzbereich `ja`, Eingriff, gesetzliche Grundlage `ja`,
    ein Ziel im Katalog, Zielverfolgung `ja` und Verhältnismäßigkeit `ja`. Auch der Eingriff muss `ja` sein: `nein` und `offen` genügen nicht. -/
theorem gerechtfertigt_iff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    pruefe g s = .gerechtfertigt ↔
      (s.schutzbereich = .ja ∧ s.eingriff = .ja ∧ s.gesetzlicheGrundlage = .ja ∧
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
    (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = .ja) (h3 : s.gesetzlicheGrundlage = .nein) :
    pruefe g s = .verletzt .keineGesetzlicheGrundlage := by
  simp [pruefe, mangel?, h1, h2, h3]

/-- **Was bei offener Wertung feststeht (Katalog):** Steht das genannte Ziel nicht im Katalog des Abs 2 (oder ist keines genannt)
    und fehlt die Grundlage nicht, ist der Eingriff verletzt (`keinLegitimesZiel`), auch wenn Zielverfolgung und
    Verhältnismäßigkeit offen sind. -/
theorem ziel_ausserhalb_katalog_verletzt {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = .ja) (h3 : s.gesetzlicheGrundlage ≠ .nein)
    (h4 : zielZulaessig g s = false) : pruefe g s = .verletzt .keinLegitimesZiel := by
  simp [pruefe, mangel?, h1, h2, h3, h4]

/-- Sind Schutzbereich, Eingriff, Grundlage, ein zulässiges Ziel und dessen Verfolgung gegeben, entscheidet allein die
    Verhältnismäßigkeit: `ja` gibt `gerechtfertigt`, `nein` gibt `verletzt` (`unverhaeltnismaessig`), `offen` gibt `offen` an dieser Stufe. -/
theorem entscheidet_verhaeltnismaessig {Z : Type} [DecidableEq Z] (g : Schema Z)
    (s : Sachverhalt Z) (z : Z) (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = .ja)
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

/-- Sind alle Wertungen entschieden (`ja` oder `nein`, auch der Eingriff), gibt es keinen Offen-Ausgang. -/
theorem pruefe_entschieden_nie_offen {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich ≠ .offen) (h2 : s.eingriff ≠ .offen) (h3 : s.gesetzlicheGrundlage ≠ .offen)
    (h5 : s.zielVerfolgt ≠ .offen) (h6 : s.verhaeltnismaessig ≠ .offen) (st : Stufe) : pruefe g s ≠ .offen st := by
  obtain ⟨a, b, c, d, e, f⟩ := s
  simp only at h1 h2 h3 h5 h6
  cases a <;> cases b <;> cases c <;> cases e <;> cases f <;> simp_all [pruefe, mangel?, erstOffen] <;>
    (split <;> simp_all)

/-! ## Der Eingriff als Wertung (AP 204) -/

/-- **Verhaltenserhalt:** Ist der Eingriff `ja` oder `nein` (`Wertung.ofBool e`), gibt `pruefe` dasselbe wie die Fassung vor AP 204 mit dem
    `Bool` `e` (`pruefeMitBool`), für jedes Schema und jeden Sachverhalt. Ein Aufrufer, der früher `eingriff := true` schrieb, schreibt jetzt
    `.ja` und bekommt dasselbe Ergebnis, bei `false` und `.nein` ebenso. -/
theorem pruefe_wie_bisher {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) (e : Bool)
    (h : s.eingriff = Wertung.ofBool e) : pruefe g s = pruefeMitBool g s e := by
  cases e <;> simp [Wertung.ofBool] at h <;> simp [pruefe, pruefeMitBool, h]

/-- **Kein Eingriff (`nein`):** Ist der Schutzbereich `ja` und der Eingriff `nein`, ist das Ergebnis `keinEingriff`, auch wenn die übrigen
    Stufen offen sind oder Mängel haben. -/
theorem eingriff_nein_keinEingriff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = .nein) : pruefe g s = .keinEingriff := by
  simp [pruefe, h1, h2]

/-- **Offener Eingriff:** Ist der Schutzbereich `ja` und der Eingriff `offen`, ist das Ergebnis `offen` an der Stufe `eingriff`. Es hängt
    wirklich am Eingriff (`eingriff_offen_entscheidet`); weder ein feststehender Mangel noch die offenen Wertungen ändern das. -/
theorem pruefe_eingriff_offen {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .ja) (h2 : s.eingriff = .offen) : pruefe g s = .offen .eingriff := by
  simp [pruefe, h1, h2]

/-- **Feststehendes schlägt Offenes:** Ist der Schutzbereich `nein`, ist das Grundrecht nicht betroffen, gleich wie es um den Eingriff
    steht; der offene Eingriff ist dann kein Thema. -/
theorem eingriff_offen_schutzbereich_nein {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .nein) : pruefe g s = .nichtBetroffen := by
  simp [pruefe, h1]

/-- **Ein offener Eingriff ist nie „verletzt“ und nie „gerechtfertigt“:** Bei offener Einordnung als Eingriff kommt weder eine Verletzung
    noch „gerechtfertigt“ heraus (für jeden Schutzbereich: `nichtBetroffen`, `offen .schutzbereich` oder `offen .eingriff`). -/
theorem eingriff_offen_nie_verletzt_nie_gerechtfertigt {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h : s.eingriff = .offen) : pruefe g s ≠ .gerechtfertigt ∧ ∀ m, pruefe g s ≠ .verletzt m := by
  cases hs : s.schutzbereich <;> simp [pruefe, hs, h]

/-- **Der Eingriff entscheidet wirklich:** Bei Schutzbereich `ja` ergibt derselbe Sachverhalt mit Eingriff `nein` das Ergebnis
    `keinEingriff`, mit Eingriff `ja` hingegen nie `keinEingriff`. Darum darf das Ergebnis bei offenem Eingriff nicht entschieden werden
    (kein „erlaubt“ aus einem Mangel, kein „nicht verletzt“ aus dem Verfahren). -/
theorem eingriff_offen_entscheidet {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z)
    (h1 : s.schutzbereich = .ja) :
    pruefe g { s with eingriff := .nein } = .keinEingriff ∧ pruefe g { s with eingriff := .ja } ≠ .keinEingriff := by
  refine ⟨by simp [pruefe, h1], ?_⟩
  simp only [pruefe, h1]
  split
  · simp
  · split <;> simp

/-! ## Verfeinerung: Eine getroffene Entscheidung kippt nie -/

/-- `s'` verfeinert `s`: dasselbe genannte Ziel, und jede Wertung von `s` (auch der Eingriff) ist in `s'` entweder
    geblieben oder, wenn sie offen war, entschieden (`Wertung.Verfeinert`). -/
def Sachverhalt.Verfeinert {Z : Type} (s s' : Sachverhalt Z) : Prop :=
  Wertung.Verfeinert s.schutzbereich s'.schutzbereich ∧ Wertung.Verfeinert s.eingriff s'.eingriff ∧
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
  subst h4
  unfold Wertung.Verfeinert at h1 h2 h3 h5 h6
  cases a <;> cases a' <;> simp_all [pruefe, Ergebnis.GleichBisAufGrund] <;>
    (cases b <;> cases b' <;> simp_all) <;>
    (cases c <;> cases c' <;> cases e <;> cases e' <;> cases f <;> cases f' <;>
      simp_all [mangel?, erstOffen, zielZulaessig] <;> split <;> simp_all)

/-! ## Exaktheit: Ein offenes Ergebnis hängt an einer offenen Wertung

Die Schnittstelle `Grundlagen.WertungSchnittstelle` (`Monoton`, `Exakt`) ist hier **nicht** angeschlossen: Das Ergebnis `Ergebnis` ist kein flacher
Ergebnistyp, weil der Grund einer Verletzung bei Verfeinerung wechseln kann (`GleichBisAufGrund`). Die beiden Sätze `pruefe_bestimmt_bleibt`
(Monotonie, bis auf den Grund) und `pruefe_offen_exakt` (Exaktheit) sagen das Entsprechende unmittelbar für `pruefe`. -/

/-- Entscheidet `offen` mit `w` und lässt Entschiedenes stehen (Hilfsfunktion für `pruefe_offen_exakt`). -/
def fuelleWertung (w : Wertung) : Wertung → Wertung
  | .offen => w
  | x => x

/-- Alle offenen Wertungen eines Sachverhalts (auch der Eingriff) mit `w` entscheiden (Hilfsfunktion für `pruefe_offen_exakt`). -/
def Sachverhalt.fuelle {Z : Type} (w : Wertung) (s : Sachverhalt Z) : Sachverhalt Z :=
  { s with
    schutzbereich := fuelleWertung w s.schutzbereich
    eingriff := fuelleWertung w s.eingriff
    gesetzlicheGrundlage := fuelleWertung w s.gesetzlicheGrundlage
    zielVerfolgt := fuelleWertung w s.zielVerfolgt
    verhaeltnismaessig := fuelleWertung w s.verhaeltnismaessig }

theorem fuelleWertung_verfeinert (w x : Wertung) : Wertung.Verfeinert x (fuelleWertung w x) := by
  cases x <;> simp [fuelleWertung, Wertung.Verfeinert]

theorem Sachverhalt.fuelle_verfeinert {Z : Type} (w : Wertung) (s : Sachverhalt Z) : s.Verfeinert (s.fuelle w) :=
  ⟨fuelleWertung_verfeinert _ _, fuelleWertung_verfeinert _ _, fuelleWertung_verfeinert _ _, rfl,
    fuelleWertung_verfeinert _ _, fuelleWertung_verfeinert _ _⟩

theorem fuelleWertung_ne_offen {w : Wertung} (hw : w ≠ .offen) (x : Wertung) : fuelleWertung w x ≠ .offen := by
  cases x <;> simp [fuelleWertung, hw]

/-- **Satz (Exaktheit):** Ist das Ergebnis offen, gibt es zwei Verfeinerungen des Sachverhalts, deren Ergebnisse entschieden und
    verschieden sind (nicht nur im Grund einer Verletzung verschieden). Das gilt für jede offene Stufe, auch für den Eingriff: Ein
    `offen .eingriff` hängt wirklich an der Einordnung des Eingriffs (`keinEingriff` gegen eine Entscheidung in der Sache), ein
    `offen .schutzbereich` am Schutzbereich (`nichtBetroffen` gegen den Rest). Zusammen mit `pruefe_bestimmt_bleibt` heißt das: `pruefe` ist genau
    dann offen, wenn zwei Verfeinerungen verschieden ausgehen (bis auf den Grund einer Verletzung). Der Beweis geht die Fälle der festen
    Reihenfolge der Stufen durch (er braucht `WertungSchnittstelle.einmalig_exakt` nicht); der Eingriff kommt nur in `pruefe` selbst vor,
    nicht in `mangel?` und `erstOffen`. -/
theorem pruefe_offen_exakt {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) (st : Stufe)
    (h : pruefe g s = .offen st) :
    ∃ s1 s2 : Sachverhalt Z, s.Verfeinert s1 ∧ s.Verfeinert s2 ∧ (∀ st, pruefe g s1 ≠ .offen st) ∧
      (∀ st, pruefe g s2 ≠ .offen st) ∧ ¬ (pruefe g s1).GleichBisAufGrund (pruefe g s2) := by
  have hent : ∀ (t : Sachverhalt Z), t.schutzbereich ≠ .offen → t.eingriff ≠ .offen → t.gesetzlicheGrundlage ≠ .offen →
      t.zielVerfolgt ≠ .offen → t.verhaeltnismaessig ≠ .offen → ∀ st, pruefe g t ≠ .offen st :=
    fun t h1 h2 h3 h5 h6 st => pruefe_entschieden_nie_offen g t h1 h2 h3 h5 h6 st
  have hj : (Wertung.ja : Wertung) ≠ .offen := by decide
  have hn : (Wertung.nein : Wertung) ≠ .offen := by decide
  have vf : ∀ (w : Wertung) (a b c d : Wertung), Wertung.Verfeinert s.schutzbereich a → Wertung.Verfeinert s.eingriff b →
      Wertung.Verfeinert s.gesetzlicheGrundlage c → Wertung.Verfeinert s.zielVerfolgt d →
      Wertung.Verfeinert s.verhaeltnismaessig (fuelleWertung w s.verhaeltnismaessig) →
      s.Verfeinert { s.fuelle w with schutzbereich := a, eingriff := b, gesetzlicheGrundlage := c, zielVerfolgt := d } :=
    fun w a b c d ha hb hc hd he => ⟨ha, hb, hc, rfl, hd, he⟩
  unfold pruefe at h
  split at h
  · cases h
  · rename_i hs
    -- Schutzbereich offen: `nein` gegen `ja`
    refine ⟨{ s.fuelle .ja with schutzbereich := .nein }, { s.fuelle .ja with schutzbereich := .ja }, ?_, ?_, ?_, ?_, ?_⟩
    · exact vf .ja _ _ _ _ (Or.inl hs) (fuelleWertung_verfeinert _ _) (fuelleWertung_verfeinert _ _)
        (fuelleWertung_verfeinert _ _) (fuelleWertung_verfeinert _ _)
    · exact vf .ja _ _ _ _ (Or.inl hs) (fuelleWertung_verfeinert _ _) (fuelleWertung_verfeinert _ _)
        (fuelleWertung_verfeinert _ _) (fuelleWertung_verfeinert _ _)
    · exact hent _ hn (fuelleWertung_ne_offen hj _) (fuelleWertung_ne_offen hj _) (fuelleWertung_ne_offen hj _) (fuelleWertung_ne_offen hj _)
    · exact hent _ hj (fuelleWertung_ne_offen hj _) (fuelleWertung_ne_offen hj _) (fuelleWertung_ne_offen hj _) (fuelleWertung_ne_offen hj _)
    · simp only [pruefe, Ergebnis.GleichBisAufGrund, Sachverhalt.fuelle]
      split <;> (try split) <;> (try split) <;> (try split) <;> simp
  · rename_i hs
    have hs' : (s.fuelle .ja).schutzbereich = .ja := by simp [Sachverhalt.fuelle, fuelleWertung, hs]
    have hfd := fun w => fuelleWertung_ne_offen (w := .ja) hj w
    split at h
    · cases h
    · -- Eingriff offen: `keinEingriff` gegen eine Entscheidung in der Sache
      rename_i he
      obtain ⟨e1, e2⟩ := eingriff_offen_entscheidet g (s.fuelle .ja) hs'
      refine ⟨{ s.fuelle .ja with eingriff := .nein }, { s.fuelle .ja with eingriff := .ja }, ?_, ?_, ?_, ?_, ?_⟩
      · exact vf .ja _ _ _ _ (fuelleWertung_verfeinert _ _) (Or.inl he) (fuelleWertung_verfeinert _ _)
          (fuelleWertung_verfeinert _ _) (fuelleWertung_verfeinert _ _)
      · exact vf .ja _ _ _ _ (fuelleWertung_verfeinert _ _) (Or.inl he) (fuelleWertung_verfeinert _ _)
          (fuelleWertung_verfeinert _ _) (fuelleWertung_verfeinert _ _)
      · exact hent _ (hfd _) hn (hfd _) (hfd _) (hfd _)
      · exact hent _ (hfd _) hj (hfd _) (hfd _) (hfd _)
      · unfold Ergebnis.GleichBisAufGrund
        rw [e1]
        simp only [Ne] at e2
        simp [Ne.symm e2]
    · rename_i he
      split at h
      · cases h
      · rename_i hm
        -- kein feststehender Mangel: `gerechtfertigt` (alles `ja`) gegen `verletzt` (eine offene Stufe `nein`)
        unfold mangel? at hm
        have m1 : s.gesetzlicheGrundlage ≠ .nein := fun hx => by simp [hx] at hm
        have m2 : zielZulaessig g s = true := by
          cases hzz : zielZulaessig g s
          · simp [hzz, m1] at hm
          · rfl
        have m3 : s.zielVerfolgt ≠ .nein := fun hx => by simp [hx, m1, m2] at hm
        have m4 : s.verhaeltnismaessig ≠ .nein := fun hx => by simp [hx, m1, m2, m3] at hm
        have hfj' : ∀ x : Wertung, x ≠ .nein → fuelleWertung .ja x = .ja := by
          intro x hx; cases x <;> simp_all [fuelleWertung]
        obtain ⟨t, ht⟩ : ∃ t, t = s.fuelle .ja := ⟨_, rfl⟩
        have hsv : s.Verfeinert t := ht ▸ Sachverhalt.fuelle_verfeinert .ja s
        obtain ⟨v1, v2, v3, v4, v5, v6⟩ := hsv
        have t1 : t.schutzbereich = .ja := by subst ht; show fuelleWertung .ja s.schutzbereich = .ja; rw [hs]; rfl
        have t2 : t.eingriff = .ja := by subst ht; show fuelleWertung .ja s.eingriff = .ja; rw [he]; rfl
        have t3 : t.gesetzlicheGrundlage = .ja := by subst ht; exact hfj' _ m1
        have t5 : t.zielVerfolgt = .ja := by subst ht; exact hfj' _ m3
        have t6 : t.verhaeltnismaessig = .ja := by subst ht; exact hfj' _ m4
        have htz : zielZulaessig g t = true := by subst ht; exact m2
        have n1 : t.schutzbereich ≠ .offen := by rw [t1]; exact hj
        have n2 : t.eingriff ≠ .offen := by rw [t2]; exact hj
        have n3 : t.gesetzlicheGrundlage ≠ .offen := by rw [t3]; exact hj
        have n5 : t.zielVerfolgt ≠ .offen := by rw [t5]; exact hj
        have n6 : t.verhaeltnismaessig ≠ .offen := by rw [t6]; exact hj
        have hfj : pruefe g t = .gerechtfertigt :=
          (gerechtfertigt_iff g t).2 ⟨t1, t2, t3, (zielZulaessig_iff g t).1 htz, t5, t6⟩
        have hex : s.gesetzlicheGrundlage = .offen ∨ s.zielVerfolgt = .offen ∨ s.verhaeltnismaessig = .offen := by
          by_cases g1 : s.gesetzlicheGrundlage = .offen
          · exact Or.inl g1
          by_cases g2 : s.zielVerfolgt = .offen
          · exact Or.inr (Or.inl g2)
          by_cases g3 : s.verhaeltnismaessig = .offen
          · exact Or.inr (Or.inr g3)
          exfalso
          simp [erstOffen, g1, g2, g3] at h
        rcases hex with g1 | g2 | g3
        · have hv : pruefe g { t with gesetzlicheGrundlage := .nein } = .verletzt .keineGesetzlicheGrundlage :=
            ohne_grundlage_verletzt g _ t1 t2 rfl
          refine ⟨t, { t with gesetzlicheGrundlage := .nein }, ⟨v1, v2, v3, v4, v5, v6⟩, ⟨v1, v2, Or.inl g1, v4, v5, v6⟩,
            hent _ n1 n2 n3 n5 n6, hent _ n1 n2 hn n5 n6, ?_⟩
          rw [hfj, hv]; simp [Ergebnis.GleichBisAufGrund]
        · have hv : pruefe g { t with zielVerfolgt := .nein } = .verletzt .keinLegitimesZiel := by
            simp [pruefe, mangel?, t1, t2, t3]
          refine ⟨t, { t with zielVerfolgt := .nein }, ⟨v1, v2, v3, v4, v5, v6⟩, ⟨v1, v2, v3, v4, Or.inl g2, v6⟩,
            hent _ n1 n2 n3 n5 n6, hent _ n1 n2 n3 hn n6, ?_⟩
          rw [hfj, hv]; simp [Ergebnis.GleichBisAufGrund]
        · have hv : pruefe g { t with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig := by
            obtain ⟨z, hz1, hz2⟩ := (zielZulaessig_iff g t).1 htz
            simp [pruefe, mangel?, zielZulaessig, t1, t2, t3, t5, hz1, hz2]
          refine ⟨t, { t with verhaeltnismaessig := .nein }, ⟨v1, v2, v3, v4, v5, v6⟩, ⟨v1, v2, v3, v4, v5, Or.inl g3⟩,
            hent _ n1 n2 n3 n5 n6, hent _ n1 n2 n3 n5 hn, ?_⟩
          rw [hfj, hv]; simp [Ergebnis.GleichBisAufGrund]

/-! ## Beispiele (alle Ausgänge) -/

/-- Beispielsachverhalt: alle Stufen bestanden. -/
def vollstaendig (z : Ziel) : Sachverhalt Ziel :=
  { schutzbereich := .ja, eingriff := .ja, gesetzlicheGrundlage := .ja, ziel := some z, zielVerfolgt := .ja,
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

/-- Art 8: Der Eingriff ist offen (die Einordnung als Eingriff ist nicht entschieden): offen am Eingriff, nie „verletzt“ und nie
    „gerechtfertigt“, auch wenn Grundlage, Ziel und Abwägung offen sind oder ein Mangel feststeht; mit `ja` und `nein` beim Eingriff
    ergeben sich die beiden Ausgänge, zwischen denen die Prüfung offen ist. -/
example : pruefe art8 { vollstaendig .gesundheit with eingriff := .offen } = .offen .eingriff ∧
    pruefe art8 { vollstaendig .gesundheit with eingriff := .offen, gesetzlicheGrundlage := .nein } = .offen .eingriff ∧
    pruefe art8 { vollstaendig .gesundheit with eingriff := .offen, verhaeltnismaessig := .offen } = .offen .eingriff ∧
    pruefe art8 { vollstaendig .gesundheit with eingriff := .nein } = .keinEingriff ∧
    pruefe art8 { vollstaendig .gesundheit with eingriff := .ja } = .gerechtfertigt ∧
    pruefe art8 { vollstaendig .gesundheit with eingriff := .ja, gesetzlicheGrundlage := .nein }
      = .verletzt .keineGesetzlicheGrundlage := by decide

/-- Art 8: Feststehendes schlägt Offenes: Ist der Schutzbereich `nein`, ist es `nichtBetroffen`, auch bei offenem Eingriff; ist er
    `offen`, bleibt es offen am Schutzbereich (der erste offene Schritt). -/
example : pruefe art8 { vollstaendig .gesundheit with schutzbereich := .nein, eingriff := .offen } = .nichtBetroffen ∧
    pruefe art8 { vollstaendig .gesundheit with schutzbereich := .offen, eingriff := .offen } = .offen .schutzbereich ∧
    pruefe art8 { vollstaendig .gesundheit with schutzbereich := .offen, eingriff := .nein } = .offen .schutzbereich := by
  decide

/-- Art 8: Beim offenen Eingriff steht „nicht gerechtfertigt“ nur fest, wenn schon ein Mangel feststeht (mit Eingriff verletzt, ohne
    Eingriff `keinEingriff`); sonst ist „gerechtfertigt“ noch möglich. -/
example : nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with eingriff := .offen } = false ∧
    nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with eingriff := .offen, gesetzlicheGrundlage := .nein } = true ∧
    nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with eingriff := .nein } = true := by decide

/-- Art 8: Schutzbereich nicht eröffnet. -/
example : pruefe art8 { vollstaendig .gesundheit with schutzbereich := .nein } = .nichtBetroffen := by
  decide

/-- Art 8: Bei `nein` im Schutzbereich steht „nicht gerechtfertigt“ fest, auch wenn sonst alles `ja` ist, und gleich wie es um den Eingriff steht
    (`nichtGerechtfertigtFeststehend` liest den Schutzbereich); bei `ja` im Schutzbereich und offenem Eingriff ohne Mangel noch nicht. -/
example : nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with schutzbereich := .nein } = true ∧
    nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with schutzbereich := .nein, eingriff := .offen } = true ∧
    nichtGerechtfertigtFeststehend art8 { vollstaendig .gesundheit with eingriff := .offen } = false := by decide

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
example : pruefe art8 { vollstaendig .gesundheit with eingriff := .nein } = .keinEingriff := by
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
    Schutzbereich; es wird nichts still entschieden. Der Eingriff selbst hat keine Voreinstellung (ein Pflichtfeld). -/
example : pruefe art8 ({ eingriff := .ja, ziel := some .gesundheit } : Sachverhalt Ziel)
    = .offen .schutzbereich := by decide

/-- Die Exaktheit am Beispiel des offenen Eingriffs: Mit `nein` beim Eingriff ist es `keinEingriff`, mit `ja` ist es `gerechtfertigt`;
    beides sind Verfeinerungen des offenen Sachverhalts (`pruefe_offen_exakt`). -/
example :
    ∃ s1 s2 : Sachverhalt Ziel, ({ vollstaendig .gesundheit with eingriff := .offen } : Sachverhalt Ziel).Verfeinert s1 ∧
      ({ vollstaendig .gesundheit with eingriff := .offen } : Sachverhalt Ziel).Verfeinert s2 ∧
      pruefe art8 s1 = .keinEingriff ∧ pruefe art8 s2 = .gerechtfertigt :=
  ⟨{ vollstaendig .gesundheit with eingriff := .nein }, vollstaendig .gesundheit,
    by simp [Sachverhalt.Verfeinert, vollstaendig, Wertung.Verfeinert], by simp [Sachverhalt.Verfeinert, vollstaendig, Wertung.Verfeinert],
    by decide, by decide⟩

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

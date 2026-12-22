import AustrianLawLean.EO.Gesellschaftsanteil339
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Elektronische Abfrage von Exekutionsdaten (§§ 427 bis 431 EO)

Wann ein Gläubiger oder Schuldner in Daten über Exekutionsverfahren einsehen darf, welche Verfahren und Angaben erfasst sind (§ 427), wie die Abfrage durchgeführt wird und welche Suchbegriffe und Angaben nötig sind (§ 428), wie Missbrauch verhindert wird: Zweckbindung, Vernichtung, Protokolle, 25 Abfragen je Tag (§ 429), welche Kontrollen, Untersagungen und Einsichtsrechte bestehen (§ 430) und welche Verwaltungsstrafe droht (§ 431). Das Jahr vor der Abfrage (§ 427 Abs 1 Z 3) wird wie bei § 339 Abs 3 zurückgerechnet (`ZPO.Aufkuendigung560.monateVorTermin560`).

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 427 (`NOR40233943`), § 428 (`NOR40233944`), § 429 (`NOR40233945`), § 430 (`NOR40233946`), § 431 (`NOR40194094`).

Zitierte Normen außerhalb der Fassung: EO § 339 Abs 3 (`NOR40233859`, in `Gesellschaftsanteil339`, nur das Muster der Rückrechnung); ZPO § 560 (`NOR12020706`, in `ZPO.Aufkuendigung560`, über `ZPO.Aufkuendigung560.monateVorTermin560`).

Zitate:
* **§ 427 EO:**
  * § 427 Abs 1 Satz 1: „Ein Gläubiger kann zur Beurteilung, ob er einen Rechtsstreit oder ein Exekutions- oder Insolvenzverfahren einleiten oder weiterführen soll, in folgende Daten über Exekutionsverfahren, die gegen seinen Schuldner wegen Geldforderungen geführt werden, elektronisch Einsicht nehmen, wenn er eine Forderung und berechtigte Zweifel an der Bonität des Schuldners bescheinigt:“
  * § 427 Abs 1 Z 1: „das Exekutionsgericht, das Aktenzeichen und die Höhe der betriebenen Forderungen der Verfahren, die länger als ein Monat seit der Bewilligung anhängig und weder eingestellt noch unter vollständiger Befriedigung des Gläubigers beendet sind und bei denen auch nicht zwei Jahre seit dem letzten in die Daten aufgenommenen Exekutionsschritt abgelaufen sind, samt dem Hinweis auf eine Aufschiebung des Exekutionsverfahrens und die Art der Exekutionsmittel,“
  * § 427 Abs 1 Z 2: „bei solchen Exekutionsverfahren auf bewegliche körperliche Sachen die erfolgten Pfändungen und ergebnislosen Vollzugsversuche, und“
  * § 427 Abs 1 Z 3: „die Tatsache, dass innerhalb eines Jahres vor der Abfrage ein Vermögensverzeichnis abgegeben wurde.“
  * § 427 Abs 2 Satz 1: „Abfrageberechtigt sind Rechtsanwälte und Notare als Vertreter von Gläubigern sowie folgende inländische Körperschaften des öffentlichen Rechts als Gläubiger:“
  * § 427 Abs 2 Z 1: „Gebietskörperschaften und“
  * § 427 Abs 2 Z 2: „Sozialversicherungsträger.“
  * § 427 Abs 3 Satz 1: „Ein Schuldner kann zur Vorbereitung eines Insolvenz-, Restrukturierungs- oder Reorganisationsverfahrens oder seiner sonstigen Entschuldung in die in Abs. 1 genannten, seine Person betreffenden Daten einsehen.“
  * § 427 Abs 3 Satz 2: „Abfrageberechtigt sind Rechtsanwälte, Notare und anerkannte Schuldenberatungsstellen als Vertreter des Schuldners.“
* **§ 428 EO:**
  * § 428 Abs 1 Satz 1: „Die Abfrage erfolgt über die vom Bundesminister für Justiz beauftragten Verrechnungsstellen.“
  * § 428 Abs 1 Satz 2: „Diese haben sicherzustellen, dass nur dem abfrageberechtigten Personenkreis Einsicht gewährt wird.“
  * § 428 Abs 2 Satz 1: „Rechtsanwälte und Notare sind unter Angabe ihres Anschriftcodes für die Teilnahme am elektronischen Rechtsverkehr abfrageberechtigt.“
  * § 428 Abs 2 Satz 2: „Dienstleistenden europäischen Rechtsanwälten (§ 2 EIRAG) erteilt das Bundesministerium für Justiz nach Nachweis ihrer Berechtigung nach § 1 EIRAG eine auf ein Jahr befristete Abfrageberechtigung; als Ort der inländischen Dienstleistungserbringung gilt der Sitz der zuerst in Anspruch genommenen Verrechnungsstelle.“
  * § 428 Abs 3 Satz 1: „Als Suchbegriff sind der Name (Vor- und Familienname oder Firma) und die Postleitzahl der Adresse des Schuldners einzugeben.“
  * § 428 Abs 3 Satz 2: „Statt der Postleitzahl oder zusätzlich können auch das Geburtsdatum und die Firmenbuch- oder Vereinsregisternummer oder Gewerbeinformationssystem Austria-Zahl (GISA-Zahl) oder die im Ergänzungsregister vergebene Ordnungsnummer (ErsB-Ordnungsnummer) angeführt werden.“
  * § 428 Abs 3 Satz 3: „Zu Dokumentationszwecken sind der Name des Gläubigers und seine Adresse sowie der Exekutionstitel oder die Tatsachen, auf die sich die Forderung gründet, und die Höhe der Forderung gegen den Schuldner sowie die Zweifel an der Bonität anzugeben.“
  * § 428 Abs 3 Satz 4: „Es ist zu ergänzen, ob ein Rechtsstreit oder ein Exekutions- oder Insolvenzverfahren eingeleitet wird.“
  * § 428 Abs 3 Satz 5: „Bei der Abfrage durch den Schuldnervertreter ist zu Dokumentationszwecken der Grund der Einsicht zu dokumentieren.“
  * § 428 Abs 4: „Mit dem Abfrageergebnis sind zur näheren Bestimmung des Schuldners dessen Adresse, sowie – soweit vorhanden – dessen Geburtsdatum, Firmenbuch- oder Vereinsregisternummer oder Gewerbeinformationssystem Austria-Zahl (GISA-Zahl) oder die im Ergänzungsregister vergebene Ordnungsnummer (ErsB-Ordnungsnummer) anzugeben und auf einen Doppelgängerfall hinzuweisen.“
* **§ 429 EO:**
  * § 429 Abs 1: „Das Abfrageergebnis und die ergänzenden Angaben dürfen nur für die Zwecke des § 427 verwendet, darüber hinaus aber nicht verarbeitet und übermittelt werden; sie sind gesondert und geschützt aufzubewahren sowie nach Wegfall des Zwecks, spätestens jedoch ein Jahr nach der Abfrage, zu vernichten.“
  * § 429 Abs 2 Satz 1: „Die Bundesrechenzentrum GmbH hat die Abfragen, deren Inhalt, die Abfrageergebnisse, die abfragende Person oder Stelle und den Zeitpunkt der Abfrage zu protokollieren.“
  * § 429 Abs 2 Satz 2: „Die Protokolle sind zehn Jahre aufzubewahren.“
  * § 429 Abs 3: „Ein Rechtsanwalt oder Notar darf pro Kalendertag nicht mehr als 25 Abfragen tätigen.“
* **§ 430 EO:**
  * § 430 Abs 1 Satz 1: „Die Rechtsanwalts- und Notariatskammern, die sonstigen Körperschaften öffentlichen Rechts sowie die Dachorganisation der Schuldenberatungsstellen haben durch geeignete Maßnahmen, insbesondere durch regelmäßige Stichproben, sicherzustellen, dass die Abfrage nur unter den gesetzlich bestimmten Voraussetzungen durchgeführt wird.“
  * § 430 Abs 1 Satz 2: „Massenaufträge an Rechtsanwälte und Notare müssen standardmäßig kontrolliert werden.“
  * § 430 Abs 1 Satz 3: „Die im ersten Satz genannten Stellen haben dem Bundesministerium für Justiz über die getroffenen Maßnahmen auf Anfrage umgehend – die Rechtsanwalts- und Notariatskammern und die Dachorganisation der Schuldenberatungsstellen darüber hinaus jährlich – zu berichten.“
  * § 430 Abs 2 Satz 1: „Die jeweilige Rechtsanwalts- oder Notariatskammer hat Rechtsanwälten bzw. Notaren, die gegen § 427 oder § 429 verstoßen, ungeachtet weiterer disziplinarrechtlicher Folgen die Befugnis zur Abfrage befristet oder unbefristet zu untersagen.“
  * § 430 Abs 2 Satz 2: „Jede Untersagung ist unverzüglich sämtlichen Verrechnungsstellen und dem Bundesministerium für Justiz zur Kenntnis zu bringen.“
  * § 430 Abs 3 Satz 1: „Die Bundesrechenzentrum GmbH hat“
  * § 430 Abs 3 Z 1: „dem Bundesministerium für Justiz,“
  * § 430 Abs 3 Z 2: „den Gerichten und Bezirksverwaltungsbehörden,“
  * § 430 Abs 3 Z 3: „den Rechtsanwalts- und Notariatskammern und den Körperschaften des öffentlichen Rechts nach § 427 Abs. 2 sowie“
  * § 430 Abs 3 Z 4: „der Dachorganisation der Schuldenberatungsstellen“
  * § 430 Abs 3 Schlussteil: „auf deren Ersuchen zur Wahrnehmung der ihnen gesetzlich zukommenden Aufgaben im Rahmen ihres jeweiligen gesetzlichen Wirkungs- und Aufgabenbereichs Einsicht in die nach § 429 Abs. 2 zu führenden Protokolle zu gewähren.“
  * § 430 Abs 4: „Jeder Person ist beim Bezirksgericht ihres Wohnsitzes oder gewöhnlichen Aufenthalts Auskunft über die sie betreffenden Protokolle (§ 429 Abs. 2) zu erteilen.“
  * § 430 Abs 5: „Das Bundesministerium für Justiz kann zur Verhinderung von Missbrauch bei Verstößen gegen §§ 427 bis 429 alle erforderlichen Maßnahmen treffen.“
  * § 430 Abs 6: „Das Bundesministerium für Justiz veröffentlicht einen jährlichen Kontrollbericht.“
* **§ 431 EO:**
  * § 431 Abs 1: „Wer gegen §§ 427 und 429 Abs. 1 und Abs. 3 verstößt, begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 25 000 Euro, im Wiederholungsfall bis zu 50 000 Euro, zu bestrafen.“
  * § 431 Abs 2: „Die Bezirksverwaltungsbehörden haben von jeder rechtskräftigen Verurteilung das Bundesministerium für Justiz und, wenn der Täter Rechtsanwalt oder Notar ist, die Rechtsanwalts- bzw. Notariatskammer zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Am Ende von § 430 Abs 5 steht im RIS ein überzähliges Anführungszeichen; es ist hier weggelassen (Kandidat für die Fehlerliste).

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 427 (1 Treffer, gelesen), §§ 428, 429, 430, 431 (je 0 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. Zur alten Zählung (§ 73a, heute § 427): 5 Treffer, alle gelesen. VwGH und VfGH: nicht abgefragt.
* § 427, OLG Wien **RW0001071** (`ECLI:AT:OLG0009:2024:RW0001071`, 6R11/24t; 2024-03-01): »Zur Glaubhaftmachung der Zahlungsunfähigkeit durch Vorlage eines Auszugs aus der elektronischen Datenabfrage gemäß § 427 EO« Einordnung: Gericht zweiter Instanz, nur die Überschrift des Rechtssatzes (Entscheidungstext nicht gelesen); betrifft § 70 IO, nicht modelliert.
* Frühere Fassung (§ 73a aF), OGH **RS0121261** (`ECLI:AT:OGH0002:2006:RS0121261`, 1Ob153/06s; 2006-09-12): »Auch dem in § 73a Abs 1 EO angeführten Personenkreis ist die Einsicht in die in Betracht kommenden Geschäftsbehelfe des Exekutionsverfahrens nur insoweit gestattet, als sie im Einzelfall zum Erreichen der dort angeführten Ziele (Einleitung eines Rechtsstreits oder einer Exekution .....) notwendig ist.« Einordnung: Rechtssatz zu früherer Fassung (Einsicht in Geschäftsbehelfe); § 427 heutiger Fassung nennt Bescheinigung und Zwecke selbst; keine lebende Sicht.
* Frühere Fassung (§ 73a aF), LG Leoben **RLE0000032** (`ECLI:AT:LG00609:2011:RLE0000032`, 32R47/11y; 2011-06-24): »Nach Aufhebung des § 73a EO durch die ZVN-Novelle 2009 sind Anträge Dritter auf Herstellung von Auszügen aus dem Namensverzeichnis grundsätzlich unzulässig.« Einordnung: Gericht zweiter Instanz; anderer Gegenstand (Namensverzeichnis), nicht einschlägig.
* Frühere Fassung (§ 73a aF), OGH **RS0122184** (`ECLI:AT:OGH0002:2007:RS0122184`, 3Ob31/07s; 3Ob37/07y; 2007-04-25): »Das Löschungsverfahren betreffend unrichtig gewordener Eintragungen in Geschäftsbehelfen des Exekutionsverfahrens iSd § 73a EO und §§ 1 und 7 der EinsichtsVO ist ein Verfahren sui generis iSd § 84 GOG.« Einordnung: Löschung in den Geschäftsbehelfen, frühere Fassung; nicht modelliert.
* Die beiden übrigen Treffer zur alten Zählung sind Rechtssätze des LG Wels (RWE0000007 und RWE0000008, 1998) zur Auskunft über Gläubiger vor der Fassung; gelesen, nicht einschlägig.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚innerhalb eines Jahres‘ (§ 427 Abs 1 Z 3):** Ob der Tag genau ein Jahr vor der Abfrage mitzählt, bleibt wie bei § 339 Abs 3 offen (`verzeichnisErsichtlich427`).
* **Vernichtung (§ 429 Abs 1):** ‚nach Wegfall des Zwecks‘ nennt keine Zahl von Tagen; das Modell gibt die Pflicht ab dem Wegfall, spätestens am Jahrestag der Abfrage (ohne Verschiebung; keine Frist im Verfahren, Annahme).
* **‚statt der Postleitzahl‘ (§ 428 Abs 3 Satz 2):** Das Modell lässt jede der genannten Angaben statt der Postleitzahl genügen; ‚das Geburtsdatum und die Firmenbuch- … nummer‘ wird nicht als gemeinsame Voraussetzung gelesen (Annahme).
* **Subsidiarität (§ 431 Abs 1):** Sie gilt gegenüber gerichtlich strafbaren Handlungen; andere Verwaltungsstrafnormen nennt der Text nicht. Verstöße gegen § 428 und § 429 Abs 2 nennt er nicht (‚nicht geregelt‘).

## Befunde

Das Modul `Datenabfrage427` bildet §§ 427 bis 431 EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Untersagung und Strafe erfassen verschiedene Verstöße (`untersagung430_und_431`):** Die Untersagung greift bei Verstößen gegen §§ 427 oder 429 (alle Absätze), die Verwaltungsstrafe nach § 431 nicht bei § 429 Abs 2; § 428 erfassen beide nicht, § 430 Abs 5 dagegen §§ 427 bis 429.
* **Berechtigte sind abschließend (`berechtigt427_beispiele`):** ‚nur dem abfrageberechtigten Personenkreis‘ (§ 428 Abs 1 Satz 2): ein Rechtsanwalt als eigener Gläubiger oder eine ausländische Körperschaft ist ‚ausgeschlossen‘. Ebenso der Schuldner persönlich: § 427 Abs 3 ist gebaut wie Abs 1 und 2, Satz 1 gibt ihm die Einsicht, Satz 2 nennt als Abfrageberechtigte nur Vertreter.
* **Anhängigkeit und Dauer (`erfasst427_grenzen`):** Ein Verfahren ist erst nach Ablauf eines Monats erfasst, zwei Jahre nach dem letzten Schritt nicht mehr.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Die Zeiträume (ein Monat, ein Jahr, zwei Jahre, zehn Jahre) sind Zeiträume, keine Fristen für Handlungen: keine Verschiebung an freien Tagen. Die Zählweise ist der Tag gleicher Zahl, fehlt er, der letzte Tag des Monats.
* Der letzte in die Daten aufgenommene Exekutionsschritt liegt nicht vor der Bewilligung. Für ein Verfahren ganz ohne aufgenommenen Schritt sagt das Modell nichts.
* Zwecke, Bescheinigungen, ‚geeignete Maßnahmen‘, Erforderlichkeit und gerichtliche Strafbarkeit sind Eingaben.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026, nach dem Review): 132 Mutanten, 116 gültig, 114 getötet, 2 überlebt, 16 ungültig. Die Überlebenden vertauschen Argumente einer kommutativen Verknüpfung (`einsicht427`, `protokollEinsicht430`) und sind gleichwertig. Von Hand mutiert (keine gültigen Werkzeugmutanten): `befugt427`, `schuldnereinsicht427`, `berechtigt427`, `gewaehrung428`, `ortDienstleistung428`, `protokoll429`, `sicherstellung430`, `berichtJaehrlich430`, `verstaendigung430`, `massnahmen430`, `kontrollbericht430`, `uebertretung431`; alle getötet.

## Nicht modelliert

Nicht abgebildet sind die Verrechnungsstellen und ihre Technik, die Höhe der Entgelte, die Verordnungen, die IO-Fragen zur Zahlungsunfähigkeit (RW0001071), die Ausführung der Kontrollen und die Disziplinarfolgen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 427, 428, 429, 430, 431 EO, OLG Wien RW0001071 | `berechtigt427_beispiele`, `erfasst427_grenzen`, `vernichtung429_grenzen`, `untersagung430_und_431`

namespace AustrianLawLean.EO.Datenabfrage427

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Aufkuendigung560 (monateVorTermin560)

/-! ## Voraussetzungen (§ 427) -/

/-- Wozu der Gläubiger einsehen will. -/
inductive Zweck427 where
  | rechtsstreit
  | exekution
  | insolvenz
  | anderer
  deriving DecidableEq, Repr

/-- Wertung als Ausgang, wenn ein Fehlen die Befugnis ausschließt. -/
def befugt427 : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 427 Abs 1 Satz 1:** Kann der Gläubiger in die Daten einsehen (Befugnis)? Zur Beurteilung, ob er einen Rechtsstreit, ein Exekutions- oder Insolvenzverfahren einleiten oder weiterführen soll, wenn er eine Forderung und berechtigte Zweifel an der Bonität bescheinigt (Wertungen): `besteht`; fehlt eine Voraussetzung `ausgeschlossen`: die Stellen nach § 430 Abs 1 Satz 1 haben sicherzustellen, dass die Abfrage nur unter den gesetzlichen Voraussetzungen durchgeführt wird.
    * @key p427/abs1/satz1 -/
def einsicht427 (z : Zweck427) (forderungBescheinigt zweifelBescheinigt : Wertung) : Ausgang :=
  befugt427 (Wertung.und (Wertung.ofBool (decide (z ≠ .anderer))) (Wertung.und forderungBescheinigt zweifelBescheinigt))

/-- **§ 427 Abs 3 Satz 1:** Kann der Schuldner die seine Person betreffenden Daten einsehen? Zur Vorbereitung eines Insolvenz-, Restrukturierungs- oder Reorganisationsverfahrens oder seiner sonstigen Entschuldung (Wertung).
    * @key p427/abs3/satz1 -/
def schuldnereinsicht427 (entschuldung : Wertung) : Ausgang := befugt427 entschuldung

/-- Wer abfragt. -/
inductive Abfrager427 where
  | rechtsanwalt
  | notar
  /-- Eine Gebietskörperschaft, inländisch oder nicht. -/
  | gebietskoerperschaft (inlaendisch : Bool)
  /-- Ein Sozialversicherungsträger, inländisch oder nicht. -/
  | sozialversicherung (inlaendisch : Bool)
  /-- Eine Schuldenberatungsstelle, anerkannt oder nicht. -/
  | schuldenberatung (anerkannt : Bool)
  /-- Der Schuldner persönlich. -/
  | schuldnerSelbst
  | andere
  deriving DecidableEq, Repr

/-- In welcher Rolle abgefragt wird. -/
inductive Rolle427 where
  | vertreterGlaeubiger
  | eigenerGlaeubiger
  | vertreterSchuldner
  deriving DecidableEq, Repr

/-- **§ 427 Abs 2 und 3 Satz 2:** Ist die Stelle abfrageberechtigt? Rechtsanwälte und Notare als Vertreter von Gläubigern, inländische Gebietskörperschaften und Sozialversicherungsträger als Gläubiger; Rechtsanwälte, Notare und anerkannte Schuldenberatungsstellen als Vertreter des Schuldners: `besteht`; alle anderen `ausgeschlossen` (‚nur dem abfrageberechtigten Personenkreis‘, § 428 Abs 1 Satz 2). Auch der Schuldner persönlich ist kein Abfrageberechtigter: Satz 2 nennt nur seine Vertreter.
    * @key p427/abs2/satz1
    * @key p427/abs2/z1
    * @key p427/abs2/z2
    * @key p427/abs3/satz2 -/
def berechtigt427 : Abfrager427 → Rolle427 → Ausgang
  | .rechtsanwalt, .vertreterGlaeubiger | .rechtsanwalt, .vertreterSchuldner => .besteht
  | .notar, .vertreterGlaeubiger | .notar, .vertreterSchuldner => .besteht
  | .gebietskoerperschaft true, .eigenerGlaeubiger => .besteht
  | .sozialversicherung true, .eigenerGlaeubiger => .besteht
  | .schuldenberatung true, .vertreterSchuldner => .besteht
  | _, _ => .ausgeschlossen

/-- Der Stand eines Exekutionsverfahrens. -/
inductive Stand427 where
  | anhaengig
  | eingestellt
  /-- Unter vollständiger Befriedigung des Gläubigers beendet. -/
  | befriedigt
  /-- Sonst nicht mehr anhängig. -/
  | sonstBeendet
  deriving DecidableEq, Repr

/-- **§ 427 Abs 1 Z 1:** Ist das Verfahren erfasst? Wegen einer Geldforderung, ‚länger als ein Monat seit der Bewilligung anhängig‘ (am Tag nach dem Monatstag erstmals), weder eingestellt noch befriedigt und nicht zwei Jahre seit dem letzten aufgenommenen Exekutionsschritt abgelaufen (am Jahrestag noch nicht). Daten in unmöglicher Reihenfolge (Abfrage oder Schritt vor der Bewilligung, Schritt nach der Abfrage): `none`.
    * @key p427/abs1/satz1
    * @key p427/abs1/z1 -/
def erfasst427 (geldforderung : Bool) (stand : Stand427) (bewilligt letzterSchritt abfrage : KalenderTag) : Option Bool :=
  if abfrage.val.toTag < bewilligt.val.toTag ∨ letzterSchritt.val.toTag < bewilligt.val.toTag ∨
      abfrage.val.toTag < letzterSchritt.val.toTag then none
  else some (geldforderung && decide (stand = .anhaengig) && decide ((Datum.plusMonate bewilligt.val 1).toTag < abfrage.val.toTag) &&
    decide (abfrage.val.toTag ≤ (Datum.plusJahre letzterSchritt.val 2).toTag))

/-- Eine Angabe über ein Verfahren (§ 427 Abs 1 Z 1 und 2). -/
inductive Angabe427 where
  | gericht
  | aktenzeichen
  | hoehe
  /-- Der Hinweis auf eine Aufschiebung. -/
  | aufschiebung
  | exekutionsmittel
  | pfaendungen
  | ergebnisloseVersuche
  deriving DecidableEq, Repr

/-- **§ 427 Abs 1 Z 1 und 2:** Ist die Angabe einzusehen? Ist das Verfahren nicht erfasst (`erfasst427`), `ausgeschlossen`. Sonst Gericht, Aktenzeichen, Höhe, Aufschiebung und Exekutionsmittel `besteht`; Pfändungen und ergebnislose Versuche bei Exekution auf bewegliche körperliche Sachen `besteht`, sonst ‚nicht geregelt‘.
    * @key p427/abs1/z1
    * @key p427/abs1/z2 -/
def angabe427 (a : Angabe427) (erfasst fahrnisexekution : Bool) : Ausgang :=
  if !erfasst then .ausgeschlossen
  else match a with
    | .pfaendungen | .ergebnisloseVersuche => if fahrnisexekution then .besteht else .nichtGeregelt
    | _ => .besteht

/-- **§ 427 Abs 1 Z 3:** Ist die Tatsache ersichtlich, dass innerhalb eines Jahres vor der Abfrage ein Vermögensverzeichnis abgegeben wurde? Abgabetag (`none`: keine Abgabe) und Abfragetag; der Beginn des Jahres wird zurückgerechnet (`ZPO.Aufkuendigung560.monateVorTermin560` mit zwölf Monaten): vor dem Beginn oder nach der Abfrage `nein`, am Tag des Beginns `offen`, danach `ja`.
    * @key p427/abs1/z3 -/
def verzeichnisErsichtlich427 (abgabe : Option KalenderTag) (abfrage : KalenderTag) : Wertung :=
  match abgabe with
  | none => .nein
  | some v =>
    let beginn := Ende.aus (monateVorTermin560 .zahlgleich abfrage.val 12).toTag (monateVorTermin560 .monatsende abfrage.val 12).toTag
    if abfrage.val.toTag < v.val.toTag then .nein
    else if v.val.toTag < beginn.frueh then .nein
    else if v.val.toTag ≤ beginn.spaet then .offen
    else .ja

/-! ## Durchführung (§ 428) -/

/-- **§ 428 Abs 1 Satz 1:** Die Abfrage ‚erfolgt über‘ die beauftragten Verrechnungsstellen: ein anderer Weg ist `ausgeschlossen`, dieser sagt für sich noch nichts.
    * @key p428/abs1/satz1 -/
def weg428 (ueberVerrechnungsstelle : Bool) : Ausgang := if ueberVerrechnungsstelle then .nichtGeregelt else .ausgeschlossen

/-- **§ 428 Abs 1 Satz 2:** Darf Einsicht gewährt werden? Die Stellen haben sicherzustellen, dass ‚nur‘ dem abfrageberechtigten Personenkreis Einsicht gewährt wird: ist die Stelle nicht berechtigt (`berechtigt427`), `ausgeschlossen`; offen `offen`; sonst ‚nicht geregelt‘.
    * @key p428/abs1/satz2 -/
def gewaehrung428 (berechtigt : Ausgang) : Ausgang :=
  match berechtigt with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => .offen
  | _ => .nichtGeregelt

/-- **§ 428 Abs 2 Satz 1:** Rechtsanwälte und Notare sind unter Angabe ihres Anschriftcodes abfrageberechtigt: mit Angabe `besteht`, sonst ‚nicht geregelt‘.
    * @key p428/abs2/satz1 -/
def anschriftcode428 (angegeben : Bool) : Ausgang := folgeWenn (Wertung.ofBool angegeben)

/-- **§ 428 Abs 2 Satz 2:** Erteilt das Ministerium dem dienstleistenden europäischen Rechtsanwalt die Abfrageberechtigung? Nach Nachweis der Berechtigung nach § 1 EIRAG `besteht`, sonst ‚nicht geregelt‘.
    * @key p428/abs2/satz2 -/
def erteilung428 (nachweis : Bool) : Ausgang := folgeWenn (Wertung.ofBool nachweis)

/-- **§ 428 Abs 2 Satz 2 (Befristung):** Gilt die Berechtigung am Tag noch? ‚auf ein Jahr befristet‘: bis zum Jahrestag der Erteilung einschließlich (Annahme). Ein Tag vor der Erteilung: `none`.
    * @key p428/abs2/satz2 -/
def befristet428 (erteilt tag : KalenderTag) : Option Bool :=
  if tag.val.toTag < erteilt.val.toTag then none
  else some (decide (tag.val.toTag ≤ (Datum.plusJahre erteilt.val 1).toTag))

/-- **§ 428 Abs 2 Satz 2 (Ort):** Als Ort der inländischen Dienstleistungserbringung gilt der Sitz der zuerst in Anspruch genommenen Verrechnungsstelle (Sitze in der Reihenfolge der Inanspruchnahme; keine: `none`).
    * @key p428/abs2/satz2 -/
def ortDienstleistung428 (sitze : List Nat) : Option Nat := sitze.head?

/-- Eine Angabe statt oder neben der Postleitzahl (§ 428 Abs 3 Satz 2). -/
inductive Kennung428 where
  | geburtsdatum
  | firmenbuchOderVereinsregister
  | gisaZahl
  | ergaenzungsregister
  deriving DecidableEq, Repr

/-- **§ 428 Abs 3 Satz 1 und 2:** Genügen die eingegebenen Suchbegriffe? Der Name (Vor- und Familienname oder Firma) und die Postleitzahl; statt der Postleitzahl oder zusätzlich eine der weiteren Angaben.
    * @key p428/abs3/satz1
    * @key p428/abs3/satz2 -/
def suchbegriffe428 (name postleitzahl : Bool) (weitere : List Kennung428) : Bool :=
  name && (postleitzahl || !weitere.isEmpty)

/-- Eine Angabe zu Dokumentationszwecken. -/
inductive Angabe428 where
  | glaeubigerName
  | glaeubigerAdresse
  | titelOderTatsachen
  | hoehe
  | zweifel
  | einleitung
  | grundDerEinsicht
  deriving DecidableEq, Repr

/-- **§ 428 Abs 3 Satz 3 bis 5:** Ist die Angabe zu machen (Pflicht)? Name und Adresse des Gläubigers, Titel oder Tatsachen, Höhe, Zweifel und die Ergänzung zur Einleitung eines Verfahrens: bei der Abfrage für den Gläubiger; beim Schuldnervertreter der Grund der Einsicht. Sonst sagt der Text nichts.
    * @key p428/abs3/satz3
    * @key p428/abs3/satz4
    * @key p428/abs3/satz5 -/
def angabe428 (a : Angabe428) (schuldnervertreter : Bool) : Ausgang :=
  if schuldnervertreter then (if a = .grundDerEinsicht then .besteht else .nichtGeregelt)
  else (if a = .grundDerEinsicht then .nichtGeregelt else .besteht)

/-- Eine Angabe im Abfrageergebnis. -/
inductive Ergebnisfeld428 where
  | adresse
  | geburtsdatum
  | registernummer
  | gisaZahl
  | ergaenzungsnummer
  | doppelgaengerhinweis
  deriving DecidableEq, Repr

/-- **§ 428 Abs 4:** Ist die Angabe mit dem Ergebnis anzugeben? Die Adresse immer; die übrigen, ‚soweit vorhanden‘ (bzw. der Hinweis im Doppelgängerfall): vorhanden `besteht`, sonst ‚nicht geregelt‘.
    * @key p428/abs4 -/
def ergebnis428 (f : Ergebnisfeld428) (vorhanden : Bool) : Ausgang :=
  match f with
  | .adresse => .besteht
  | _ => if vorhanden then .besteht else .nichtGeregelt

/-! ## Verhinderung von Missbrauch (§ 429) -/

/-- **§ 429 Abs 1:** Darf das Ergebnis verwendet werden? ‚nur für die Zwecke des § 427‘: für andere Zwecke `ausgeschlossen`; für diese sagt der Ausschluss nichts.
    * @key p429/abs1 -/
def verwendung429 (fuerZwecke427 : Bool) : Ausgang := if fuerZwecke427 then .nichtGeregelt else .ausgeschlossen

/-- **§ 429 Abs 1 (Aufbewahrung):** Ist gesondert und geschützt aufbewahrt?
    * @key p429/abs1 -/
def aufbewahrt429 (gesondert geschuetzt : Bool) : Bool := gesondert && geschuetzt

/-- **§ 429 Abs 1 (Vernichtung):** Ist zu vernichten? Nach Wegfall des Zwecks, spätestens ein Jahr nach der Abfrage (am Jahrestag; ohne Verschiebung). Ein Tag vor der Abfrage: `none`.
    * @key p429/abs1 -/
def vernichtung429 (abfrage tag : KalenderTag) (zweckWeggefallen : Bool) : Option Bool :=
  if tag.val.toTag < abfrage.val.toTag then none
  else some (zweckWeggefallen || decide ((Datum.plusJahre abfrage.val 1).toTag ≤ tag.val.toTag))

/-- Was die Bundesrechenzentrum GmbH protokolliert. -/
inductive Protokollinhalt429 where
  | abfragen
  | inhalt
  | ergebnis
  | personOderStelle
  | zeitpunkt
  | anderes
  deriving DecidableEq, Repr

/-- **§ 429 Abs 2 Satz 1:** Ist der Inhalt zu protokollieren?
    * @key p429/abs2/satz1 -/
def protokoll429 : Protokollinhalt429 → Ausgang
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- **§ 429 Abs 2 Satz 2:** Ist das Protokoll am Tag noch aufzubewahren? Zehn Jahre, bis zum Jahrestag `besteht`, danach ‚nicht geregelt‘. Ein Tag vor dem Protokoll: `none`.
    * @key p429/abs2/satz2 -/
def protokollAufbewahren429 (protokoll tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < protokoll.val.toTag then none
  else some (if tag.val.toTag ≤ (Datum.plusJahre protokoll.val 10).toTag then .besteht else .nichtGeregelt)

/-- **§ 429 Abs 3:** Darf ein Rechtsanwalt oder Notar die wievielte Abfrage an diesem Kalendertag (diese mitgezählt) tätigen? Mehr als 25 `ausgeschlossen`; sonst ‚nicht geregelt‘; für andere Stellen sagt Abs 3 nichts. Keine Abfrage: `none`.
    * @key p429/abs3 -/
def obergrenze429 (a : Abfrager427) (anzahl : Nat) : Option Ausgang :=
  if anzahl = 0 then none
  else match a with
    | .rechtsanwalt | .notar => some (if 25 < anzahl then .ausgeschlossen else .nichtGeregelt)
    | _ => some .nichtGeregelt

/-! ## Kontrolle (§ 430) -/

/-- Eine Stelle mit Kontrollpflicht (§ 430 Abs 1 Satz 1). -/
inductive Stelle430 where
  | rechtsanwaltskammer
  | notariatskammer
  /-- Eine sonstige Körperschaft öffentlichen Rechts. -/
  | koerperschaft
  | dachorganisationSchuldenberatung
  | andere
  deriving DecidableEq, Repr

/-- **§ 430 Abs 1 Satz 1:** Hat die Stelle durch geeignete Maßnahmen (etwa Stichproben) sicherzustellen, dass nur unter den gesetzlichen Voraussetzungen abgefragt wird?
    * @key p430/abs1/satz1 -/
def sicherstellung430 : Stelle430 → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- **§ 430 Abs 1 Satz 2:** Sind Massenaufträge an Rechtsanwälte und Notare standardmäßig zu kontrollieren? Bei einem Massenauftrag (Tatsache) an Rechtsanwalt oder Notar `besteht`; sonst ‚nicht geregelt‘.
    * @key p430/abs1/satz2 -/
def massenkontrolle430 (massenauftrag : Bool) (a : Abfrager427) : Ausgang :=
  if massenauftrag && (decide (a = .rechtsanwalt) || decide (a = .notar)) then .besteht else .nichtGeregelt

/-- **§ 430 Abs 1 Satz 3 (auf Anfrage):** Hat die Stelle dem Ministerium auf Anfrage umgehend zu berichten? Die in Satz 1 genannten.
    * @key p430/abs1/satz3 -/
def berichtAufAnfrage430 (s : Stelle430) (angefragt : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (angefragt && decide (s ≠ .andere)))

/-- **§ 430 Abs 1 Satz 3 (jährlich):** Hat die Stelle darüber hinaus jährlich zu berichten? Die Rechtsanwalts- und Notariatskammern und die Dachorganisation der Schuldenberatungsstellen.
    * @key p430/abs1/satz3 -/
def berichtJaehrlich430 : Stelle430 → Ausgang
  | .rechtsanwaltskammer | .notariatskammer | .dachorganisationSchuldenberatung => .besteht
  | _ => .nichtGeregelt

/-- Gegen welche Norm verstoßen wurde. -/
inductive Verstoss431 where
  | p427
  | p428
  | p429abs1
  | p429abs2
  | p429abs3
  | andere
  deriving DecidableEq, Repr

/-- **§ 430 Abs 2 Satz 1:** Hat die Kammer dem Rechtsanwalt oder Notar die Abfragebefugnis (befristet oder unbefristet) zu untersagen? Bei einem Verstoß gegen § 427 oder § 429: `besteht`; sonst ‚nicht geregelt‘.
    * @key p430/abs2/satz1 -/
def untersagung430 (a : Abfrager427) (v : Verstoss431) : Ausgang :=
  if (decide (a = .rechtsanwalt) || decide (a = .notar)) &&
    (decide (v = .p427) || decide (v = .p429abs1) || decide (v = .p429abs2) || decide (v = .p429abs3)) then .besteht
  else .nichtGeregelt

/-- Wem eine Untersagung bekanntzugeben ist. -/
inductive Empfaenger430 where
  | verrechnungsstelle
  | ministerium
  | andere
  deriving DecidableEq, Repr

/-- **§ 430 Abs 2 Satz 2:** Ist die Untersagung dem Empfänger unverzüglich zur Kenntnis zu bringen? Jede Untersagung sämtlichen Verrechnungsstellen und dem Ministerium.
    * @key p430/abs2/satz2 -/
def verstaendigung430 (untersagt : Ausgang) (e : Empfaenger430) : Ausgang :=
  match e, untersagt with
  | .andere, _ => .nichtGeregelt
  | _, .besteht => .besteht
  | _, .offen => .offen
  | _, _ => .nichtGeregelt

/-- Eine Stelle, die in die Protokolle einsehen kann (§ 430 Abs 3), auch für den Kontrollbericht (Abs 6). -/
inductive Ersuchender430 where
  | ministerium
  | gericht
  | bezirksverwaltungsbehoerde
  | rechtsanwaltskammer
  | notariatskammer
  /-- Eine Körperschaft öffentlichen Rechts nach § 427 Abs 2. -/
  | koerperschaft427
  | dachorganisationSchuldenberatung
  | andere
  deriving DecidableEq, Repr

/-- **§ 430 Abs 3:** Hat die Bundesrechenzentrum GmbH Einsicht in die Protokolle zu gewähren? Den genannten Stellen auf ihr Ersuchen (Tatsache) zur Wahrnehmung ihrer Aufgaben in ihrem Wirkungsbereich (Wertung); anderen sagt Abs 3 nichts.
    * @key p430/abs3/satz1
    * @key p430/abs3/z1
    * @key p430/abs3/z2
    * @key p430/abs3/z3
    * @key p430/abs3/z4
    * @key p430/abs3/s1 -/
def protokollEinsicht430 (e : Ersuchender430) (ersucht : Bool) (imWirkungsbereich : Wertung) : Ausgang :=
  if e = .andere then .nichtGeregelt else folgeWenn (Wertung.und (Wertung.ofBool ersucht) imWirkungsbereich)

/-- **§ 430 Abs 4:** Ist der Person beim Gericht Auskunft über die sie betreffenden Protokolle zu erteilen? Beim Bezirksgericht ihres Wohnsitzes oder gewöhnlichen Aufenthalts (Gerichtsnummern): `besteht`; bei einem anderen ‚nicht geregelt‘.
    * @key p430/abs4 -/
def auskunft430 (wohnsitzgerichte aufenthaltsgerichte : List Nat) (gericht : Nat) : Ausgang :=
  if wohnsitzgerichte.contains gericht || aufenthaltsgerichte.contains gericht then .besteht else .nichtGeregelt

/-- **§ 430 Abs 5:** Kann das Ministerium Maßnahmen treffen? Bei Verstößen gegen §§ 427 bis 429, soweit erforderlich (Wertung).
    * @key p430/abs5 -/
def massnahmen430 (v : Verstoss431) (erforderlich : Wertung) : Ausgang :=
  match v with
  | .andere => .nichtGeregelt
  | _ => folgeWenn erforderlich

/-- **§ 430 Abs 6:** Hat die Stelle jährlich einen Kontrollbericht zu veröffentlichen? Das Ministerium (‚veröffentlicht einen jährlichen Kontrollbericht‘ als Pflicht gelesen, wie der jährliche Bericht nach Abs 1 Satz 3); zu anderen sagt Abs 6 nichts.
    * @key p430/abs6 -/
def kontrollbericht430 : Ersuchender430 → Ausgang
  | .ministerium => .besteht
  | _ => .nichtGeregelt

/-! ## Strafbestimmung (§ 431) -/

/-- **§ 431 Abs 1 (Übertretung):** Ist der Verstoß eine Verwaltungsübertretung? Gegen §§ 427 und 429 Abs 1 und Abs 3, sofern die Tat nicht den Tatbestand einer gerichtlich strafbaren Handlung bildet (Wertung): dann `ausgeschlossen`. Für § 428, § 429 Abs 2 und andere Verstöße ‚nicht geregelt‘.
    * @key p431/abs1 -/
def uebertretung431 (v : Verstoss431) (gerichtlichStrafbar : Wertung) : Ausgang :=
  match v with
  | .p427 | .p429abs1 | .p429abs3 => befugt427 (Wertung.nicht gerichtlichStrafbar)
  | _ => .nichtGeregelt

/-- **§ 431 Abs 1 (Höchstbetrag):** 25 000 Euro, im Wiederholungsfall 50 000 Euro (Cent).
    * @key p431/abs1 -/
def hoechstbetrag431 (wiederholung : Bool) : Nat := if wiederholung then 5000000 else 2500000

/-- **§ 431 Abs 1 (Strafe):** Darf eine Geldstrafe in dieser Höhe (Cent) verhängt werden? Bis zum Höchstbetrag wie die Übertretung (`uebertretung431`), darüber `ausgeschlossen`, wenn die Übertretung besteht oder offen ist. Keine Strafe von null: `none`.
    * @key p431/abs1 -/
def strafe431 (betrag : Nat) (uebertretung : Ausgang) (wiederholung : Bool) : Option Ausgang :=
  if betrag = 0 then none
  else if betrag ≤ hoechstbetrag431 wiederholung then some uebertretung
  else match uebertretung with
    | .besteht | .offen => some .ausgeschlossen
    | x => some x

/-- Die Kammer. -/
inductive Empfaenger431 where
  | ministerium
  | rechtsanwaltskammer
  | notariatskammer
  deriving DecidableEq, Repr

/-- Wer bestraft wurde. -/
inductive Taeter431 where
  | rechtsanwalt
  | notar
  | andere
  deriving DecidableEq, Repr

/-- **§ 431 Abs 2:** Hat die Bezirksverwaltungsbehörde den Empfänger zu verständigen? Von jeder rechtskräftigen Verurteilung das Ministerium; die Kammer, wenn der Täter Rechtsanwalt bzw. Notar ist.
    * @key p431/abs2 -/
def verstaendigung431 (rechtskraeftig : Bool) (t : Taeter431) (e : Empfaenger431) : Ausgang :=
  if !rechtskraeftig then .nichtGeregelt
  else match e, t with
    | .ministerium, _ => .besteht
    | .rechtsanwaltskammer, .rechtsanwalt => .besteht
    | .notariatskammer, .notar => .besteht
    | _, _ => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 427 Abs 1 und 3:** Einsicht nur mit Bescheinigung von Forderung und Zweifeln zu einem der drei Zwecke. -/
theorem einsicht427_beispiele :
    einsicht427 .rechtsstreit .ja .ja = .besteht ∧ einsicht427 .exekution .ja .ja = .besteht ∧
    einsicht427 .insolvenz .ja .ja = .besteht ∧ einsicht427 .anderer .ja .ja = .ausgeschlossen ∧
    einsicht427 .exekution .nein .ja = .ausgeschlossen ∧ einsicht427 .exekution .ja .nein = .ausgeschlossen ∧
    einsicht427 .exekution .offen .ja = .offen ∧ einsicht427 .anderer .offen .offen = .ausgeschlossen ∧
    schuldnereinsicht427 .ja = .besteht ∧ schuldnereinsicht427 .nein = .ausgeschlossen ∧ schuldnereinsicht427 .offen = .offen := by
  decide

/-- **§ 427 Abs 2 und 3 Satz 2 (Personenkreise):** -/
theorem berechtigt427_beispiele :
    berechtigt427 .rechtsanwalt .vertreterGlaeubiger = .besteht ∧ berechtigt427 .notar .vertreterGlaeubiger = .besteht ∧
    berechtigt427 .rechtsanwalt .vertreterSchuldner = .besteht ∧ berechtigt427 .notar .vertreterSchuldner = .besteht ∧
    berechtigt427 .rechtsanwalt .eigenerGlaeubiger = .ausgeschlossen ∧
    berechtigt427 (.gebietskoerperschaft true) .eigenerGlaeubiger = .besteht ∧
    berechtigt427 (.gebietskoerperschaft false) .eigenerGlaeubiger = .ausgeschlossen ∧
    berechtigt427 (.gebietskoerperschaft true) .vertreterGlaeubiger = .ausgeschlossen ∧
    berechtigt427 (.sozialversicherung true) .eigenerGlaeubiger = .besteht ∧
    berechtigt427 (.sozialversicherung false) .eigenerGlaeubiger = .ausgeschlossen ∧
    berechtigt427 (.schuldenberatung true) .vertreterSchuldner = .besteht ∧
    berechtigt427 (.schuldenberatung false) .vertreterSchuldner = .ausgeschlossen ∧
    berechtigt427 (.schuldenberatung true) .vertreterGlaeubiger = .ausgeschlossen ∧
    berechtigt427 .schuldnerSelbst .vertreterSchuldner = .ausgeschlossen ∧ berechtigt427 .andere .vertreterGlaeubiger = .ausgeschlossen := by
  decide

/-- **§ 427 Abs 1 Z 1 (Grenzen):** Bewilligt am 31. Jänner 2026: am 28. Februar noch nicht länger als ein Monat, am 1. März erfasst; zwei Jahre nach dem letzten Schritt am Jahrestag noch, am Tag danach nicht; eingestellt, befriedigt, sonst beendet oder ohne Geldforderung nie; unmögliche Daten `none`. -/
theorem erfasst427_grenzen :
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 1 31) (kt 2026 2 28) = some false ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 1 31) (kt 2026 3 1) = some true ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 2 10) (kt 2028 2 10) = some true ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 2 10) (kt 2028 2 11) = some false ∧
    erfasst427 true .eingestellt (kt 2026 1 31) (kt 2026 2 10) (kt 2026 6 1) = some false ∧
    erfasst427 true .befriedigt (kt 2026 1 31) (kt 2026 2 10) (kt 2026 6 1) = some false ∧
    erfasst427 true .sonstBeendet (kt 2026 1 31) (kt 2026 2 10) (kt 2026 6 1) = some false ∧
    erfasst427 false .anhaengig (kt 2026 1 31) (kt 2026 2 10) (kt 2026 6 1) = some false ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 1 31) (kt 2026 1 31) = some false ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 1 31) (kt 2026 1 30) = none ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 1 30) (kt 2026 6 1) = none ∧
    erfasst427 true .anhaengig (kt 2026 1 31) (kt 2026 6 2) (kt 2026 6 1) = none := by decide +kernel

/-- **§ 427 Abs 1 Z 1 und 2:** -/
theorem angabe427_beispiele :
    angabe427 .gericht true false = .besteht ∧ angabe427 .aktenzeichen true false = .besteht ∧
    angabe427 .hoehe true false = .besteht ∧ angabe427 .aufschiebung true false = .besteht ∧
    angabe427 .exekutionsmittel true false = .besteht ∧ angabe427 .pfaendungen true true = .besteht ∧
    angabe427 .pfaendungen true false = .nichtGeregelt ∧ angabe427 .ergebnisloseVersuche true true = .besteht ∧
    angabe427 .ergebnisloseVersuche true false = .nichtGeregelt ∧ angabe427 .gericht false true = .ausgeschlossen ∧
    angabe427 .pfaendungen false true = .ausgeschlossen := by decide

/-- **§ 427 Abs 1 Z 3:** ein Jahr vor der Abfrage am 22. Dezember 2026. -/
theorem verzeichnisErsichtlich427_beispiele :
    verzeichnisErsichtlich427 none (kt 2026 12 22) = .nein ∧
    verzeichnisErsichtlich427 (some (kt 2025 12 21)) (kt 2026 12 22) = .nein ∧
    verzeichnisErsichtlich427 (some (kt 2025 12 22)) (kt 2026 12 22) = .offen ∧
    verzeichnisErsichtlich427 (some (kt 2025 12 23)) (kt 2026 12 22) = .ja ∧
    verzeichnisErsichtlich427 (some (kt 2026 12 22)) (kt 2026 12 22) = .ja ∧
    verzeichnisErsichtlich427 (some (kt 2026 12 23)) (kt 2026 12 22) = .nein ∧
    verzeichnisErsichtlich427 (some (kt 2024 3 1)) (kt 2025 2 28) = .ja ∧
    verzeichnisErsichtlich427 (some (kt 2024 2 29)) (kt 2025 2 28) = .offen ∧
    verzeichnisErsichtlich427 (some (kt 2024 2 28)) (kt 2025 2 28) = .offen := by decide +kernel

/-- **§ 428 Abs 1 und 2:** -/
theorem durchfuehrung428_beispiele :
    weg428 true = .nichtGeregelt ∧ weg428 false = .ausgeschlossen ∧
    gewaehrung428 .ausgeschlossen = .ausgeschlossen ∧ gewaehrung428 .offen = .offen ∧ gewaehrung428 .besteht = .nichtGeregelt ∧
    gewaehrung428 (berechtigt427 .andere .vertreterSchuldner) = .ausgeschlossen ∧
    anschriftcode428 true = .besteht ∧ anschriftcode428 false = .nichtGeregelt ∧
    erteilung428 true = .besteht ∧ erteilung428 false = .nichtGeregelt ∧
    befristet428 (kt 2026 12 22) (kt 2027 12 22) = some true ∧ befristet428 (kt 2026 12 22) (kt 2027 12 23) = some false ∧
    befristet428 (kt 2026 12 22) (kt 2026 12 22) = some true ∧ befristet428 (kt 2026 12 22) (kt 2026 12 21) = none ∧
    ortDienstleistung428 [7, 3] = some 7 ∧ ortDienstleistung428 [] = none := by decide +kernel

/-- **§ 428 Abs 3 und 4:** Suchbegriffe, Angaben, Ergebnis. -/
theorem suchbegriffe428_beispiele :
    suchbegriffe428 true true [] = true ∧ suchbegriffe428 true false [] = false ∧
    suchbegriffe428 true false [.geburtsdatum] = true ∧ suchbegriffe428 false true [.gisaZahl] = false ∧
    angabe428 .glaeubigerName false = .besteht ∧ angabe428 .einleitung false = .besteht ∧
    angabe428 .grundDerEinsicht false = .nichtGeregelt ∧ angabe428 .grundDerEinsicht true = .besteht ∧
    angabe428 .hoehe true = .nichtGeregelt ∧
    ergebnis428 .adresse false = .besteht ∧ ergebnis428 .geburtsdatum true = .besteht ∧
    ergebnis428 .geburtsdatum false = .nichtGeregelt ∧ ergebnis428 .doppelgaengerhinweis true = .besteht := by decide

/-- **§ 429 Abs 1 (Vernichtung, Grenzen):** ohne Wegfall erst am Jahrestag, mit Wegfall sofort. -/
theorem vernichtung429_grenzen :
    vernichtung429 (kt 2026 12 22) (kt 2027 12 21) false = some false ∧
    vernichtung429 (kt 2026 12 22) (kt 2027 12 22) false = some true ∧
    vernichtung429 (kt 2026 12 22) (kt 2026 12 23) true = some true ∧
    vernichtung429 (kt 2026 12 22) (kt 2026 12 22) false = some false ∧
    vernichtung429 (kt 2026 12 22) (kt 2026 12 21) true = none ∧
    verwendung429 true = .nichtGeregelt ∧ verwendung429 false = .ausgeschlossen ∧
    aufbewahrt429 true true = true ∧ aufbewahrt429 true false = false ∧ aufbewahrt429 false true = false := by decide +kernel

/-- **§ 429 Abs 2 und 3:** -/
theorem protokoll429_beispiele :
    protokoll429 .abfragen = .besteht ∧ protokoll429 .inhalt = .besteht ∧ protokoll429 .ergebnis = .besteht ∧
    protokoll429 .personOderStelle = .besteht ∧ protokoll429 .zeitpunkt = .besteht ∧ protokoll429 .anderes = .nichtGeregelt ∧
    protokollAufbewahren429 (kt 2026 12 22) (kt 2036 12 22) = some .besteht ∧
    protokollAufbewahren429 (kt 2026 12 22) (kt 2036 12 23) = some .nichtGeregelt ∧
    protokollAufbewahren429 (kt 2026 12 22) (kt 2026 12 22) = some .besteht ∧
    protokollAufbewahren429 (kt 2026 12 22) (kt 2026 12 21) = none ∧
    obergrenze429 .rechtsanwalt 25 = some .nichtGeregelt ∧ obergrenze429 .rechtsanwalt 26 = some .ausgeschlossen ∧
    obergrenze429 .notar 26 = some .ausgeschlossen ∧ obergrenze429 (.gebietskoerperschaft true) 26 = some .nichtGeregelt ∧
    obergrenze429 .notar 0 = none := by decide +kernel

/-- **§ 430 Abs 1:** -/
theorem kontrolle430_beispiele :
    sicherstellung430 .rechtsanwaltskammer = .besteht ∧ sicherstellung430 .koerperschaft = .besteht ∧
    sicherstellung430 .andere = .nichtGeregelt ∧
    massenkontrolle430 true .rechtsanwalt = .besteht ∧ massenkontrolle430 true .notar = .besteht ∧
    massenkontrolle430 false .rechtsanwalt = .nichtGeregelt ∧ massenkontrolle430 true .andere = .nichtGeregelt ∧
    berichtAufAnfrage430 .koerperschaft true = .besteht ∧ berichtAufAnfrage430 .koerperschaft false = .nichtGeregelt ∧
    berichtAufAnfrage430 .andere true = .nichtGeregelt ∧
    berichtJaehrlich430 .rechtsanwaltskammer = .besteht ∧ berichtJaehrlich430 .notariatskammer = .besteht ∧
    berichtJaehrlich430 .dachorganisationSchuldenberatung = .besteht ∧ berichtJaehrlich430 .koerperschaft = .nichtGeregelt := by
  decide

/-- **§ 430 Abs 2 bis 4:** -/
theorem einsicht430_beispiele :
    untersagung430 .rechtsanwalt .p427 = .besteht ∧ untersagung430 .notar .p429abs1 = .besteht ∧
    untersagung430 .andere .p427 = .nichtGeregelt ∧ untersagung430 .rechtsanwalt .andere = .nichtGeregelt ∧
    verstaendigung430 .besteht .verrechnungsstelle = .besteht ∧ verstaendigung430 .besteht .ministerium = .besteht ∧
    verstaendigung430 .besteht .andere = .nichtGeregelt ∧ verstaendigung430 .offen .ministerium = .offen ∧
    verstaendigung430 .nichtGeregelt .ministerium = .nichtGeregelt ∧
    protokollEinsicht430 .gericht true .ja = .besteht ∧ protokollEinsicht430 .koerperschaft427 true .ja = .besteht ∧
    protokollEinsicht430 .gericht false .ja = .nichtGeregelt ∧ protokollEinsicht430 .gericht true .nein = .nichtGeregelt ∧
    protokollEinsicht430 .gericht true .offen = .offen ∧ protokollEinsicht430 .andere true .ja = .nichtGeregelt ∧
    auskunft430 [1] [2] 1 = .besteht ∧ auskunft430 [1] [2] 2 = .besteht ∧ auskunft430 [1] [2] 3 = .nichtGeregelt := by
  decide

/-- **§ 430 Abs 6:** Den Kontrollbericht veröffentlicht nur das Ministerium; die Kammern berichten jährlich an dieses (Abs 1 Satz 3). -/
theorem kontrollbericht430_beispiele :
    kontrollbericht430 .ministerium = .besteht ∧ kontrollbericht430 .rechtsanwaltskammer = .nichtGeregelt ∧
    kontrollbericht430 .gericht = .nichtGeregelt ∧ kontrollbericht430 .andere = .nichtGeregelt := by decide

/-- **§ 430 Abs 2 und § 431 Abs 1 (Abweichung):** § 429 Abs 2 führt zur Untersagung, ist aber keine Verwaltungsübertretung; § 428 erfasst weder die Untersagung noch die Strafe, wohl aber § 430 Abs 5. -/
theorem untersagung430_und_431 :
    untersagung430 .notar .p429abs2 = .besteht ∧ uebertretung431 .p429abs2 .nein = .nichtGeregelt ∧
    untersagung430 .notar .p429abs3 = .besteht ∧ uebertretung431 .p429abs3 .nein = .besteht ∧
    untersagung430 .notar .p428 = .nichtGeregelt ∧ uebertretung431 .p428 .nein = .nichtGeregelt ∧
    massnahmen430 .p428 .ja = .besteht ∧ massnahmen430 .andere .ja = .nichtGeregelt ∧
    massnahmen430 .p427 .offen = .offen ∧ massnahmen430 .p427 .nein = .nichtGeregelt := by decide

/-- **§ 431:** Strafrahmen 25 000 und 50 000 Euro, Subsidiarität, Verständigung. -/
theorem strafe431_beispiele :
    uebertretung431 .p427 .nein = .besteht ∧ uebertretung431 .p427 .ja = .ausgeschlossen ∧
    uebertretung431 .p429abs1 .offen = .offen ∧ uebertretung431 .andere .nein = .nichtGeregelt ∧
    strafe431 2500000 .besteht false = some .besteht ∧ strafe431 2500001 .besteht false = some .ausgeschlossen ∧
    strafe431 5000000 .besteht true = some .besteht ∧ strafe431 5000001 .besteht true = some .ausgeschlossen ∧
    strafe431 2500001 .offen false = some .ausgeschlossen ∧ strafe431 2500001 .nichtGeregelt false = some .nichtGeregelt ∧
    strafe431 1 .ausgeschlossen false = some .ausgeschlossen ∧ strafe431 0 .besteht false = none ∧
    verstaendigung431 true .andere .ministerium = .besteht ∧ verstaendigung431 true .rechtsanwalt .rechtsanwaltskammer = .besteht ∧
    verstaendigung431 true .rechtsanwalt .notariatskammer = .nichtGeregelt ∧ verstaendigung431 true .notar .notariatskammer = .besteht ∧
    verstaendigung431 true .andere .rechtsanwaltskammer = .nichtGeregelt ∧
    verstaendigung431 false .rechtsanwalt .ministerium = .nichtGeregelt := by decide

end AustrianLawLean.EO.Datenabfrage427

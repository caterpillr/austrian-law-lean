import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.VollstreckungStrafurteil
import AustrianLawLean.StGB.Ersatzfreiheitsstrafe

/-!
# Vollstreckung von Verfall, Einziehung, Geldstrafe und Ersatzfreiheitsstrafe; Zufluss (§§ 408, 409 und 409b StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 408 (`NOR40267203`), § 409 (`NOR40181065`), § 409b (`NOR40137606`).

Das Modul rechnet, **wie Verfall, erweiterter Verfall, Konfiskation und Einziehung vollstreckt werden** (§ 408 Abs 1: schriftliche Aufforderung binnen vierzehn Tagen, dann Ersuchen an die Einbringungsstelle;
Abs 2: Forschungseinrichtung, Verwendung für den Sachaufwand der Justiz, Veräußerung nach § 377 oder Vernichtung), **wie eine Geldstrafe einzutreiben ist** (§ 409 Abs 1: Aufforderung binnen vierzehn Tagen;
Abs 2: Kontenauskunft; Abs 3: Ersatzfreiheitsstrafe nach dem StVG) und **wem die Beträge zufließen** (§ 409b: dem Bund, 20 vH der verfallenen Vermögenswerte dem Bundesministerium für Inneres).
Die Brücke führt zu `StPO.VollstreckungStrafurteil` (die Rechtswirkung des Verfalls beginnt mit der Rechtskraft, § 398); `StPO.ZahlungsaufschubGeldstrafe` (Aufschub und Ratenzahlung nach § 409a) ruft `zahlungsaufforderung` auf.

Zitate:
* **§ 408 StPO:**
  * § 408 Abs 1 Satz 1: „Ist der Verfall, der erweiterte Verfall, die Konfiskation oder die Einziehung von Vermögenswerten oder Gegenständen ausgesprochen und befinden sich diese nicht bereits in gerichtlicher Verwahrung, so ist der Verurteilte oder der Haftungsbeteiligte (§ 64) vom Strafgericht schriftlich aufzufordern, sie binnen vierzehn Tagen zu erlegen oder dem Gericht die Verfügungsmacht zu übertragen, widrigenfalls zwangsweise vorgegangen werden würde.“
  * § 408 Abs 1 Satz 2: „Kommt der Verfügungsberechtigte dieser Aufforderung nicht nach, so ist die Einbringungsstelle um die Einleitung der Exekution zu ersuchen.“
  * § 408 Abs 2 Satz 1: „Ein verfallener, konfiszierter oder eingezogener Gegenstand oder Vermögenswert, der für wissenschaftliche, historische oder vergleichbare, im öffentlichen Interesse liegende Forschungszwecke von Interesse ist, ist einer anerkannten wissenschaftlichen Einrichtung zur Verfügung zu stellen.“
  * § 408 Abs 2 Satz 2: „Im Übrigen sind Gegenstände oder Vermögenswerte, die zur Deckung des Sachaufwandes der Justiz unmittelbar herangezogen werden können, dazu zu verwenden, alle anderen Gegenstände oder Vermögenswerte aber auf die in § 377 angeordnete Weise zu veräußern.“
  * § 408 Abs 2 Satz 3: „Gegenstände oder Vermögenswerte, die auf diese Weise weder verwendet noch verwertet werden können, sind zu vernichten.“
* **§ 409 StPO:**
  * § 409 Abs 1 Satz 1: „Wenn der Verurteilte eine über ihn verhängte Geldstrafe nicht unverzüglich nach Eintritt der Rechtskraft erlegt, ist er schriftlich aufzufordern, die Strafe binnen vierzehn Tagen zu zahlen, widrigens sie zwangsweise eingetrieben werde.“
  * § 409 Abs 1 Satz 2: „Gleiches gilt für den Verfall nach § 20 Abs. 3 StGB und die Konfiskation nach § 19a Abs. 1a StGB.“
  * § 409 Abs 2 Satz 1: „Wie die im Abs. 1 genannten Geldbeträge einzutreiben sind, wird im Gerichtlichen Einbringungsgesetz in der jeweils geltenden Fassung angeordnet.“
  * § 409 Abs 2 Satz 2: „Die Auskunft aus dem Kontenregister oder die Auskunft über Bankkonten und Bankgeschäfte (§§ 116, 210 Abs. 3 StPO) ist auch dann zulässig, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass Vermögenswerte zur Vollstreckung einer Geldstrafe, einer Konfiskation (§ 19a StGB), eines Verfalls (§ 20 StGB), eines erweiterten Verfalls (§ 20b StGB) oder einer anderen gesetzlich vorgesehenen vermögensrechtlichen Anordnung aufgefunden werden können.“
  * § 409 Abs 3: „Ersatzfreiheitsstrafen sind wie andere Freiheitsstrafen nach den Bestimmungen des StVG anzuordnen und zu vollziehen.“
* **§ 409b StPO:**
  * § 409b Abs 1: „Geldstrafen, verfallene Geldbeträge und Veräußerungserlöse (§§ 115e, 377) fließen dem Bund zu.“
  * § 409b Abs 2: „20 vH der nach §§ 20, 20b StGB für verfallen erklärten Vermögenswerte fließen dem Bundesministerium für Inneres zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 408: 9 (alle gelesen); § 409: 11 (gelesen: 10); § 409b: 0 (das RIS verzeichnet unter „StPO §409b“ nichts; das heißt nicht, dass es keine Rechtsprechung gibt, die ihn anders zitiert, nicht geprüft). **Bei § 409 ist ein Treffer nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0128305** (`ECLI:AT:OGH0002:2012:RS0128305`, 3Ob121/12h; 1Ob69/15a; 3Ob118/22g; 5Ob184/24f; 2024-12-18; zu § 408): »Beim strafgerichtlichen Verfall erfolgt der originäre Erwerb des lastenfreien Eigentums durch den Bund mit Eintritt der Rechtskraft des Verfallserkenntnisses ex lege.« Gerechnet in `eigentumserwerbDesBundes` (originärer Erwerb mit der Rechtskraft, mit Brücke zu § 398).
* **OGH RS0101567** (`ECLI:AT:OGH0002:1979:RS0101567`, 12Os42/79; 10Os132/80; 12Os152/89; 15Os166/93; 1994-01-20; zu § 408): »Der Ausspruch über die Einziehung muß als geeignete Grundlage für eine Exekution (vgl 10 Os 73/73) die betroffenen Gegenstände unverwechselbar bezeichnen (§ 408 StPO).« Gerechnet in `exekutionsgrundlage` (unverwechselbare Bezeichnung der Gegenstände).
* **OGH RS0101586** (`ECLI:AT:OGH0002:1966:RS0101586`, 9Os124/66 (9Os125/66); 1966-11-03; zu § 408): »Einem auf Verfall lautenden Strafurteil steht im Sinne des § 408 StPO auch ein in einem objektiven Verfahren ergangenes Verfallserkenntnis gleich.« Gerechnet in `aufforderungZumErlegen` (das Verfallserkenntnis im objektiven Verfahren steht dem Strafurteil gleich; Altersvermerk: 1966, zur damaligen Fassung, die nur den Verfall nannte).
* **OGH RS0122026** (`ECLI:AT:OGH0002:2007:RS0122026`, 2Ob177/06b; 2007-04-12; zu § 409): »Die über den Verurteilten in einem Strafverfahren verhängte Geldstrafe wird, soweit sie nicht bedingt nachgesehen wurde, mit Rechtskraft des Urteils zur Gänze fällig.« Gerechnet in `faelligerBetrag` und `geldstrafeFaellig` (mit der Rechtskraft zur Gänze fällig, soweit nicht bedingt nachgesehen; bei teilbedingter Nachsicht nach § 43a StGB der unbedingte Teil).
* **OGH RS0059313** (`ECLI:AT:OGH0002:1961:RS0059313`, 9Os380/61 (9Os381/61 - 9Os388/61); 15Os165/00; 2Ob177/06b; 2007-04-12; zu § 409): »Zur Uneinbringlichkeit der Geldstrafe als Voraussetzung des Vollzuges der Ersatzfreiheitsstrafe.« Gerechnet in `vollzugDerErsatzfreiheitsstrafe` (Uneinbringlichkeit als Voraussetzung).
* **OGH RS0114500** (`ECLI:AT:OGH0002:2000:RS0114500`, 15Os165/00; 2000-12-14; zu § 409): »Vor der Anordnung des Vollzuges der Ersatzfreiheitsstrafe ist dem Verurteilten die Aufforderung zur Zahlung der Geldstrafe zuzustellen. Dazu hat das Gericht auch Nachforschungen über den Aufenthaltsort des Zahlungspflichtigen anzustellen. Nur wenn solche von vornherein aussichtslos sind oder nach angemessener Zeit und entsprechendem Erhebungsaufwand erfolglos geblieben sind, ist das Gericht berechtigt, den Vollzug der Ersatzfreiheitsstrafe anzuordnen, ohne dass dem Verurteilten davor eine Zahlungsaufforderung zugestellt wurde. Ebenso kann von der Einschaltung der Einbringungsstelle des Oberlandesgerichtes abgesehen werden, wenn von vornherein die Erfolglosigkeit einer Einbringung der Geldstrafe feststeht.« Gerechnet in `vollzugDerErsatzfreiheitsstrafe` (Zahlungsaufforderung vor der Anordnung, Ausnahme bei Aussichtslosigkeit).
* **OGH RS0100593** (`ECLI:AT:OGH0002:1990:RS0100593`, 16Os42/90; 1990-12-14; zu § 409): »Gesetzwidrige Unterlassung des Widerrufs einer Strafvollzugsanordnung nach Bezahlung der Geldstrafe: Aufhebung der Strafvollzugsanordnung und der auf ihr beruhenden Entscheidung über die bedingte Entlassung, weshalb (deshalb) von einem höheren als dem tatsächlich noch offenen Strafrest ausging.« Gerechnet in `widerrufDerStrafvollzugsanordnung` (nach Bezahlung der Geldstrafe).

Gelesen und nicht übernommen:
* **§ 408:** RS0096787 (OGH, 1988; der staatliche Anspruch auf Vollstreckung konkreter Einziehungserkenntnisse ist ein durch § 302 Abs 1 StGB geschütztes Recht: Strafbarkeit nach § 302 StGB, nicht Gegenstand der Vollstreckung), RS0096418 und RS0003700 (OGH, 1986 und 1980; Freihandverkauf anstelle der zugeordneten Versteigerung verletzt ein konkretes staatliches Recht auf bestmögliche Verwertung: gerechnet in `StPO.Bedenklichkeitsverfahren` bei § 377 und `verwendung_mindestens_eine` rechnet nur die Rangfolge nach § 408 Abs 2; die beiden Fragen (Verwertungsrecht des Staates, Aufforderung zum Erlegen) sind verschieden und nicht verbunden), RS0071871 (OGH, 1972; Verfall und die Stücke eines Druckwerks: Altersvermerk, die damalige Bestimmung über Druckwerke ist nicht die heutige Fassung), RS0066669 (OGH, 1966; die Durchführung eines Verfallserkenntnisses nach dem Lebensmittelgesetz obliegt dem Staatsanwalt: anderes Gesetz, Altersvermerk), RS0101574 (OGH, 1951; Verfall nicht nachträglich durch Beschluss mangels gesetzlicher Grundlage, zu § 431 StG: Altersvermerk, früheres Strafgesetz).
* **§ 409:** RS0087366 (OGH, 1993; die Einforderung einer Wertersatzstrafe nach dem Finanzstrafgesetz mittels Bescheids der Justizverwaltungsbehörde ist ein Hoheitsakt: Finanzstrafgesetz, anderes Gesetz), RS0087424 (OGH, 1978; § 6 StVG gilt auch für Ersatzfreiheitsstrafen: Strafvollzugsgesetz), RS0059356 und RS0059386 (OGH, 1972; über die Rückzahlung ohne Rechtsgrund erlegter Geldstrafen entscheidet die Justizverwaltung: Rechtswegzuweisung ohne Voraussetzung, Höhe oder Frist), RS0059316 (OGH, 1957; Heranziehung der Haftkaution zur Bezahlung der Geldersatzstrafe: Altersvermerk, nur ein Schlagwort zur früheren Rechtslage), RS0119768 (OGH, 2005; nach Anordnung des Vollzugs der Ersatzfreiheitsstrafe wegen Terminverlusts kein Zahlungsaufschub mehr: gerechnet in `StPO.ZahlungsaufschubGeldstrafe`).

## Spannungen

### § 408 Abs 1 Satz 1: Aufforderung bei ‚ausgesprochenem‘ Verfall (Wortlaut) und das Verfallserkenntnis im objektiven Verfahren (Rechtssatz)
**Art:** Ergänzung

**Wortlaut:** § 408 Abs 1 Satz 1: „Ist der Verfall, der erweiterte Verfall, die Konfiskation oder die Einziehung von Vermögenswerten oder Gegenständen ausgesprochen und befinden sich diese nicht bereits in gerichtlicher Verwahrung, so ist der Verurteilte oder der Haftungsbeteiligte (§ 64) vom Strafgericht schriftlich aufzufordern, […].“

**Rechtsprechung:** OGH RS0101586 (`ECLI:AT:OGH0002:1966:RS0101586`): »Einem auf Verfall lautenden Strafurteil steht im Sinne des § 408 StPO auch ein in einem objektiven Verfahren ergangenes Verfallserkenntnis gleich.« (1966, zur damaligen Fassung)

**Modell:** Der Text verlangt kein Strafurteil, er sagt nur, der Verfall sei „ausgesprochen“, und nennt den Verurteilten; die Spannung ist schwach. Der Rechtssatz stellt das im objektiven Verfahren ergangene Verfallserkenntnis dem Strafurteil gleich. Das Modell nimmt beide Anlässe als hinreichend (`aufforderungZumErlegen`). Altersvermerk: Der Rechtssatz stammt von 1966 und bezieht sich auf die damalige Fassung, die nur den Verfall nannte; die heutige Fassung nennt auch den erweiterten Verfall, die Konfiskation und die Einziehung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Binnen vierzehn Tagen‘ (§ 408 Abs 1 Satz 1, § 409 Abs 1 Satz 1):** Der Text nennt den Beginn der Frist nicht; das Modell rechnet ab der Zustellung der Aufforderung über `Fristberechnung84.fristende` (Annahme).
* **‚Unverzüglich nach Eintritt der Rechtskraft‘ (§ 409 Abs 1 Satz 1):** Wann eine Erlegung „unverzüglich“ ist, nennt der Text nicht; das Modell führt die Tatsache als Eingabe.
* **‚Im Übrigen‘ (§ 408 Abs 2 Satz 2):** Der Text ordnet die Verwendung stufenweise; das Modell liest den Vorrang der Forschung vor der Verwendung für den Sachaufwand und diese vor der Veräußerung (Annahme).
* **‚Gleiches gilt‘ (§ 409 Abs 1 Satz 2):** Der Text nennt für den Verfalls- und den Konfiskationsbetrag weder eine eigene Fälligkeit noch eine Nachsicht; das Modell nimmt (Annahme) die Fälligkeit mit der Rechtskraft in voller Höhe an (`faelligerBetrag`), die Nachsicht gibt es nur bei der Geldstrafe.
* **‚Soweit nicht bedingt nachgesehen‘ (RS0122026):** Bei teilbedingter Nachsicht (§ 43a StGB) ist nur der unbedingte Teil fällig; der Betrag dieses Teils ist Eingabe (`BedingteNachsicht.teilweise`), die Zulässigkeit der Aufteilung prüft das Modell nicht.
* **‚20 vH‘ (§ 409b Abs 2):** Rundungsregel nennt der Text nicht; das Modell rundet den Anteil des Bundesministeriums für Inneres ab (Annahme).
* **‚Zwangsweise vorgegangen‘ (§ 408 Abs 1 Satz 1):** Die Art der Zwangsmittel regelt das Gerichtliche Einbringungsgesetz (§ 409 Abs 2 Satz 1 verweist darauf); das Modell trägt nur, dass das Ersuchen zu stellen ist.

## Befunde

* **Verfall (`verfall_beispiele`):** Die Aufforderung ergeht bei ausgesprochenem Verfall und fehlender Verwahrung; die Frist beträgt vierzehn Tage; die Exekution wird nach Fristablauf betrieben; die Verwendung folgt der Rangfolge Forschung, Sachaufwand, Veräußerung, Vernichtung.
* **Geldstrafe (`geldstrafe_beispiele`):** Fälligkeit mit der Rechtskraft (bei teilbedingter Nachsicht nur der unbedingte Teil), Aufforderung bei Geldstrafe, Verfall nach § 20 Abs 3 StGB und Konfiskation nach § 19a Abs 1a StGB bei nicht unverzüglicher Erlegung, Kontenauskunft bei Tatsachen, die Ersatzfreiheitsstrafe nur bei Uneinbringlichkeit und nach der Aufforderung.
* **Zufluss (`zufluss_beispiele`):** Alles dem Bund, davon 20 vH der verfallenen Vermögenswerte dem Bundesministerium für Inneres.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent, Fristen sind Tage nach `Fristberechnung84`.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 58 Mutanten, 57 gültig, 53 getötet, 4 überlebt, 1 ungültig. Alle 4 Überlebenden sind gleichwertig: In `verwendungspflicht` sind (drei Zweige) Operanden von `Wertung.und` vertauscht (kommutativ und assoziativ); in `erlegungsfristEnde` sind `ereignis` und `tage` von `fristende` vertauscht (`Tag` ist `Nat`, das rechnerische Ende ist die Summe). Zwei Überlebende früherer Läufe sind durch Beispiele getötet: 13 statt 14 Tage (am 21. Dezember 2026 verbarg die Verschiebung vom Sonntag auf den Montag den Unterschied, am 22. Dezember endet die Frist am 5. Jänner 2027, mit 13 Tagen am 4. Jänner) und die Grenze `0 < faelligerBetrag` (statt `1 <`) durch ein Beispiel mit einem fälligen Cent. Sätze ohne brechenden Mutanten: `verwendung_mindestens_eine` (von Hand gebrochen: bei der Vernichtung die Verneinung von `veraeusserbar` entfernt). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `kontenauskunftZulaessig`.

## Nicht modelliert

* @nicht-modelliert p409/abs2/satz1: Verweisung auf das Gerichtliche Einbringungsgesetz (wie die Geldbeträge einzutreiben sind); der Satz nennt weder Voraussetzung noch Höhe noch Frist, die Regeln stehen in dem anderen Gesetz, ohne eigene Rechenregel.
* @nicht-modelliert p409/abs3: Verweisung auf das StVG für Anordnung und Vollzug der Ersatzfreiheitsstrafen; die Voraussetzung der Anordnung (Uneinbringlichkeit, Aufforderung) steht in `vollzugDerErsatzfreiheitsstrafe` (Rechtsprechung), die Regeln des Vollzugs stehen in den `StVG`-Modulen, ohne eigene Rechenregel.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 408, 409 und 409b StPO, OGH RS0128305, RS0101567, RS0101586, RS0122026, RS0059313, RS0114500, RS0100593 | `verfall_beispiele`, `geldstrafe_beispiele`, `zufluss_beispiele`, `verwendung_hoechstens_eine`, `bruecke_verfall_erst_mit_rechtskraft`, `faelliger_betrag_nie_ueber_betrag`, `teilbedingte_geldstrafe_nur_im_unbedingten_teil_faellig`, `verwendung_mindestens_eine`

namespace AustrianLawLean.StPO.VollstreckungVermoegensanordnung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 408 Abs 1: Aufforderung und Exekution -/

/-- § 408 Abs 1 Satz 1 mit RS0101586: Ist der Verfall, der erweiterte Verfall, die Konfiskation oder die Einziehung von Vermögenswerten oder Gegenständen ausgesprochen (im Strafurteil oder, nach RS0101586 von 1966 zur damaligen Fassung, gleichgestellt im Verfallserkenntnis des objektiven Verfahrens) und befinden sich diese nicht bereits in gerichtlicher Verwahrung, ist der Verurteilte oder der Haftungsbeteiligte vom Strafgericht schriftlich aufzufordern, sie binnen vierzehn Tagen zu erlegen oder dem Gericht die Verfügungsmacht zu übertragen (Pflicht, `besteht`; sonst `nichtGeregelt`).
    * @key p408/abs1/satz1 -/
def aufforderungZumErlegen (imStrafurteilAusgesprochen imObjektivenVerfahrenAusgesprochen inGerichtlicherVerwahrung : Bool) : Ausgang :=
  hinreichend ((imStrafurteilAusgesprochen || imObjektivenVerfahrenAusgesprochen) && !inGerichtlicherVerwahrung)

/-- Das Ende der Frist von vierzehn Tagen nach der Zustellung der Aufforderung (§ 408 Abs 1 Satz 1, § 409 Abs 1 Satz 1), nach § 84 Abs 1 Z 3 und 5 gerechnet (`Fristberechnung84.fristende`).
    * @key p408/abs1/satz1 -/
def erlegungsfristEnde (k : Fristkalender) (zustellung : Tag) : Tag := fristende k zustellung 14

/-- § 408 Abs 1 Satz 2: Kommt der Verfügungsberechtigte der Aufforderung nicht nach, ist die Einbringungsstelle um die Einleitung der Exekution zu ersuchen (Pflicht, `besteht`, wenn aufgefordert, die Frist abgelaufen und nicht nachgekommen ist; vorher `ausgeschlossen`, solange die Frist läuft).
    * @key p408/abs1/satz2 -/
def exekutionsersuchen (k : Fristkalender) (zustellung heute : Tag) (nichtNachgekommen : Bool) : Ausgang :=
  if heute ≤ erlegungsfristEnde k zustellung then .ausgeschlossen
  else hinreichend nichtNachgekommen

/-- Rechtsprechung (RS0101567) zu § 408: Der Ausspruch über die Einziehung muss als geeignete Grundlage für eine Exekution die betroffenen Gegenstände unverwechselbar bezeichnen (notwendige Bedingung: fehlt sie, `ausgeschlossen`; ist sie erfüllt, folgt die Exekution daraus allein nicht, `nichtGeregelt`).
    * Rechtsprechung zu § 408. -/
def exekutionsgrundlage (gegenstaendeUnverwechselbarBezeichnet : Bool) : Ausgang :=
  if gegenstaendeUnverwechselbarBezeichnet then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0128305) zu § 408: Beim strafgerichtlichen Verfall erwirbt der Bund das lastenfreie Eigentum originär mit Eintritt der Rechtskraft des Verfallserkenntnisses ex lege (Pflicht-Folge, `besteht`, bei ausgesprochenem Verfall und Rechtskraft). Vor der Rechtskraft tritt der Erwerb nicht ein (`ausgeschlossen`): Der Rechtssatz bestimmt den Zeitpunkt selbst, es ist also nichts anderes bestimmt, und § 398 Satz 1 schließt vor der Rechtskraft jede Rechtswirkung aus (`StPO.VollstreckungStrafurteil.rechtswirkungVorRechtskraft` mit `nein`).
    * Rechtsprechung zu § 408. -/
def eigentumserwerbDesBundes (verfallAusgesprochen rechtskraeftig : Bool) : Ausgang :=
  match AustrianLawLean.StPO.VollstreckungStrafurteil.rechtswirkungVorRechtskraft rechtskraeftig .nein with
  | .ausgeschlossen => .ausgeschlossen
  | _ => hinreichend verfallAusgesprochen

/-! ## § 408 Abs 2: Verwendung -/

/-- Wie ein verfallener, konfiszierter oder eingezogener Gegenstand verwendet wird. -/
inductive Verwendung where
  /-- Der Gegenstand wird einer anerkannten wissenschaftlichen Einrichtung zur Verfügung gestellt (Satz 1). -/
  | wissenschaftlicheEinrichtung
  /-- Der Gegenstand wird zur Deckung des Sachaufwandes der Justiz verwendet (Satz 2 erster Teil). -/
  | sachaufwandDerJustiz
  /-- Der Gegenstand wird nach § 377 veräußert (Satz 2 zweiter Teil). -/
  | veraeusserungNach377
  /-- Der Gegenstand wird vernichtet (Satz 3). -/
  | vernichtung
  deriving DecidableEq, Repr

/-- § 408 Abs 2 Satz 1 bis 3: Ein Gegenstand von Interesse für Forschungszwecke ist einer anerkannten wissenschaftlichen Einrichtung zur Verfügung zu stellen; im Übrigen sind Gegenstände, die zur Deckung des Sachaufwandes der Justiz unmittelbar herangezogen werden können, dazu zu verwenden, alle anderen nach § 377 zu veräußern; was auf diese Weise weder verwendet noch verwertet werden kann, ist zu vernichten. Rangfolge (Annahme: „im Übrigen“ ordnet nach dem Vorrang der Forschung): Pflicht (`besteht`) nur für die erste Stufe, die zutrifft; die Wertungen sind Forschungsinteresse, unmittelbare Verwendbarkeit für den Sachaufwand und Veräußerbarkeit.
    * @key p408/abs2/satz1
    * @key p408/abs2/satz2
    * @key p408/abs2/satz3 -/
def verwendungspflicht (v : Verwendung) (forschungsinteresse unmittelbarFuerSachaufwand veraeusserbar : Wertung) : Ausgang :=
  match v with
  | .wissenschaftlicheEinrichtung => vonWertungHinreichend forschungsinteresse
  | .sachaufwandDerJustiz => vonWertungHinreichend (Wertung.und (Wertung.nicht forschungsinteresse) unmittelbarFuerSachaufwand)
  | .veraeusserungNach377 => vonWertungHinreichend (Wertung.und (Wertung.nicht forschungsinteresse) (Wertung.und (Wertung.nicht unmittelbarFuerSachaufwand) veraeusserbar))
  | .vernichtung => vonWertungHinreichend (Wertung.und (Wertung.nicht forschungsinteresse) (Wertung.und (Wertung.nicht unmittelbarFuerSachaufwand) (Wertung.nicht veraeusserbar)))

/-! ## § 409: Geldstrafe und Ersatzfreiheitsstrafe -/

/-- Die bedingte Nachsicht der Geldstrafe (§§ 43, 43a StGB). -/
inductive BedingteNachsicht where
  /-- Keine Nachsicht: die Geldstrafe ist unbedingt. -/
  | keine
  /-- Die Geldstrafe ist zur Gänze bedingt nachgesehen (§ 43 StGB). -/
  | gaenzlich
  /-- Teilbedingte Nachsicht (§ 43a StGB): der unbedingte Teil in Cent. -/
  | teilweise (unbedingterTeilCent : Nat)
  deriving DecidableEq, Repr

/-- Der Gegenstand der Zahlungsaufforderung nach § 409 Abs 1. -/
inductive Zahlungsanspruch where
  /-- Die verhängte Geldstrafe (Satz 1). -/
  | geldstrafe
  /-- Der Verfall nach § 20 Abs 3 StGB (Satz 2). -/
  | verfallNach20Abs3
  /-- Die Konfiskation nach § 19a Abs 1a StGB (Satz 2). -/
  | konfiskationNach19aAbs1a
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0122026) zu § 409 und § 409 Abs 1 Satz 2: Der fällige Betrag in Cent. Eine Geldstrafe wird, soweit sie nicht bedingt nachgesehen wurde, mit Rechtskraft zur Gänze fällig: ohne Nachsicht der ganze Betrag, bei teilbedingter Nachsicht (§ 43a StGB) der unbedingte Teil (höchstens der Gesamtbetrag), bei gänzlicher Nachsicht nichts; vor der Rechtskraft nichts. Der Verfalls- und der Konfiskationsbetrag sind „gleich“ zu behandeln (Annahme: mit der Rechtskraft in voller Höhe fällig, eine Nachsicht gibt es dort nicht).
    * Rechtsprechung zu § 409. -/
def faelligerBetrag (a : Zahlungsanspruch) (rechtskraeftig : Bool) (betragCent : Nat) (n : BedingteNachsicht) : Nat :=
  if !rechtskraeftig then 0
  else match a, n with
    | .geldstrafe, .keine => betragCent
    | .geldstrafe, .gaenzlich => 0
    | .geldstrafe, .teilweise u => min u betragCent
    | _, _ => betragCent

/-- Rechtsprechung (RS0122026) zu § 409: Die über den Verurteilten verhängte Geldstrafe wird, soweit sie nicht bedingt nachgesehen wurde, mit Rechtskraft des Urteils zur Gänze fällig (`besteht`, wenn ein unbedingter Betrag fällig ist); vor der Rechtskraft oder bei gänzlicher Nachsicht ist sie nicht fällig (`ausgeschlossen`).
    * Rechtsprechung zu § 409. -/
def geldstrafeFaellig (rechtskraeftig : Bool) (geldstrafeCent : Nat) (n : BedingteNachsicht) : Ausgang :=
  if 0 < faelligerBetrag .geldstrafe rechtskraeftig geldstrafeCent n then .besteht else .ausgeschlossen

/-- § 409 Abs 1 Satz 1 und 2: Wenn der Verurteilte eine über ihn verhängte Geldstrafe nicht unverzüglich nach Eintritt der Rechtskraft erlegt, ist er schriftlich aufzufordern, die Strafe binnen vierzehn Tagen zu zahlen, widrigens sie zwangsweise eingetrieben werde; gleiches gilt für den Verfall nach § 20 Abs 3 StGB und die Konfiskation nach § 19a Abs 1a StGB (Pflicht, `besteht`, wenn ein Betrag fällig (`faelligerBetrag`) und nicht unverzüglich erlegt ist; sonst `nichtGeregelt`).
    * @key p409/abs1/satz1
    * @key p409/abs1/satz2 -/
def zahlungsaufforderung (a : Zahlungsanspruch) (rechtskraeftig : Bool) (betragCent : Nat) (n : BedingteNachsicht) (nichtUnverzueglichErlegt : Bool) : Ausgang :=
  if 0 < faelligerBetrag a rechtskraeftig betragCent n && nichtUnverzueglichErlegt then .besteht else .nichtGeregelt

/-- § 409 Abs 2 Satz 2: Die Auskunft aus dem Kontenregister oder die Auskunft über Bankkonten und Bankgeschäfte (§§ 116, 210 Abs 3) ist auch dann zulässig, wenn auf Grund bestimmter Tatsachen anzunehmen ist, dass Vermögenswerte zur Vollstreckung einer Geldstrafe, einer Konfiskation, eines Verfalls, eines erweiterten Verfalls oder einer anderen gesetzlich vorgesehenen vermögensrechtlichen Anordnung aufgefunden werden können (hinreichend; die Wertung ist die Annahme auf Grund bestimmter Tatsachen).
    * @key p409/abs2/satz2 -/
def kontenauskunftZulaessig (anzunehmenDassVermoegenswerteAufgefundenWerden : Wertung) : Ausgang :=
  vonWertungHinreichend anzunehmenDassVermoegenswerteAufgefundenWerden

/-- Rechtsprechung (RS0059313, RS0114500) zu § 409 Abs 3: Uneinbringlichkeit der Geldstrafe ist Voraussetzung des Vollzugs der Ersatzfreiheitsstrafe; vor der Anordnung ist dem Verurteilten die Aufforderung zur Zahlung zuzustellen (mit Nachforschungen über den Aufenthalt). Nur wenn solche Nachforschungen von vornherein aussichtslos sind oder erfolglos geblieben sind, darf der Vollzug ohne vorherige Zustellung angeordnet werden (notwendige Bedingungen: fehlt die Uneinbringlichkeit oder die Zustellung ohne Ausnahme, `ausgeschlossen`; sonst folgt die Anordnung daraus allein nicht, `nichtGeregelt`).
    * Rechtsprechung zu § 409. -/
def vollzugDerErsatzfreiheitsstrafe (geldstrafeUneinbringlich aufforderungZugestellt nachforschungenAussichtslosOderErfolglos : Bool) : Ausgang :=
  if !geldstrafeUneinbringlich then .ausgeschlossen
  else if !(aufforderungZugestellt || nachforschungenAussichtslosOderErfolglos) then .ausgeschlossen
  else .nichtGeregelt

/-- Rechtsprechung (RS0100593) zu § 409: Wurde die Geldstrafe bezahlt, ist eine bereits ergangene Strafvollzugsanordnung für die Ersatzfreiheitsstrafe zu widerrufen; die Unterlassung ist gesetzwidrig (Pflicht, `besteht`, bei Strafvollzugsanordnung und Bezahlung).
    * Rechtsprechung zu § 409. -/
def widerrufDerStrafvollzugsanordnung (strafvollzugsanordnungErgangen geldstrafeBezahlt : Bool) : Ausgang :=
  hinreichend (strafvollzugsanordnungErgangen && geldstrafeBezahlt)

/-! ## § 409b: Zufluss -/

/-- § 409b Abs 1: Geldstrafen, verfallene Geldbeträge und Veräußerungserlöse (§§ 115e, 377) fließen dem Bund zu (`besteht`; für andere Einnahmen sagt die Bestimmung nichts).
    * @key p409b/abs1 -/
def fliesstDemBund (geldstrafe verfallenerGeldbetrag veraeusserungserloes : Bool) : Ausgang :=
  hinreichend (geldstrafe || verfallenerGeldbetrag || veraeusserungserloes)

/-- § 409b Abs 2: 20 vH der nach §§ 20, 20b StGB für verfallen erklärten Vermögenswerte (Cent) fließen dem Bundesministerium für Inneres zu (abgerundet, Annahme).
    * @key p409b/abs2 -/
def anteilBundesministeriumFuerInneres (verfallenCent : Nat) : Nat := verfallenCent * 20 / 100

/-! ## Sätze -/

/-- Der Anteil des Bundesministeriums für Inneres übersteigt nie ein Fünftel der verfallenen Vermögenswerte, und der Rest bleibt beim Bund (für alle Beträge). -/
theorem anteil_inneres_hoechstens_ein_fuenftel (v : Nat) :
    5 * anteilBundesministeriumFuerInneres v ≤ v ∧ anteilBundesministeriumFuerInneres v + (v - anteilBundesministeriumFuerInneres v) = v := by
  unfold anteilBundesministeriumFuerInneres; omega

/-- Genau eine Verwendung gilt als Pflicht: Höchstens eine Stufe der Rangfolge ergibt `besteht` (für alle Eingaben der drei Wertungen). -/
theorem verwendung_hoechstens_eine (f s a : Wertung) (v w : Verwendung)
    (h1 : verwendungspflicht v f s a = .besteht) (h2 : verwendungspflicht w f s a = .besteht) : v = w := by
  revert h1 h2; cases v <;> cases w <;> cases f <;> cases s <;> cases a <;> decide

/-- Sind alle drei Wertungen feststehend (nicht offen), trifft eine der vier Verwendungen zu (für alle Eingaben). -/
theorem verwendung_mindestens_eine (f s a : Wertung) (hf : f ≠ .offen) (hs : s ≠ .offen) (ha : a ≠ .offen) :
    verwendungspflicht .wissenschaftlicheEinrichtung f s a = .besteht ∨ verwendungspflicht .sachaufwandDerJustiz f s a = .besteht ∨
    verwendungspflicht .veraeusserungNach377 f s a = .besteht ∨ verwendungspflicht .vernichtung f s a = .besteht := by
  revert hf hs ha; cases f <;> cases s <;> cases a <;> decide

/-- Brücke zu `StPO.VollstreckungStrafurteil.rechtswirkungVorRechtskraft` (§ 398 Satz 1): Schließt § 398 vor der Rechtskraft jede Rechtswirkung aus (wenn nichts anderes bestimmt ist), ist der Erwerb des Bundes durch Verfall (RS0128305) ausgeschlossen, für jeden Ausspruch und jede Rechtskraftlage. -/
theorem bruecke_verfall_erst_mit_rechtskraft (v r : Bool)
    (h : AustrianLawLean.StPO.VollstreckungStrafurteil.rechtswirkungVorRechtskraft r .nein = .ausgeschlossen) :
    eigentumserwerbDesBundes v r = .ausgeschlossen := by
  unfold eigentumserwerbDesBundes; rw [h]

/-- Der fällige Betrag übersteigt nie den verhängten Betrag, für jeden Anspruch, jede Rechtskraftlage und jede Nachsicht (auch bei einem unbedingten Teil über dem Gesamtbetrag). -/
theorem faelliger_betrag_nie_ueber_betrag (a : Zahlungsanspruch) (r : Bool) (b : Nat) (n : BedingteNachsicht) : faelligerBetrag a r b n ≤ b := by
  unfold faelligerBetrag
  cases r <;> cases a <;> cases n <;> simp <;> omega

/-- RS0122026, § 43a StGB: Bei teilbedingter Nachsicht der Geldstrafe ist nur der unbedingte Teil fällig; der nachgesehene Teil ist es nicht (für jeden Gesamtbetrag und jeden unbedingten Teil). -/
theorem teilbedingte_geldstrafe_nur_im_unbedingten_teil_faellig (b u : Nat) :
    faelligerBetrag .geldstrafe true b (.teilweise u) = min u b ∧ faelligerBetrag .geldstrafe true b (.teilweise u) ≤ u := by
  simp [faelligerBetrag]; omega

/-- § 409 Abs 1 Satz 2: Der Verfall nach § 20 Abs 3 StGB und die Konfiskation nach § 19a Abs 1a StGB werden bei Rechtskraft und nicht unverzüglicher Erlegung wie die unbedingte Geldstrafe angemahnt (für jeden Betrag über null). -/
theorem aufforderung_gilt_gleich_fuer_verfall_und_konfiskation (b : Nat) (hb : 0 < b) :
    zahlungsaufforderung .verfallNach20Abs3 true b .keine true = zahlungsaufforderung .geldstrafe true b .keine true ∧
    zahlungsaufforderung .konfiskationNach19aAbs1a true b .keine true = .besteht := by
  simp [zahlungsaufforderung, faelligerBetrag, hb]

/-- Wer die Frist versäumt, kann nicht vor Ablauf zur Exekution gebracht werden (für jedes Ende und jede Eingabe: am letzten Tag und davor kein Ersuchen). -/
theorem exekution_nie_vor_fristende (k : Fristkalender) (z h : Tag) (n : Bool) (hh : h ≤ erlegungsfristEnde k z) :
    exekutionsersuchen k z h n = .ausgeschlossen := by
  unfold exekutionsersuchen; simp [hh]

/-! ## Beispiele -/

/-- Beispiele zum Verfall: Die Aufforderung bei ausgesprochenem Verfall (im Strafurteil oder im objektiven Verfahren) ohne Verwahrung; ohne Ausspruch oder bei Verwahrung nicht; die Frist von vierzehn Tagen (Kalender `argKalender .offen`): Zustellung am Montag, 21. Dezember 2026, Ende am Montag, 4. Jänner 2027; das Exekutionsersuchen erst danach; die unverwechselbare Bezeichnung; der Erwerb des Bundes mit der Rechtskraft; die Rangfolge der Verwendung. -/
theorem verfall_beispiele :
    aufforderungZumErlegen true false false = .besteht ∧ aufforderungZumErlegen false true false = .besteht ∧ aufforderungZumErlegen false false false = .nichtGeregelt ∧
    aufforderungZumErlegen true false true = .nichtGeregelt ∧
    erlegungsfristEnde (argKalender .offen) (tagNr 2026 12 21) = tagNr 2027 1 4 ∧
    erlegungsfristEnde (argKalender .offen) (tagNr 2026 12 22) = tagNr 2027 1 5 ∧
    exekutionsersuchen (argKalender .offen) (tagNr 2026 12 21) (tagNr 2027 1 4) true = .ausgeschlossen ∧
    exekutionsersuchen (argKalender .offen) (tagNr 2026 12 21) (tagNr 2027 1 5) true = .besteht ∧
    exekutionsersuchen (argKalender .offen) (tagNr 2026 12 21) (tagNr 2027 1 5) false = .nichtGeregelt ∧
    exekutionsgrundlage true = .nichtGeregelt ∧ exekutionsgrundlage false = .ausgeschlossen ∧
    eigentumserwerbDesBundes true true = .besteht ∧ eigentumserwerbDesBundes true false = .ausgeschlossen ∧ eigentumserwerbDesBundes false true = .nichtGeregelt ∧
    verwendungspflicht .wissenschaftlicheEinrichtung .ja .nein .nein = .besteht ∧ verwendungspflicht .sachaufwandDerJustiz .ja .ja .nein = .nichtGeregelt ∧
    verwendungspflicht .sachaufwandDerJustiz .nein .ja .nein = .besteht ∧ verwendungspflicht .veraeusserungNach377 .nein .nein .ja = .besteht ∧
    verwendungspflicht .veraeusserungNach377 .nein .ja .ja = .nichtGeregelt ∧ verwendungspflicht .vernichtung .nein .nein .nein = .besteht ∧
    verwendungspflicht .vernichtung .nein .nein .ja = .nichtGeregelt ∧ verwendungspflicht .vernichtung .nein .nein .offen = .offen := by
  decide +kernel

/-- Beispiele zur Geldstrafe (Cent): Fällig mit der Rechtskraft, bei teilbedingter Nachsicht nur der unbedingte Teil, nicht bei gänzlicher Nachsicht; Aufforderung bei nicht unverzüglicher Erlegung, auch beim Verfall nach § 20 Abs 3 StGB und der Konfiskation nach § 19a Abs 1a StGB; Kontenauskunft bei Annahme; die Ersatzfreiheitsstrafe nur bei Uneinbringlichkeit und Zustellung oder Aussichtslosigkeit; der Widerruf der Strafvollzugsanordnung nach Bezahlung. -/
theorem geldstrafe_beispiele :
    geldstrafeFaellig true 100000 .keine = .besteht ∧ geldstrafeFaellig true 100000 .gaenzlich = .ausgeschlossen ∧ geldstrafeFaellig false 100000 .keine = .ausgeschlossen ∧
    geldstrafeFaellig true 100000 (.teilweise 40000) = .besteht ∧ geldstrafeFaellig true 100000 (.teilweise 0) = .ausgeschlossen ∧
    geldstrafeFaellig true 1 .keine = .besteht ∧ geldstrafeFaellig true 100000 (.teilweise 1) = .besteht ∧
    faelligerBetrag .geldstrafe true 100000 .keine = 100000 ∧ faelligerBetrag .geldstrafe true 100000 (.teilweise 40000) = 40000 ∧
    faelligerBetrag .geldstrafe true 100000 .gaenzlich = 0 ∧ faelligerBetrag .geldstrafe false 100000 .keine = 0 ∧
    faelligerBetrag .verfallNach20Abs3 true 50000 .keine = 50000 ∧ faelligerBetrag .konfiskationNach19aAbs1a false 50000 .keine = 0 ∧
    zahlungsaufforderung .geldstrafe true 100000 .keine true = .besteht ∧ zahlungsaufforderung .geldstrafe true 100000 .keine false = .nichtGeregelt ∧
    zahlungsaufforderung .geldstrafe true 100000 .gaenzlich true = .nichtGeregelt ∧ zahlungsaufforderung .geldstrafe true 100000 (.teilweise 40000) true = .besteht ∧
    zahlungsaufforderung .verfallNach20Abs3 true 50000 .keine true = .besteht ∧ zahlungsaufforderung .konfiskationNach19aAbs1a true 50000 .keine true = .besteht ∧
    zahlungsaufforderung .verfallNach20Abs3 false 50000 .keine true = .nichtGeregelt ∧
    kontenauskunftZulaessig .ja = .besteht ∧ kontenauskunftZulaessig .nein = .nichtGeregelt ∧ kontenauskunftZulaessig .offen = .offen ∧
    vollzugDerErsatzfreiheitsstrafe false true false = .ausgeschlossen ∧ vollzugDerErsatzfreiheitsstrafe true false false = .ausgeschlossen ∧
    vollzugDerErsatzfreiheitsstrafe true true false = .nichtGeregelt ∧ vollzugDerErsatzfreiheitsstrafe true false true = .nichtGeregelt ∧
    widerrufDerStrafvollzugsanordnung true true = .besteht ∧ widerrufDerStrafvollzugsanordnung true false = .nichtGeregelt := by
  decide

/-- Beispiele zum Zufluss (Cent): Geldstrafe, verfallener Geldbetrag und Veräußerungserlös fließen dem Bund zu; 20 vH von 1 000 000 Cent sind 200 000 Cent, von 999 Cent abgerundet 199 Cent, von 4 Cent null. -/
theorem zufluss_beispiele :
    fliesstDemBund true false false = .besteht ∧ fliesstDemBund false true false = .besteht ∧ fliesstDemBund false false true = .besteht ∧ fliesstDemBund false false false = .nichtGeregelt ∧
    anteilBundesministeriumFuerInneres 1000000 = 200000 ∧ anteilBundesministeriumFuerInneres 999 = 199 ∧ anteilBundesministeriumFuerInneres 4 = 0 ∧ anteilBundesministeriumFuerInneres 5 = 1 := by
  decide

end AustrianLawLean.StPO.VollstreckungVermoegensanordnung

import AustrianLawLean.Grundlagen.Datum

/-!
# Geldwäsche: Anlass der Sorgfaltspflichten, Identifizierung, Zeitpunkt und Aufbewahrung (§§ 5 bis 9, 21 FM-GwG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Finanzmarkt-Geldwäschegesetz (FM-GwG),
Gesetzesnummer `20009769`: § 5 (`NOR40266448`), § 6 (`NOR40266456`), § 7 (`NOR40216650`), § 8 (`NOR40266449`),
§ 9 (`NOR40216651`), § 21 (`NOR40230839`). Eine kundgemachte künftige Fassung gibt es für diese Paragraphen nicht
(Abfrage mit `--datum 2029-06-01`: dieselben Dokumentnummern).

Zitate:
* **§ 5 FM-GwG:** „Die Verpflichteten haben in folgenden Fällen Sorgfaltspflichten gegenüber Kunden gemäß § 6
  anzuwenden: 1. bei Begründung einer Geschäftsbeziehung; Spareinlagengeschäfte nach § 31 Abs. 1 BWG und Geschäfte nach
  § 12 Depotgesetz gelten stets als Geschäftsbeziehung; 2. bei Durchführung von allen nicht in den Rahmen einer
  Geschäftsbeziehung fallenden Transaktionen (gelegentliche Transaktionen), a) deren Betrag sich auf mindestens 15 000
  Euro oder Euro-Gegenwert beläuft, und zwar unabhängig davon, ob die Transaktion in einem einzigen Vorgang oder in
  mehreren Vorgängen, zwischen denen eine Verbindung offenkundig gegeben ist, getätigt wird, oder b) bei denen es sich
  um Geldtransfers im Sinne des Art. 3 Z 9 der Verordnung (EU) 2023/1113 von mehr als 1 000 Euro handelt; […] 3. bei
  jeder Einzahlung auf Spareinlagen und bei jeder Auszahlung von Spareinlagen, wenn der ein- oder auszuzahlende Betrag
  mindestens 15 000 Euro oder Euro-Gegenwert beträgt; 4. wenn der Verdacht oder der berechtigte Grund zu der Annahme
  besteht, dass der Kunde einer terroristischen Vereinigung (§ 278b StGB) angehört oder dass der Kunde objektiv an
  Transaktionen mitwirkt, die der Geldwäscherei […] oder der Terrorismusfinanzierung (§ 278d StGB) dienen; 5. bei
  Zweifeln an der Echtheit oder der Angemessenheit zuvor erhaltener Kundenidentifikationsdaten.“
* **§ 6 Abs 1 Z 1 und Z 6 FM-GwG:** „Die Sorgfaltspflichten gegenüber Kunden umfassen: 1. Feststellung der Identität des
  Kunden und Überprüfung der Identität auf der Grundlage von Dokumenten, Daten oder Informationen, die von einer
  glaubwürdigen und unabhängigen Quelle stammen, […] 6. kontinuierliche Überwachung der Geschäftsbeziehung, einschließlich
  einer Überprüfung der im Verlauf der Geschäftsbeziehung ausgeführten Transaktionen“ […].
* **§ 6 Abs 2 Z 1 FM-GwG:** „Die Überprüfung der Identität gemäß Abs. 1 Z 1 hat bei 1. einer natürlichen Person durch die
  persönliche Vorlage eines amtlichen Lichtbildausweises zu erfolgen.“
* **§ 6 Abs 4 FM-GwG:** „Die persönliche Vorlage des amtlichen Lichtbildausweises im Sinne Abs. 2 kann bei
  Geschäftsbeziehungen oder Transaktionen ohne persönliche Kontakte durch Sicherungsmaßnahmen ersetzt werden. Den
  Verpflichteten müssen jedenfalls Name, Geburtsdatum und Adresse des Kunden, bei juristischen Personen die Firma und der
  Sitz bekannt sein. Als Sicherungsmaßnahmen sind zulässig: 1. die Vorlage des amtlichen Lichtbildausweises im Rahmen eines
  videogestützten elektronischen Verfahrens (Online-Identifikation), 2. ein gesetzlich vorgesehenes Verfahren, das gesichert
  dieselbe Information wie mit der Vorlage eines amtlichen Lichtbildausweises zur Verfügung stellt (elektronischer Ausweis),
  3. die Abgabe der rechtsgeschäftliche Erklärung des Kunden in Form einer qualifizierten elektronischen Signatur […] oder die
  Zustellung der rechtsgeschäftlichen Erklärung des Verpflichteten mit eingeschriebener Postzustellung an diejenige
  Kundenadresse, die als Wohnsitz oder Sitz des Kunden angegeben worden ist, wenn zusätzlich […] oder 4. die erste Zahlung im
  Rahmen der Transaktionen über ein Konto abgewickelt wird, das im Namen des Kunden bei einem Kreditinstitut im Sinne des § 13
  eröffnet wurde und ihnen Kopien von Dokumenten des Kunden vorliegen, aufgrund derer die Angaben des Kunden bzw. seiner
  vertretungsbefugten natürlichen Person glaubhaft nachvollzogen werden können.“
* **§ 6 Abs 5 FM-GwG:** „Die Verpflichteten können den Umfang der in Abs. 1 bis 3 genannten Sorgfaltspflichten auf
  risikoorientierter Grundlage bestimmen. Bei der Bewertung der Risiken von Geldwäscherei und Terrorismusfinanzierung sind
  zumindest die in Anlage I aufgeführten Variablen zu berücksichtigen. Als Ergebnis dieser Bewertung ist jeder Kunde in eine
  Risikoklasse einzustufen. Die Verpflichteten müssen der FMA gegenüber nachweisen können, dass die von ihnen getroffenen
  Maßnahmen angesichts der ermittelten Risiken von Geldwäscherei und Terrorismusfinanzierung angemessen sind.“
* **§ 7 Abs 1 Satz 1 FM-GwG:** „Die Feststellung und Überprüfung der Identität des Kunden, des wirtschaftlichen Eigentümers,
  des Treugebers und des Treuhänders (§ 6 Abs. 1 Z 1, 2 und 5) und die Einholung und Überprüfung von Informationen über den
  Zweck und die angestrebte Art der Geschäftsbeziehung und über die Herkunft der eingesetzten Mittel (§ 6 Abs. 1 Z 3 und 4)
  hat vor Begründung einer Geschäftsbeziehung und vor Ausführung einer gelegentlichen Transaktion zu erfolgen.“
* **§ 7 Abs 2 FM-GwG:** „Abweichend von Abs. 1 können die Verpflichteten die Überprüfung der Identität des Kunden, des
  wirtschaftlichen Eigentümers und des Treugebers erst während der Begründung einer Geschäftsbeziehung abschließen, wenn dies
  notwendig ist, um den normalen Geschäftsablauf nicht zu unterbrechen und ein geringes Risiko der Geldwäscherei oder
  Terrorismusfinanzierung besteht. In diesem Fall werden die betreffenden Verfahren so bald wie möglich nach dem ersten
  Kontakt abgeschlossen.“
* **§ 7 Abs 3 FM-GwG:** „Abweichend von Abs. 1 ist die Eröffnung eines Bankkontos – einschließlich Konten, über die
  Wertpapiertransaktionen vorgenommen werden können – bei einem Verpflichteten zulässig, sofern ausreichend sichergestellt
  ist, dass Transaktionen von dem Kunden oder für den Kunden erst vorgenommen werden, wenn die Sorgfaltspflichten gemäß § 6
  Abs. 1 Z 1 bis 5 vollständig erfüllt sind.“
* **§ 8 Abs 1 und 2 FM-GwG:** „Wenn ein Verpflichteter aufgrund seiner Risikoanalyse (§ 4) feststellt, dass in bestimmten
  Bereichen nur ein geringes Risiko der Geldwäscherei oder Terrorismusfinanzierung besteht, so kann er vereinfachte
  Sorgfaltspflichten gegenüber Kunden anwenden.“ […] „Bevor die Verpflichteten vereinfachte Sorgfaltspflichten gegenüber einem
  Kunden anwenden, haben sie sich zu vergewissern, dass die konkrete Geschäftsbeziehung oder Transaktion tatsächlich mit einem
  geringen Risiko verbunden ist. Insbesondere dürfen sie nicht von einem geringen Risiko der Geldwäscherei oder der
  Terrorismusfinanzierung ausgehen, wenn die ihnen vorliegenden Informationen darauf schließen lassen, dass das Risiko der
  Geldwäscherei oder der Terrorismusfinanzierung möglicherweise nicht gering ist.“
* **§ 9 Abs 1 Satz 1 FM-GwG:** „In den in § 9a bis § 12 genannten Fällen, sowie wenn ein Verpflichteter aufgrund seiner
  Risikoanalyse (§ 4) oder auf andere Weise feststellt, dass ein erhöhtes Risiko der Geldwäscherei oder Terrorismusfinanzierung
  besteht, hat er verstärkte Sorgfaltspflichten gegenüber Kunden zur angemessenen Steuerung und Minderung dieser Risiken
  anzuwenden.“
* **§ 21 Abs 1 FM-GwG:** „Die Verpflichteten haben aufzubewahren: 1. Kopien der erhaltenen Dokumente und Informationen, die für
  die Erfüllung der Sorgfaltspflichten gegenüber Kunden erforderlich sind, […] für die Dauer von zehn Jahren nach Beendigung der
  Geschäftsbeziehung mit dem Kunden oder nach dem Zeitpunkt einer gelegentlichen Transaktion; 2. die Transaktionsbelege und
  -aufzeichnungen, die für die Ermittlung von Transaktionen erforderlich sind, für die Dauer von zehn Jahren nach Beendigung der
  Geschäftsbeziehung mit dem Kunden oder nach einer gelegentlichen Transaktion.“
* **§ 21 Abs 2 FM-GwG:** „Die Verpflichteten haben alle personenbezogenen Daten, die sie ausschließlich für die Zwecke dieses
  Bundesgesetzes verarbeitet haben, nach Ablauf der Aufbewahrungsfristen nach Abs. 1 zu löschen, es sei denn, Vorschriften
  anderer Bundesgesetze erfordern oder berechtigen zu einer längeren Aufbewahrungsfrist. Keine Löschung der Daten darf bis zur
  rechtskräftigen Beendigung eines anhängigen Ermittlungs-, Haupt- oder Rechtsmittelverfahrens wegen § 165, § 278a, § 278b,
  § 278c, § 278d oder § 278e StGB erfolgen, wenn der Verpflichtete davon nachweislich Kenntnis erlangt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FM-GwG §6" --gericht Vwgh --text` (6 Treffer), `"FM-GwG §5"` (0 Treffer).
* **VwGH Ro 2026/02/0005, Rechtssatz J02 (ECLI:AT:VWGH:2026:RO2026020005.J02):** „Bereits die klare Wortwahl des Gesetzgebers
  indiziert daher die jeweils auferlegte Verpflichtung.“ und „Die Verletzung von Sorgfaltspflichten gemäß § 6 FM-GwG unterliegt
  eindeutig der Strafdrohung des § 34 Abs. 1 Z 2 FM-GwG.“ Das Modell macht daraus: Fehlt die Einstufung eines Kunden in eine
  Risikoklasse, ist das ein eigener Ausgang (`Stufe.einstufungFehlt`), kein stillschweigendes „normal“.
* **VwGH Ro 2026/02/0005, Rechtssatz J03 (ECLI:AT:VWGH:2026:RO2026020005.J03):** „Eine in vertretbarer Weise vorgenommene Auslegung
  von Bestimmungen zur Einstufung eines Kunden in eine Risikoklasse kann nicht erfolgreich mittels Revision angefochten werden“.
  Ob eine Einstufung vertretbar ist, bewertet das Modell nicht (Parameter `Risiko`).

## Befunde

* **Schwelle 15 000 Euro (`unter_schwelle_kein_anlass`, `an_schwelle_anlass`):** Eine gelegentliche Transaktion (nicht im
  Rahmen einer Geschäftsbeziehung) löst die Sorgfaltspflichten ab 15 000 Euro aus, nicht darunter; 14 999,99 Euro lösen sie
  nicht aus, 15 000 Euro schon. Zusammenhängende Vorgänge zählen zusammen (`beispiel_verbundene_vorgaenge`: drei Überweisungen zu
  je 5 000 Euro). Die Schwelle gilt nicht für den Verdacht (Z 4) und nicht für Zweifel an den Identifikationsdaten (Z 5); die
  lösen die Pflichten bei jedem Betrag aus (`verdacht_ohne_schwelle`).
* **Mehr Betrag löst nie weniger aus (`gelegentlich_mono`):** Ist der Betrag einer gelegentlichen Transaktion höher, entsteht ein
  Anlass nicht seltener.
* **Sparbuch gilt stets als Geschäftsbeziehung (`spareinlage_ist_geschaeftsbeziehung`):** Beim Eröffnen eines Sparbuchs gilt § 5 Z 1
  immer, ohne Schwelle; Ein- und Auszahlungen auf ein Sparbuch lösen ab 15 000 Euro die Pflichten erneut aus
  (`spareinlage_schwelle`).
* **Identifizierung (`persoenlich_nur_lichtbildausweis`, `fernkontakt_verfahren`):** Bei persönlichem Kontakt genügt nur die persönliche
  Vorlage eines amtlichen Lichtbildausweises; ohne persönlichen Kontakt kommen die vier Sicherungsmaßnahmen des § 6 Abs 4 in Betracht,
  zwei davon nur mit Zusatzbedingungen.
* **Keine Geschäftsbeziehung ohne Identifizierung (`ohne_identifizierung_nie_freigegeben`):** Ohne abgeschlossene Identifizierung ist der Beginn der
  Geschäftsbeziehung nie ohne Einschränkung zulässig; es bleiben die Kontoeröffnung mit gesperrten Transaktionen (Abs 3) und der nachgezogene
  Abschluss bei geringem Risiko (Abs 2).
* **Risikoklassen (`erhoehtes_risiko_verstaerkt`, `gering_nur_ohne_gegenhinweis`):** Ein erhöhtes Risiko verlangt verstärkte Sorgfaltspflichten, ein
  geringes Risiko lässt vereinfachte zu, aber nur, wenn die vorliegenden Informationen nicht auf ein möglicherweise höheres Risiko schließen lassen.
* **Aufbewahrung zehn Jahre (`beispiel_aufbewahrung`):** Die Unterlagen sind zehn Jahre nach Ende der Geschäftsbeziehung aufzubewahren; endet sie am
  31. Dezember 2026, bis 31. Dezember 2036 (im Modell), dann zu löschen, außer ein Verfahren ist anhängig und dem Verpflichteten bekannt.

* **Ausgewiesen:** `unter_schwelle_kein_anlass`, `an_schwelle_anlass`, `verdacht_ohne_schwelle`, `spareinlage_ist_geschaeftsbeziehung`, `persoenlich_nur_lichtbildausweis`,
  `ohne_identifizierung_nie_freigegeben`, `erhoehtes_risiko_verstaerkt`, `gering_nur_ohne_gegenhinweis` und `einstufung_fehlt` entfalten die Definitionen
  (`anlaesse`, `pruefung`, `geschaeftsbeginn`, `stufe`); die Aussage steckt in der Übersetzung des Wortlauts. `gelegentlich_mono` ist der einzige Satz über eine Eigenschaft der Schwelle.

**Annahmen:** Beträge sind Euro in Cent. Die Summe verbundener Vorgänge bildet der Aufrufer (`verbundeneSummeCent`); wann eine Verbindung
„offenkundig“ ist, bleibt offen. Die zehn Jahre enden am Tag gleicher Zahl nach `Grundlagen.Datum.plusJahre` (Klemmregel); das FM-GwG ordnet keine
Fristregel an (Lesart, keine Rechtsprechung gefunden). Als „persönlicher Kontakt“ gilt, wenn der Kunde dem Verpflichteten (oder einem Beauftragten) leibhaftig
gegenübertritt; Randfälle (Vertreter, Boten) sind nicht modelliert.

## Nicht modelliert

* Die Identifizierung juristischer Personen (§ 6 Abs 2 Z 2), des wirtschaftlichen Eigentümers und des Treugebers (§ 6 Abs 1 Z 2, 5, Abs 3,
  siehe `WiEReG.Eigentuemer`), die Informationen zu Zweck und Herkunft der Mittel (Z 3, 4), die Überwachung (Z 6, 7), die Vertreter und die
  Fälle der Dritten (§ 13).
* Die Risikoanalyse selbst (§ 4, Anlagen I bis III), die Fälle verstärkter Sorgfalt in § 9a bis § 12 (politisch exponierte Personen,
  Drittländer, Korrespondenzbankbeziehungen), die FMA-Verordnungen zur Online-Identifikation (§ 6 Abs 4 letzter Satz), der Geldtransfer-Begriff nach
  der Verordnung (EU) 2023/1113 (nur die Schwelle von 1 000 Euro), die Strafen (§§ 34, 35).
* Die Meldepflicht und das Durchführungsverbot (siehe `FMGwG.Meldung`) und die Sorgfaltspflichten bei Lebensversicherungen und Trusts (§ 7 Abs 4, 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FMGwG.Sorgfaltspflichten

open Grundlagen
open Grundlagen.Datum

/-- Schwelle für gelegentliche Transaktionen und Spareinlagen nach § 5 Z 2 lit a und Z 3 FM-GwG: 15 000 Euro, in Cent. -/
def schwelleCent : Nat := 1500000

/-- Schwelle für Geldtransfers nach § 5 Z 2 lit b FM-GwG: mehr als 1 000 Euro (also ab 1 000,01 Euro), in Cent. -/
def geldtransferGrenzeCent : Nat := 100000

/-- Der Vorgang, bei dem sich die Frage der Sorgfaltspflichten stellt. -/
inductive Vorgang where
  /-- § 5 Z 1: Begründung einer Geschäftsbeziehung; `spareinlage` bei einem Spareinlagengeschäft nach § 31 Abs 1 BWG
      oder einem Geschäft nach § 12 Depotgesetz (gilt stets als Geschäftsbeziehung). -/
  | geschaeftsbeziehung (spareinlage : Bool)
  /-- § 5 Z 2 lit a: gelegentliche Transaktion mit dem Betrag in Cent (bei mehreren verbundenen Vorgängen die Summe). -/
  | gelegentlicheTransaktion (betragCent : Nat)
  /-- § 5 Z 2 lit b: Geldtransfer im Sinne des Art 3 Z 9 der Verordnung (EU) 2023/1113 mit dem Betrag in Cent. -/
  | geldtransfer (betragCent : Nat)
  /-- § 5 Z 3: Einzahlung auf eine Spareinlage mit dem Betrag in Cent. -/
  | einzahlungSpareinlage (betragCent : Nat)
  /-- § 5 Z 3: Auszahlung von einer Spareinlage mit dem Betrag in Cent. -/
  | auszahlungSpareinlage (betragCent : Nat)
  deriving DecidableEq, Repr

/-- Die Anlässe des § 5 FM-GwG. -/
inductive Anlass where
  /-- Z 1. -/
  | begruendungGeschaeftsbeziehung
  /-- Z 2 lit a. -/
  | gelegentlicheTransaktionAbSchwelle
  /-- Z 2 lit b. -/
  | geldtransferUeber1000Euro
  /-- Z 3. -/
  | spareinlageAbSchwelle
  /-- Z 4. -/
  | verdacht
  /-- Z 5. -/
  | zweifelIdentifikationsdaten
  deriving DecidableEq, Repr

/-- Die Anlässe, die bei einem Vorgang vorliegen (§ 5 Z 1 bis 5 FM-GwG). `verdacht`: Verdacht oder berechtigter Grund zur
    Annahme nach Z 4; `zweifel`: Zweifel an der Echtheit oder Angemessenheit früherer Kundenidentifikationsdaten (Z 5). Eine leere
    Liste heißt: Der Vorgang löst nach § 5 keine Sorgfaltspflichten aus (die Aufzählung ist abschließend gemeint, aber das Modell
    prüft nur die Fälle des § 5). -/
def anlaesse (v : Vorgang) (verdacht zweifel : Bool) : List Anlass :=
  (match v with
    | .geschaeftsbeziehung _ => [Anlass.begruendungGeschaeftsbeziehung]
    | .gelegentlicheTransaktion b => if schwelleCent ≤ b then [Anlass.gelegentlicheTransaktionAbSchwelle] else []
    | .geldtransfer b => if geldtransferGrenzeCent < b then [Anlass.geldtransferUeber1000Euro] else []
    | .einzahlungSpareinlage b => if schwelleCent ≤ b then [Anlass.spareinlageAbSchwelle] else []
    | .auszahlungSpareinlage b => if schwelleCent ≤ b then [Anlass.spareinlageAbSchwelle] else []) ++
  (if verdacht then [Anlass.verdacht] else []) ++
  (if zweifel then [Anlass.zweifelIdentifikationsdaten] else [])

/-- Sind Sorgfaltspflichten anzuwenden (§ 5)? Ja, wenn mindestens ein Anlass vorliegt. -/
def sorgfaltspflichtenAnzuwenden (v : Vorgang) (verdacht zweifel : Bool) : Bool :=
  !(anlaesse v verdacht zweifel).isEmpty

/-- Die Summe verbundener Vorgänge (§ 5 Z 2 lit a: „in mehreren Vorgängen, zwischen denen eine Verbindung offenkundig gegeben
    ist“), in Cent. -/
def verbundeneSummeCent (betraege : List Nat) : Nat := betraege.foldl (· + ·) 0

/-! ## Identifizierung (§ 6 Abs 2 und 4) -/

/-- Verfahren zur Überprüfung der Identität einer natürlichen Person (§ 6 Abs 2 Z 1, Abs 4 Z 1 bis 4 FM-GwG). -/
inductive Verfahren where
  /-- § 6 Abs 2 Z 1: persönliche Vorlage eines amtlichen Lichtbildausweises. -/
  | persoenlicheVorlage
  /-- § 6 Abs 4 Z 1: Online-Identifikation (videogestützt). -/
  | onlineIdentifikation
  /-- § 6 Abs 4 Z 2: elektronischer Ausweis. -/
  | elektronischerAusweis
  /-- § 6 Abs 4 Z 3: qualifizierte elektronische Signatur oder eingeschriebene Postzustellung. -/
  | signaturOderEinschreiben
  /-- § 6 Abs 4 Z 4: erste Zahlung über ein Konto des Kunden bei einem Kreditinstitut. -/
  | ersteZahlungUeberKonto
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Verfahrens. Ehrlicher Ergebnistyp: Zwei Verfahren sind nur mit Zusatzbedingungen zulässig, die das
    Modell nicht prüft. -/
inductive Zulaessigkeit where
  /-- Das Verfahren ist nach dem Wortlaut zulässig. -/
  | zulaessig
  /-- Das Verfahren ist nur zulässig, wenn zusätzliche Bedingungen des § 6 Abs 4 Z 3 oder Z 4 erfüllt sind. -/
  | zulaessigMitZusatzbedingungen
  /-- Das Verfahren ist nicht zulässig. -/
  | nichtZulaessig
  deriving DecidableEq, Repr

/-- Zulässigkeit eines Verfahrens zur Identitätsprüfung einer natürlichen Person: Bei persönlichem Kontakt nur die persönliche
    Vorlage (§ 6 Abs 2 Z 1); ohne persönlichen Kontakt außerdem die Sicherungsmaßnahmen des Abs 4 (Z 3 und Z 4 mit
    Zusatzbedingungen). -/
def pruefung (persoenlicherKontakt : Bool) : Verfahren → Zulaessigkeit
  | .persoenlicheVorlage => .zulaessig
  | .onlineIdentifikation => if persoenlicherKontakt then .nichtZulaessig else .zulaessig
  | .elektronischerAusweis => if persoenlicherKontakt then .nichtZulaessig else .zulaessig
  | .signaturOderEinschreiben => if persoenlicherKontakt then .nichtZulaessig else .zulaessigMitZusatzbedingungen
  | .ersteZahlungUeberKonto => if persoenlicherKontakt then .nichtZulaessig else .zulaessigMitZusatzbedingungen

/-! ## Zeitpunkt (§ 7 Abs 1 bis 3) -/

/-- Wann darf die Geschäftsbeziehung beginnen? Ehrlicher Ergebnistyp: Neben „zulässig“ und „nicht zulässig“ gibt es zwei Ausnahmen. -/
inductive Geschaeftsbeginn where
  /-- Die Identität ist vor Beginn festgestellt und überprüft (§ 7 Abs 1): uneingeschränkt zulässig. -/
  | zulaessig
  /-- § 7 Abs 3: Kontoeröffnung zulässig, Transaktionen erst nach Erfüllung der Sorgfaltspflichten (§ 6 Abs 1 Z 1 bis 5). -/
  | kontoeroeffnungMitSperre
  /-- § 7 Abs 2: Überprüfung erst während der Begründung, so bald wie möglich nach dem ersten Kontakt abzuschließen. -/
  | ueberpruefungNachgezogen
  /-- Weder Identifizierung noch eine Ausnahme: nicht zulässig. -/
  | nichtZulaessig
  deriving DecidableEq, Repr

/-- Der Beginn der Geschäftsbeziehung nach § 7 Abs 1 bis 3 FM-GwG. `identifiziert`: Identität vor Begründung festgestellt und
    überprüft; `kontoMitSperre`: Bankkonto mit ausreichender Sperre aller Transaktionen bis zur Erfüllung der Sorgfaltspflichten;
    `notwendigUndGeringesRisiko`: Abs 2 (notwendig, um den normalen Geschäftsablauf nicht zu unterbrechen, und geringes Risiko). -/
def geschaeftsbeginn (identifiziert kontoMitSperre notwendigUndGeringesRisiko : Bool) : Geschaeftsbeginn :=
  if identifiziert then .zulaessig
  else if kontoMitSperre then .kontoeroeffnungMitSperre
  else if notwendigUndGeringesRisiko then .ueberpruefungNachgezogen
  else .nichtZulaessig

/-! ## Risikoklassen (§ 6 Abs 5, §§ 8, 9) -/

/-- Die Risikoklasse eines Kunden als Ergebnis der Bewertung nach § 6 Abs 5 (Wertung des Verpflichteten, Parameter). -/
inductive Risiko where
  /-- Geringes Risiko (§ 8 Abs 1). -/
  | gering
  /-- Mittleres Risiko (Normalfall). -/
  | mittel
  /-- Erhöhtes Risiko (§ 9 Abs 1). -/
  | erhoeht
  deriving DecidableEq, Repr

/-- Die Sorgfaltsstufe, die der Verpflichtete anzuwenden hat oder anwenden darf. -/
inductive Stufe where
  /-- Vereinfachte Sorgfaltspflichten sind möglich (§ 8 Abs 1: „kann“). -/
  | vereinfachtMoeglich
  /-- Die allgemeinen Sorgfaltspflichten des § 6. -/
  | normal
  /-- Verstärkte Sorgfaltspflichten sind anzuwenden (§ 9 Abs 1: „hat“). -/
  | verstaerktPflicht
  /-- Der Kunde wurde nicht in eine Risikoklasse eingestuft: Die Pflicht des § 6 Abs 5 Satz 3 ist nicht erfüllt. -/
  | einstufungFehlt
  deriving DecidableEq, Repr

/-- Sorgfaltsstufe: Erhöhtes Risiko verlangt verstärkte Sorgfalt (§ 9 Abs 1); bei geringem Risiko sind vereinfachte Sorgfaltspflichten nur
    möglich, wenn die vorliegenden Informationen nicht darauf schließen lassen, dass das Risiko möglicherweise nicht gering ist
    (§ 8 Abs 2 Satz 2); ohne Einstufung gilt § 6 Abs 5 Satz 3 als verletzt (`einstufungFehlt`). -/
def stufe (r : Option Risiko) (informationenSprechenGegenGering : Bool) : Stufe :=
  match r with
  | none => .einstufungFehlt
  | some .erhoeht => .verstaerktPflicht
  | some .mittel => .normal
  | some .gering => if informationenSprechenGegenGering then .normal else .vereinfachtMoeglich

/-! ## Aufbewahrung (§ 21) -/

/-- Der letzte Tag der Aufbewahrung nach § 21 Abs 1: zehn Jahre nach Beendigung der Geschäftsbeziehung oder nach dem Zeitpunkt der
    gelegentlichen Transaktion (Fristende am Tag gleicher Zahl, Annahme). -/
def aufbewahrungBis (ende : Datum) : Datum := Datum.plusJahre ende 10

/-- Was gilt für die Daten am Tag `heute`? -/
inductive Datenlage where
  /-- Die Aufbewahrungsfrist läuft noch (§ 21 Abs 1). -/
  | aufbewahren
  /-- Die Frist ist abgelaufen, es ist zu löschen (§ 21 Abs 2 Satz 1), soweit nicht ein anderes Bundesgesetz länger verlangt. -/
  | loeschen
  /-- Die Frist ist abgelaufen, aber ein Verfahren nach § 165 oder §§ 278a bis 278e StGB ist anhängig und dem Verpflichteten
      nachweislich bekannt: keine Löschung (§ 21 Abs 2 Satz 2). -/
  | nichtLoeschenVerfahren
  deriving DecidableEq, Repr

/-- Die Datenlage nach § 21 Abs 1 und 2 FM-GwG am Tag `heute`. -/
def datenlage (ende heute : Datum) (verfahrenAnhaengigUndBekannt : Bool) : Datenlage :=
  if Datum.le heute (aufbewahrungBis ende) then .aufbewahren
  else if verfahrenAnhaengigUndBekannt then .nichtLoeschenVerfahren
  else .loeschen

/-! ## Sätze zum Anlass (§ 5) -/

/-- Eine gelegentliche Transaktion unter 15 000 Euro löst ohne Verdacht und ohne Zweifel keine Sorgfaltspflichten aus. -/
theorem unter_schwelle_kein_anlass (b : Nat) (h : b < 1500000) :
    anlaesse (.gelegentlicheTransaktion b) false false = [] := by
  have h' : ¬ (1500000 ≤ b) := by omega
  simp [anlaesse, schwelleCent, h']

/-- Ab 15 000 Euro löst eine gelegentliche Transaktion die Sorgfaltspflichten aus. -/
theorem an_schwelle_anlass (b : Nat) (h : 1500000 ≤ b) :
    sorgfaltspflichtenAnzuwenden (.gelegentlicheTransaktion b) false false = true := by
  simp [sorgfaltspflichtenAnzuwenden, anlaesse, schwelleCent, h]

/-- Der Verdacht löst die Sorgfaltspflichten bei jedem Betrag aus (§ 5 Z 4), auch unter der Schwelle. -/
theorem verdacht_ohne_schwelle (b : Nat) :
    sorgfaltspflichtenAnzuwenden (.gelegentlicheTransaktion b) true false = true := by
  simp [sorgfaltspflichtenAnzuwenden, anlaesse]

/-- Mehr Betrag löst nie weniger aus: Löst eine gelegentliche Transaktion mit Betrag `a` die Pflichten aus, dann auch jede mit
    einem Betrag `b ≥ a`. -/
theorem gelegentlich_mono (a b : Nat) (h : a ≤ b) (v z : Bool)
    (ha : sorgfaltspflichtenAnzuwenden (.gelegentlicheTransaktion a) v z = true) :
    sorgfaltspflichtenAnzuwenden (.gelegentlicheTransaktion b) v z = true := by
  cases v <;> cases z <;> simp [sorgfaltspflichtenAnzuwenden, anlaesse, schwelleCent] at ha ⊢
  by_cases h1 : 1500000 ≤ a
  · have h2 : 1500000 ≤ b := Nat.le_trans h1 h
    simp [h2]
  · simp [h1] at ha

/-- Ein Spareinlagengeschäft gilt stets als Geschäftsbeziehung, auch mit kleinem Betrag (§ 5 Z 1). -/
theorem spareinlage_ist_geschaeftsbeziehung (verdacht zweifel : Bool) :
    Anlass.begruendungGeschaeftsbeziehung ∈ anlaesse (.geschaeftsbeziehung true) verdacht zweifel := by
  cases verdacht <;> cases zweifel <;> simp [anlaesse]

/-- Einzahlung oder Auszahlung auf ein Sparbuch löst erst ab 15 000 Euro aus (§ 5 Z 3): 14 999,99 Euro nicht, 15 000 Euro ja. -/
theorem spareinlage_schwelle :
    anlaesse (.einzahlungSpareinlage 1499999) false false = [] ∧
    anlaesse (.einzahlungSpareinlage 1500000) false false = [Anlass.spareinlageAbSchwelle] ∧
    anlaesse (.auszahlungSpareinlage 1500000) false false = [Anlass.spareinlageAbSchwelle] := by
  decide

/-- Drei verbundene Überweisungen zu je 5 000 Euro sind zusammen 15 000 Euro und lösen die Pflichten aus, einzeln gerechnet
    keine davon. -/
theorem beispiel_verbundene_vorgaenge :
    verbundeneSummeCent [500000, 500000, 500000] = 1500000 ∧
    anlaesse (.gelegentlicheTransaktion 500000) false false = [] ∧
    sorgfaltspflichtenAnzuwenden (.gelegentlicheTransaktion (verbundeneSummeCent [500000, 500000, 500000])) false false = true := by
  decide

/-- Geldtransfer: 1 000 Euro lösen nicht aus, 1 000,01 Euro schon („von mehr als 1 000 Euro“). -/
theorem geldtransfer_grenze :
    anlaesse (.geldtransfer 100000) false false = [] ∧
    anlaesse (.geldtransfer 100001) false false = [Anlass.geldtransferUeber1000Euro] := by
  decide

/-- Zweifel an den Identifikationsdaten und Verdacht zugleich: beide Anlässe stehen in der Liste (Z 4 und Z 5). -/
theorem beispiel_zweifel_und_verdacht :
    anlaesse (.gelegentlicheTransaktion 100) true true = [Anlass.verdacht, Anlass.zweifelIdentifikationsdaten] := by
  decide

/-! ## Sätze zur Identifizierung -/

/-- Bei persönlichem Kontakt ist nur die persönliche Vorlage des amtlichen Lichtbildausweises zulässig (§ 6 Abs 2 Z 1). -/
theorem persoenlich_nur_lichtbildausweis (v : Verfahren) :
    pruefung true v = .zulaessig ↔ v = .persoenlicheVorlage := by
  cases v <;> simp [pruefung]

/-- Ohne persönlichen Kontakt kommen alle fünf Verfahren in Betracht, zwei nur mit Zusatzbedingungen. -/
theorem fernkontakt_verfahren :
    pruefung false .persoenlicheVorlage = .zulaessig ∧
    pruefung false .onlineIdentifikation = .zulaessig ∧
    pruefung false .elektronischerAusweis = .zulaessig ∧
    pruefung false .signaturOderEinschreiben = .zulaessigMitZusatzbedingungen ∧
    pruefung false .ersteZahlungUeberKonto = .zulaessigMitZusatzbedingungen := by
  decide

/-- Jeder Ausgang der Prüfung kommt vor: zulässig, zulässig mit Zusatzbedingungen, nicht zulässig. -/
theorem beispiel_pruefung_ausgaenge :
    pruefung true .persoenlicheVorlage = .zulaessig ∧
    pruefung false .signaturOderEinschreiben = .zulaessigMitZusatzbedingungen ∧
    pruefung true .onlineIdentifikation = .nichtZulaessig := by
  decide

/-! ## Sätze zum Zeitpunkt -/

/-- Ohne abgeschlossene Identifizierung ist der Beginn der Geschäftsbeziehung nie uneingeschränkt zulässig. -/
theorem ohne_identifizierung_nie_freigegeben (k n : Bool) : geschaeftsbeginn false k n ≠ .zulaessig := by
  cases k <;> cases n <;> simp [geschaeftsbeginn]

/-- Jeder Ausgang kommt vor. -/
theorem beispiel_geschaeftsbeginn :
    geschaeftsbeginn true false false = .zulaessig ∧
    geschaeftsbeginn false true false = .kontoeroeffnungMitSperre ∧
    geschaeftsbeginn false false true = .ueberpruefungNachgezogen ∧
    geschaeftsbeginn false false false = .nichtZulaessig := by
  decide

/-! ## Sätze zu den Risikoklassen -/

/-- Ein erhöhtes Risiko verlangt verstärkte Sorgfaltspflichten (§ 9 Abs 1), unabhängig von weiteren Hinweisen; ausgewiesen: Der Satz entfaltet `stufe`. -/
theorem erhoehtes_risiko_verstaerkt (b : Bool) : stufe (some .erhoeht) b = .verstaerktPflicht := rfl

/-- Vereinfachte Sorgfaltspflichten sind nur bei geringem Risiko möglich und nur ohne Gegenhinweis (§ 8 Abs 2 Satz 2). -/
theorem gering_nur_ohne_gegenhinweis (r : Option Risiko) (b : Bool) :
    stufe r b = .vereinfachtMoeglich ↔ (r = some .gering ∧ b = false) := by
  cases r with
  | none => simp [stufe]
  | some r => cases r <;> cases b <;> simp [stufe]

/-- Fehlt die Einstufung, ist das ein eigener Ausgang und nie „normal“ oder „vereinfacht“ (§ 6 Abs 5 Satz 3); ausgewiesen: Der Satz entfaltet `stufe`. -/
theorem einstufung_fehlt (b : Bool) : stufe none b = .einstufungFehlt := rfl

/-- Jeder Ausgang kommt vor. -/
theorem beispiel_stufen :
    stufe (some .gering) false = .vereinfachtMoeglich ∧
    stufe (some .gering) true = .normal ∧
    stufe (some .mittel) false = .normal ∧
    stufe (some .erhoeht) false = .verstaerktPflicht ∧
    stufe none false = .einstufungFehlt := by
  decide

/-! ## Sätze zur Aufbewahrung -/

/-- Ende der Geschäftsbeziehung am 31. Dezember 2026: Aufbewahrung bis 31. Dezember 2036; am 31. Dezember 2036 noch aufbewahren, am
    1. Jänner 2037 löschen, außer ein Verfahren ist anhängig und bekannt. -/
theorem beispiel_aufbewahrung :
    aufbewahrungBis ⟨2026, 12, 31⟩ = ⟨2036, 12, 31⟩ ∧
    datenlage ⟨2026, 12, 31⟩ ⟨2036, 12, 31⟩ false = .aufbewahren ∧
    datenlage ⟨2026, 12, 31⟩ ⟨2037, 1, 1⟩ false = .loeschen ∧
    datenlage ⟨2026, 12, 31⟩ ⟨2037, 1, 1⟩ true = .nichtLoeschenVerfahren := by
  decide

/-- Ein anhängiges Verfahren ändert nichts, solange die Frist läuft. -/
theorem verfahren_aendert_fristlauf_nicht (e h : Datum) (hl : Datum.le h (aufbewahrungBis e) = true) (v : Bool) :
    datenlage e h v = .aufbewahren := by
  unfold datenlage
  simp [hl]

end AustrianLawLean.FMGwG.Sorgfaltspflichten

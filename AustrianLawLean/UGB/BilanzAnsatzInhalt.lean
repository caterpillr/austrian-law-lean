import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bilanzierungsverbote, Inhalt der Bilanz und der Gewinn- und Verlustrechnung (§§ 197 bis 200 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 197 (`NOR12021922`), § 198 (`NOR40258759`), § 199 (`NOR12038623`), § 200 (`NOR12021924`), § 908 Abs 11 (`NOR40275592`).

Künftige Fassung (Geschäftsjahre nach dem 31. Dezember 2026): § 198 `NOR40275557` ohne Abs 7, BGBl. I Nr. 6/2026.

Zitate:
* **§ 197 UGB:**
  * § 197 Abs 1: „Aufwendungen für die Gründung des Unternehmens und für die Beschaffung des Eigenkapitals dürfen nicht als Aktivposten in die Bilanz eingestellt werden.“
  * § 197 Abs 2: „Für immaterielle Gegenstände des Anlagevermögens, die nicht entgeltlich erworben wurden, darf ein Aktivposten nicht angesetzt werden.“
* **§ 198 UGB:**
  * § 198 Abs 1: „In der Bilanz sind das Anlage- und das Umlaufvermögen, das Eigenkapital, die Rückstellungen, die Verbindlichkeiten sowie die Rechnungsabgrenzungsposten gesondert auszuweisen und unter Bedachtnahme auf die Grundsätze des § 195 aufzugliedern.“
  * § 198 Abs 2 Satz 1: „Als Anlagevermögen sind die Gegenstände auszuweisen, die bestimmt sind, dauernd dem Geschäftsbetrieb zu dienen.“
  * § 198 Abs 4: „Als Umlaufvermögen sind die Gegenstände auszuweisen, die nicht bestimmt sind, dauernd dem Geschäftsbetrieb zu dienen.“
  * § 198 Abs 5: „Als Rechnungsabgrenzungsposten sind auf der Aktivseite Ausgaben vor dem Abschlußstichtag auszuweisen, soweit sie Aufwand für eine bestimmte Zeit nach diesem Tag sind.“
  * § 198 Abs 6: „Als Rechnungsabgrenzungsposten sind auf der Passivseite Einnahmen vor dem Abschlußstichtag auszuweisen, soweit sie Ertrag für eine bestimmte Zeit nach diesem Tag sind.“
  * § 198 Abs 7 Satz 1: „Ist der Rückzahlungsbetrag einer Verbindlichkeit zum Zeitpunkt ihrer Begründung höher als der Ausgabebetrag, so ist der Unterschiedsbetrag in den Rechnungsabgrenzungsposten auf der Aktivseite aufzunehmen und gesondert auszuweisen.“
  * § 198 Abs 7 Satz 2: „Der eingesetzte Betrag ist durch planmäßige jährliche Abschreibung zu tilgen.“
  * § 908 Abs 11 Satz 1: „§ 198 Abs. 7 tritt mit Ablauf des 31. Dezember 2026 außer Kraft und ist auf Jahresabschlüsse für Geschäftsjahre nicht mehr anzuwenden, die nach dem 31. Dezember 2026 beginnen.“
  * § 198 Abs 8 Satz 1: „Für Rückstellungen gilt folgendes:“
  * § 198 Abs 8 Z 1: „Rückstellungen sind für ungewisse Verbindlichkeiten und für drohende Verluste aus schwebenden Geschäften zu bilden, die am Abschlußstichtag wahrscheinlich oder sicher, aber hinsichtlich ihrer Höhe oder des Zeitpunkts ihres Eintritts unbestimmt sind.“
  * § 198 Abs 8 Z 2 Satz 1: „Rückstellungen dürfen außerdem für ihrer Eigenart nach genau umschriebene, dem Geschäftsjahr oder einem früheren Geschäftsjahr zuzuordnende Aufwendungen gebildet werden, die am Abschlußstichtag wahrscheinlich oder sicher, aber hinsichtlich ihrer Höhe oder des Zeitpunkts ihres Eintritts unbestimmt sind.“
  * § 198 Abs 8 Z 2 Satz 2: „Derartige Rückstellungen sind zu bilden, soweit dies den Grundsätzen ordnungsmäßiger Buchführung entspricht.“
  * § 198 Abs 8 Z 3 Satz 1: „Andere Rückstellungen als die gesetzlich vorgesehenen dürfen nicht gebildet werden.“
  * § 198 Abs 8 Z 3 Satz 2: „Eine Verpflichtung zur Rückstellungsbildung besteht nicht, soweit es sich um nicht wesentliche Beträge handelt.“
  * § 198 Abs 8 Z 4 Satz 1: „Rückstellungen sind insbesondere zu bilden für“
  * § 198 Abs 8 Z 4 lit a: „Anwartschaften auf Abfertigungen,“
  * § 198 Abs 8 Z 4 lit b: „laufende Pensionen und Anwartschaften auf Pensionen,“
  * § 198 Abs 8 Z 4 lit c: „Kulanzen, nicht konsumierten Urlaub, Jubiläumsgelder, Heimfallasten und Produkthaftungsrisken,“
  * § 198 Abs 8 Z 4 lit d: „auf Gesetz oder Verordnung beruhende Verpflichtungen zur Rücknahme und Verwertung von Erzeugnissen.“
  * § 198 Abs 9 Satz 1: „Bestehen zwischen den unternehmensrechtlichen und den steuerrechtlichen Wertansätzen von Vermögensgegenständen, Rückstellungen, Verbindlichkeiten und Rechnungsabgrenzungsposten Differenzen, die sich in späteren Geschäftsjahren voraussichtlich abbauen, so ist bei einer sich daraus insgesamt ergebenden Steuerbelastung diese als Rückstellung für passive latente Steuern in der Bilanz anzusetzen.“
  * § 198 Abs 9 Satz 2: „Sollte sich eine Steuerentlastung ergeben, so haben mittelgroße und große Gesellschaften im Sinn des § 189 Abs. 1 Z 1 und 2 lit. a diese als aktive latente Steuern (§ 224 Abs. 2 D) in der Bilanz anzusetzen; kleine Gesellschaften im Sinn des § 189 Abs. 1 Z 1 und 2 dürfen dies nur tun, soweit sie die unverrechneten Be- und Entlastungen im Anhang aufschlüsseln.“
  * § 198 Abs 9 Satz 3: „Für künftige steuerliche Ansprüche aus steuerlichen Verlustvorträgen können aktive latente Steuern in dem Ausmaß angesetzt werden, in dem ausreichende passive latente Steuern vorhanden sind oder soweit überzeugende substantielle Hinweise vorliegen, dass ein ausreichendes zu versteuerndes Ergebnis in Zukunft zur Verfügung stehen wird; diesfalls sind in die Angabe nach § 238 Abs. 1 Z 3 auch die substantiellen Hinweise, die den Ansatz rechtfertigen, aufzunehmen.“
  * § 198 Abs 10 Satz 1: „Die Bewertung der Differenzen nach Abs. 9 ergibt sich aus der Höhe der voraussichtlichen Steuerbe- und -entlastung nachfolgender Geschäftsjahre; der Betrag ist nicht abzuzinsen.“
  * § 198 Abs 10 Satz 2: „Eine Saldierung aktiver latenter Steuern mit passiven latenten Steuern ist nicht vorzunehmen, soweit eine Aufrechnung der tatsächlichen Steuererstattungsansprüche mit den tatsächlichen Steuerschulden rechtlich nicht möglich ist.“
  * § 198 Abs 10 Satz 3: „Latente Steuern sind nicht zu berücksichtigen, soweit sie entstehen“
  * § 198 Abs 10 Z 1: „aus dem erstmaligen Ansatz eines Geschäfts(Firmen)werts; oder“
  * § 198 Abs 10 Z 2 Satz 1: „aus dem erstmaligen Ansatz eines Vermögenswerts oder einer Schuld bei einem Geschäftsvorfall, der“
  * § 198 Abs 10 Z 2 lit a: „keine Umgründung im Sinn des § 202 Abs. 2 oder Übernahme im Sinn des § 203 Abs. 5 ist, und“
  * § 198 Abs 10 Z 2 lit b: „zum Zeitpunkt des Geschäftsvorfalls weder das bilanzielle Ergebnis vor Steuern noch das zu versteuernde Ergebnis (den steuerlichen Verlust) beeinflusst;“
  * § 198 Abs 10 Z 3: „in Verbindung mit Anteilen an Tochterunternehmen, assoziierten Unternehmen oder Gemeinschaftsunternehmen im Sinn des § 262 Abs. 1, wenn das Mutterunternehmen in der Lage ist, den zeitlichen Verlauf der Auflösung der temporären Differenzen zu steuern, und es wahrscheinlich ist, dass sich die temporäre Differenz in absehbarer Zeit nicht auflösen wird,“
  * § 198 Abs 10 Z 4 Satz 1: „aus der Anwendung folgender Gesetze:“
  * § 198 Abs 10 Z 4 lit a: „des Mindestbesteuerungsgesetzes – MinBestG, BGBl. I Nr. 187/2023 oder“
  * § 198 Abs 10 Z 4 lit b: „eines ausländischen Steuergesetzes, das der Umsetzung der Richtlinie (EU) 2022/2523 des Rates vom 15. Dezember 2022 zur Gewährleistung einer globalen Mindestbesteuerung für multinationale Unternehmensgruppen und große inländische Gruppen in der Union, ABl. Nr. L 328 vom 22.12.2022, S. 1, berichtigt durch ABl. Nr. L 13 vom 16.1.2023, S. 9, oder der dieser Richtlinie zugrundeliegenden Mustervorschriften der Organisation für wirtschaftliche Zusammenarbeit und Entwicklung für eine globale Mindestbesteuerung dient.“
  * § 198 Abs 10 Schlussteil Satz 1: „Die ausgewiesenen Posten sind aufzulösen, soweit die Steuerbe- oder -entlastung eintritt oder mit ihr nicht mehr zu rechnen ist.“
  * § 198 Abs 10 Schlussteil Satz 2: „Der Aufwand oder Ertrag aus der Veränderung bilanzierter latenter Steuern ist in der Gewinn- und Verlustrechnung gesondert unter dem Posten … Steuern vom Einkommen und vom Ertrag … auszuweisen.“
* **§ 199 UGB:**
  * § 199: „Unter der Bilanz sind Verbindlichkeiten aus der Begebung und Übertragung von Wechseln, Bürgschaften, Garantien sowie sonstigen vertraglichen Haftungsverhältnissen, soweit sie nicht auf der Passivseite auszuweisen sind, zu vermerken, auch wenn ihnen gleichwertige Rückgriffsforderungen gegenüberstehen.“
* **§ 200 UGB:**
  * § 200 Satz 1: „In der Gewinn- und Verlustrechnung sind die Erträge und Aufwendungen unter Bedachtnahme auf die Grundsätze des § 195 aufzugliedern.“
  * § 200 Satz 2: „Der Jahresüberschuß (Jahresfehlbetrag) und der Bilanzgewinn (Bilanzverlust) sind gesondert auszuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 197 (0 Treffer), § 198 (2), § 199 (0), § 200 (0). Nicht abgefragt: VwGH und VfGH.

* **OGH RS0133203** (`ECLI:AT:OGH0002:2020:RS0133203`, 6 Ob 72/20m, 25. 6. 2020), zu § 198 Abs 8: »Künftige Prozesskosten zählen zu den ungewissen Verbindlichkeiten. Künftige Prozesskosten für ein am Bilanzstichtag noch nicht anhängiges Verfahren können grundsätzlich nicht rückgestellt werden, weil die Pflicht zur Kostentragung – mangels entsprechenden Kostenanspruchs – noch nicht rechtlich entstanden und ihr (künftiges) Entstehen nicht im abgelaufenen Geschäftsjahr wirtschaftlich verursacht ist, setzt doch eine wirtschaftliche Verursachung voraus, dass die wirtschaftlich wesentlichen Tatbestandsmerkmale für das Entstehen der Verbindlichkeit bereits am Bilanzstichtag erfüllt sind und das zivilrechtliche Entstehen der Schuld nur noch von wirtschaftlich unwesentlichen Tatbestandsmerkmalen abhängt.«
  Das Modell führt die künftigen Prozesskosten eines noch nicht anhängigen Verfahrens als eigene Art (`Verpflichtung.kuenftigeProzesskostenNichtAnhaengig`) mit dem Ausgang `nichtVorgesehen`; „grundsätzlich“ nennt keine Ausnahme, das Modell kennt keine (Lesart).
* **OGH RS0133204** (`ECLI:AT:OGH0002:2020:RS0133204`, 6 Ob 72/20m, 25. 6. 2020), zu § 198 Abs 8: »Unter Verbindlichkeiten im Sinn des § 198 Abs 8 UGB sind alle Dritten gegenüber möglicherweise bestehenden privatrechtlichen, öffentlich-rechtlichen oder faktischen Leistungspflichten zu verstehen, deren Ursache in Ereignissen der Vergangenheit (vor dem Bilanzstichtag) liegt und die zu einem künftigen Vermögensabfluss führen. Die Ungewissheit einer Verbindlichkeit kann sich auf das Bestehen der Verbindlichkeit, auf deren Höhe oder auf beides beziehen.«
  Das Modell verlangt für jede ungewisse Verbindlichkeit eine Ursache vor dem Bilanzstichtag (`Fall.ursacheVorStichtag`) und lässt die Ungewissheit sich auf Bestehen oder Höhe beziehen (`Fall.ungewiss`).

## Spannungen

### Aufwandsrückstellung: „dürfen“ und „sind zu bilden“
**Art:** Gerichte

**Wortlaut:** § 198 Abs 8 Z 2 UGB: Satz 1 „Rückstellungen dürfen außerdem für ihrer Eigenart nach genau umschriebene, dem Geschäftsjahr oder einem früheren Geschäftsjahr zuzuordnende Aufwendungen gebildet werden …“ und Satz 2 „Derartige Rückstellungen sind zu bilden, soweit dies den Grundsätzen ordnungsmäßiger Buchführung entspricht.“

**Rechtsprechung:** nicht abgefragt (keine Entscheidung zu Z 2 gelesen; die Treffer RS0133203 und RS0133204 betreffen Z 1).

**Modell:** Wahlrecht, wenn die Grundsätze ordnungsmäßiger Buchführung die Bildung nicht verlangen; Pflicht, wenn sie es tun; bei offener Wertung `offen`, außer bei nicht wesentlichem Betrag: dann bleibt das Wahlrecht (`rueckstellung_aufwand_gob`).

**Weitere Wortlautfragen:**
* § 198 Abs 8 Z 3 Satz 2: „soweit es sich um nicht wesentliche Beträge handelt“ entfällt die Pflicht; ob dann das Wahlrecht verbleibt oder die Bildung verboten ist, sagt der Text nicht; Satz 1 verbietet nur andere als die gesetzlich vorgesehenen. Das Modell lässt das Wahlrecht (`rueckstellung_unwesentlich_wahlrecht`).
* § 198 Abs 8 Z 4: „insbesondere zu bilden für“ ordnet die Pflicht für die genannten Arten an; das Modell setzt dafür dieselben Voraussetzungen (Z 1: wahrscheinlich oder sicher, Höhe oder Zeitpunkt unbestimmt) und die Wesentlichkeit (Z 3 Satz 2) voraus (Lesart).
* § 198 Abs 2 Satz 2 steht im RIS-Text als „(Anm.: Abs. 3 aufgehoben durch BGBl. I Nr. 140/2009)“: Der Satz zählt als Satz 2 des Abs 2, der Hinweis gehört zu Abs 3; das Modell behandelt ihn als Anmerkung, nicht als Norm.
* § 198 Abs 9 Satz 2 verweist für aktive latente Steuern auf „§ 224 Abs. 2 D“ (Bilanzgliederung), ohne dass dieser Verweis hier gelesen wäre.
* § 198 Abs 9 Satz 2: „mittelgroße und große Gesellschaften im Sinn des § 189 Abs. 1 Z 1 und 2 lit. a“ und „kleine Gesellschaften im Sinn des § 189 Abs. 1 Z 1 und 2“: Für andere Unternehmer sagt Satz 2 nichts; das Modell führt dafür `Ansatz.nichtGeregelt`.

## Befunde

* **Bilanzierungsverbote (`aktivierung_verboten`):** § 197 Abs 1 und 2: Gründungs- und Eigenkapitalbeschaffungsaufwand und unentgeltlich erworbene immaterielle Anlagegüter dürfen nicht aktiviert werden; für alles andere sagt § 197 nichts (`none`).
* **Gesonderter Ausweis (`bilanzgruppen_gesondert`):** § 198 Abs 1.
* **Anlage oder Umlauf (`anlage_umlauf_gegenseitig`):** Abs 2 und Abs 4 sind Gegenstücke: Was nicht bestimmt ist, dauernd dem Geschäftsbetrieb zu dienen, ist Umlaufvermögen.
* **Rechnungsabgrenzung (`rap_beidseitig`):** Abs 5 und Abs 6, nur soweit der Aufwand oder Ertrag eine bestimmte Zeit nach dem Stichtag betrifft.
* **Disagio (`disagio_tilgung`, `disagio_ab_2027_nicht_mehr`):** Abs 7: Unterschiedsbetrag aktivieren, planmäßig jährlich tilgen, für Geschäftsjahre, die bis 31. Dezember 2026 beginnen. Danach steht der Unterschiedsbetrag nicht mehr im Abgrenzungsposten, sondern wirkt im Erfüllungsbetrag der Verbindlichkeit (`PassivpostenWertansaetze.aufwandUeberLaufzeit`); Verbindlichkeiten aus früheren Abschlüssen dürfen nach altem Recht weitergeführt werden (§ 908 Abs 11 Satz 3).
* **Rückstellungen (`rueckstellung_pflicht`, `rueckstellung_aufwand_gob`, `rueckstellung_unwesentlich_wahlrecht`, `rueckstellung_nicht_vorgesehen`, `rueckstellung_prozesskosten`):** Abs 8.
* **Latente Steuern (`latent_passiv_pflicht`, `latent_aktiv_je_groesse`, `latent_verlustvortrag`, `latent_ausnahmen`, `latent_aufloesung`):** Abs 9 und Abs 10.
* **Haftungsverhältnisse (`haftung_vermerk`, `haftung_rueckgriff_unerheblich`):** § 199.
* **Gewinn- und Verlustrechnung (`guv_gesondert`):** § 200.

**Annahmen:** Beträge in ganzen Cent, Steuersätze in Promille. Die Wertungen (Wesentlichkeit, Wahrscheinlichkeit, Grundsätze ordnungsmäßiger Buchführung, überzeugende Hinweise) sind Eingaben ohne Voreinstellung. Die Größenklassen kommen aus `Rechnungslegung.Klasse`; „kleine Gesellschaften“ schließt die Kleinstkapitalgesellschaften ein (§ 221 Abs 1a: Kleinstkapitalgesellschaften sind kleine Kapitalgesellschaften).

## Nicht modelliert

* Eine `W`-Sicht (nur die Wertung statt des Grundes) für die Ergebnistypen `Rueckstellung` und `Ansatz` (AGENTS.md): zurückgestellt; die Instanzen `Verfeinerbar` und die Sätze `rueckstellung_wesentlich_monoton` und `latente_steuern_monoton` sind vorhanden. Gleiches gilt für die übrigen Ergebnistypen mit `offen` des Pakets (`Anteil`, `Zeitwert`, `Vermoegensart`, `Abschreibung`, `Zuschreibung`): Instanz und je ein Monotoniesatz für die einzelne Wertung; `Exakt` ist nicht bewiesen.

* Der Inhalt der Gliederung nach § 195 (Abs 1 „aufzugliedern“ ist die Gruppenliste `bilanzgruppen`), die Posten der Gewinn- und Verlustrechnung selbst, die Höhe der Rückstellung (§ 211) und der Verweis auf § 224 Abs 2 D.
* Die Berechnung der Differenz zwischen unternehmensrechtlichem und steuerrechtlichem Wertansatz: Der Aufrufer liefert die Nettobelastung oder -entlastung.

@nicht-modelliert 10001702/p198/abs2/satz2: Anmerkung des RIS: „Abs. 3 aufgehoben durch BGBl. I Nr. 140/2009“; kein Normtext.

## Mutationstest

`latent_hoehe_ohne_abzinsung` und `haftung_rueckgriff_unerheblich` sind Dokumentationssätze für ignorierte Parameter (die Jahre und der gleichwertige Rückgriff ändern nichts); Mutanten dieser Parameter sind gleichwertig. Die Liste `bilanzgruppen` ist durch `bilanzgruppen_liste` festgelegt, die Beispielwerte `keineAusnahme` durch `keine_ausnahme_felder`; in `latenteSteuern` wird die Grenze von `latente_steuern_grenze` getötet (der Mutant `0 ≤` ist gleichwertig, weil die Nettobelastung 0 vorher abgefangen wird). `gesondertAusgewiesen` hat keinen gültigen Mutanten; als Handmutant gilt `all` zu `any`, den `bilanzgruppen_gesondert` bricht. Überlebende Mutanten, die nur die Argumente von `Wertung.und` oder `Wertung.oder` vertauschen, sind gleichwertig: die Kleene-Verknüpfungen sind kommutativ. Die Monotoniesätze (`…_monoton`, Schnittstelle `Verfeinerbar`) sind Aussagen für alle Eingaben und brechen keinen Mutanten; sie hängen an den getesteten Definitionen.

Keine Rechtsauskunft. Siehe README.

`tools/mutiere.py` (30. Dezember 2026, nur `disagio`): 10 Mutanten, 8 gültig, 8 getötet, 2 ungültig.
-/

-- Modultabelle: §§ 197 bis 200 UGB (Ansatz, Rechnungsabgrenzung, Rückstellungen, latente Steuern, Haftungsverhältnisse), OGH RS0133203, RS0133204 | `aktivierung_verboten`, `bilanzgruppen_gesondert`, `anlage_umlauf_gegenseitig`, `rap_beidseitig`, `disagio_tilgung`, `disagio_ab_2027_nicht_mehr`, `rueckstellung_pflicht`

namespace AustrianLawLean.UGB.BilanzAnsatzInhalt

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.Rechnungslegung (Klasse)

/-! ## § 197: Bilanzierungsverbote -/

/-- Aktivposten, soweit § 197 sie anspricht. -/
inductive Aktivposten where
  /-- Aufwendungen für die Gründung des Unternehmens. -/
  | gruendungsaufwand
  /-- Aufwendungen für die Beschaffung des Eigenkapitals. -/
  | eigenkapitalbeschaffung
  /-- Immaterieller Gegenstand des Anlagevermögens, nicht entgeltlich erworben. -/
  | immateriellUnentgeltlich
  /-- Immaterieller Gegenstand des Anlagevermögens, entgeltlich erworben. -/
  | immateriellEntgeltlich
  /-- Jeder andere Aktivposten. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 197: Ob der Posten aktiviert werden darf: `some false` für die drei verbotenen; sonst sagt § 197 nichts (`none`).
    @key 10001702/p197/abs1, 10001702/p197/abs2 -/
def darfAktiviertWerden : Aktivposten → Option Bool
  | .gruendungsaufwand => some false
  | .eigenkapitalbeschaffung => some false
  | .immateriellUnentgeltlich => some false
  | .immateriellEntgeltlich => none
  | .sonstiger => none

/-! ## § 198 Abs 1 bis 7: Bilanzgruppen, Anlage und Umlauf, Abgrenzung -/

/-- Die Gruppen, die die Bilanz gesondert ausweist (Abs 1). -/
inductive Bilanzgruppe where
  | anlagevermoegen
  | umlaufvermoegen
  | eigenkapital
  | rueckstellungen
  | verbindlichkeiten
  | rechnungsabgrenzungsposten
  deriving DecidableEq, Repr

/-- Abs 1: Die Gruppen, die gesondert auszuweisen sind. -/
def bilanzgruppen : List Bilanzgruppe :=
  [.anlagevermoegen, .umlaufvermoegen, .eigenkapital, .rueckstellungen, .verbindlichkeiten, .rechnungsabgrenzungsposten]

/-- Abs 1: Ob alle Gruppen gesondert ausgewiesen sind.
    @key 10001702/p198/abs1 -/
def gesondertAusgewiesen (ausgewiesen : List Bilanzgruppe) : Bool := bilanzgruppen.all (fun g => ausgewiesen.contains g)

/-- Die Zuordnung eines Gegenstands. -/
inductive Vermoegensart where
  | anlage
  | umlauf
  /-- Ob der Gegenstand bestimmt ist, dauernd dem Geschäftsbetrieb zu dienen, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1 und Abs 4: Anlagevermögen, wenn der Gegenstand bestimmt ist, dauernd dem Geschäftsbetrieb zu dienen; sonst Umlaufvermögen.
    @key 10001702/p198/abs2/satz1, 10001702/p198/abs4 -/
def vermoegensart (bestimmtDauerndZuDienen : Wertung) : Vermoegensart :=
  match bestimmtDauerndZuDienen with
  | .ja => .anlage
  | .nein => .umlauf
  | .offen => .offen

/-- Abs 5: Aktiver Rechnungsabgrenzungsposten: Ausgaben vor dem Stichtag, soweit sie Aufwand für eine bestimmte Zeit nach diesem Tag sind.
    @key 10001702/p198/abs5 -/
def aktiverRap (ausgabeVorStichtag aufwandNachStichtag : Nat) : Nat := min ausgabeVorStichtag aufwandNachStichtag

/-- Abs 6: Passiver Rechnungsabgrenzungsposten: Einnahmen vor dem Stichtag, soweit sie Ertrag für eine bestimmte Zeit nach diesem Tag sind.
    @key 10001702/p198/abs6 -/
def passiverRap (einnahmeVorStichtag ertragNachStichtag : Nat) : Nat := min einnahmeVorStichtag ertragNachStichtag

/-- Abs 7 Satz 1: Der Unterschiedsbetrag zwischen höherem Rückzahlungsbetrag und Ausgabebetrag einer Verbindlichkeit, aktiv abzugrenzen.
    `gjBeginn`: Beginn des Geschäftsjahres. Nach dem 31. Dezember 2026 gibt es Abs 7 nicht mehr (`none`, § 908 Abs 11 Satz 1).
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def disagio (gjBeginn : AustrianLawLean.Grundlagen.Datum) (rueckzahlungsbetrag ausgabebetrag : Nat) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.le gjBeginn ⟨2026, 12, 31⟩ then
    some (rueckzahlungsbetrag - ausgabebetrag)
  else none

/-- Abs 7 Satz 2: Der Tilgungsplan tilgt den Betrag durch planmäßige jährliche Abschreibungen ganz (die Raten summieren sich zum Betrag).
    Vorfassung bis 31. Dezember 2026, im geltenden Text ohne Stelle. -/
def tilgungsplanGenuegt (betrag : Nat) (jahresraten : List Nat) : Bool := jahresraten.sum == betrag

/-! ## § 198 Abs 8: Rückstellungen -/

/-- Die Art der Verpflichtung, für die eine Rückstellung in Frage kommt. -/
inductive Verpflichtung where
  /-- Z 1: ungewisse Verbindlichkeit. -/
  | ungewisseVerbindlichkeit
  /-- Z 1: drohender Verlust aus schwebenden Geschäften. -/
  | drohenderVerlust
  /-- Z 2: genau umschriebener, dem Geschäftsjahr oder einem früheren zuzuordnender Aufwand. -/
  | aufwand
  /-- Z 4 lit a: Anwartschaften auf Abfertigungen. -/
  | abfertigungsanwartschaft
  /-- Z 4 lit b: laufende Pensionen und Anwartschaften auf Pensionen. -/
  | pension
  /-- Z 4 lit c: Kulanzen, nicht konsumierter Urlaub, Jubiläumsgelder, Heimfallasten, Produkthaftungsrisken. -/
  | kulanzUrlaubJubilaeumHeimfallProdukthaftung
  /-- Z 4 lit d: auf Gesetz oder Verordnung beruhende Verpflichtungen zur Rücknahme und Verwertung von Erzeugnissen. -/
  | ruecknahmeVerwertung
  /-- RS0133203: künftige Prozesskosten für ein am Bilanzstichtag noch nicht anhängiges Verfahren. -/
  | kuenftigeProzesskostenNichtAnhaengig
  /-- Jede andere Verpflichtung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Der Sachverhalt am Abschlussstichtag. -/
structure Fall where
  art : Verpflichtung
  /-- Z 1: Die Verpflichtung ist am Abschlussstichtag wahrscheinlich oder sicher (Wertung). -/
  wahrscheinlichOderSicher : Wertung
  /-- Z 1: Höhe oder Zeitpunkt des Eintritts sind unbestimmt (RS0133204: die Ungewissheit kann Bestehen oder Höhe betreffen). -/
  ungewiss : Bool
  /-- RS0133204: Die Ursache liegt in Ereignissen vor dem Bilanzstichtag. -/
  ursacheVorStichtag : Bool
  /-- Z 3 Satz 2: Der Betrag ist wesentlich (Wertung). -/
  wesentlich : Wertung
  /-- Z 2 Satz 2: Die Bildung entspricht den Grundsätzen ordnungsmäßiger Buchführung (Wertung). -/
  gobVerlangtBildung : Wertung
  deriving DecidableEq, Repr

/-- Was § 198 Abs 8 zur Bildung einer Rückstellung sagt. -/
inductive Rueckstellung where
  /-- Die Rückstellung ist zu bilden. -/
  | pflicht
  /-- Sie darf gebildet werden (Wahlrecht). -/
  | wahlrecht
  /-- Keine gesetzlich vorgesehene Rückstellung: Z 3 Satz 1 verbietet sie, soweit kein anderes Gesetz sie vorsieht. -/
  | nichtVorgesehen
  /-- Von einer offenen Wertung abhängig. -/
  | offen
  deriving DecidableEq, Repr

/-- Z 1 bis Z 4: Die Folge für eine Rückstellung. Ungewisse Verbindlichkeiten und drohende Verluste (Z 1, auch die Arten der Z 4) sind bei wahrscheinlichem oder sicherem Bestehen und Ungewissheit zu bilden;
    sind die Beträge nicht wesentlich, entfällt die Pflicht (Z 3 Satz 2), die Bildung bleibt erlaubt. Aufwandsrückstellungen sind ein Wahlrecht (Z 2 Satz 1), zu bilden, soweit die Grundsätze
    ordnungsmäßiger Buchführung es verlangen (Z 2 Satz 2). Anderes ist nicht vorgesehen (Z 3 Satz 1).
    @key 10001702/p198/abs8/satz1, 10001702/p198/abs8/z1, 10001702/p198/abs8/z2/satz1, 10001702/p198/abs8/z2/satz2, 10001702/p198/abs8/z3/satz1,
    @key 10001702/p198/abs8/z3/satz2, 10001702/p198/abs8/z4/satz1, 10001702/p198/abs8/z4/lita, 10001702/p198/abs8/z4/litb, 10001702/p198/abs8/z4/litc,
    @key 10001702/p198/abs8/z4/litd -/
def rueckstellung (f : Fall) : Rueckstellung :=
  let tatbestand : Wertung :=
    Wertung.und f.wahrscheinlichOderSicher (Wertung.und (Wertung.ofBool f.ungewiss) (Wertung.ofBool f.ursacheVorStichtag))
  match f.art with
  | .sonstige => .nichtVorgesehen
  | .kuenftigeProzesskostenNichtAnhaengig => .nichtVorgesehen
  | .aufwand =>
    match tatbestand with
    | .nein => .nichtVorgesehen
    | .offen => .offen
    | .ja =>
      match f.wesentlich, f.gobVerlangtBildung with
      | .nein, _ => .wahlrecht
      | .ja, .ja => .pflicht
      | .ja, .nein => .wahlrecht
      | _, .nein => .wahlrecht
      | _, _ => .offen
  | _ =>
    match tatbestand with
    | .nein => .nichtVorgesehen
    | .offen => .offen
    | .ja =>
      match f.wesentlich with
      | .ja => .pflicht
      | .nein => .wahlrecht
      | .offen => .offen

/-! ## § 198 Abs 9 und 10: Latente Steuern -/

/-- Das Ergebnis zu latenten Steuern. -/
inductive Ansatz where
  /-- Passive latente Steuern sind als Rückstellung anzusetzen (Abs 9 Satz 1). -/
  | passivPflicht
  /-- Aktive latente Steuern sind anzusetzen (Abs 9 Satz 2, mittelgroße und große Gesellschaften). -/
  | aktivPflicht
  /-- Aktive latente Steuern dürfen angesetzt werden (kleine Gesellschaften mit Aufschlüsselung im Anhang). -/
  | aktivWahlrecht
  /-- Kleine Gesellschaften dürfen sie nur mit Aufschlüsselung ansetzen: ohne Aufschlüsselung nicht. -/
  | aktivUnzulaessig
  /-- Keine Differenz in der Höhe. -/
  | keinAnsatz
  /-- Der Text regelt den Fall nicht (andere Unternehmer als die Gesellschaften nach § 189 Abs 1 Z 1 und 2, oder Differenzen, die sich nicht abbauen). -/
  | nichtGeregelt
  /-- Ob sich die Differenzen abbauen, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Abs 9 Satz 1 und 2: Der Ansatz bei Differenzen zwischen unternehmensrechtlichem und steuerrechtlichem Wertansatz, die sich voraussichtlich abbauen. `nettoBelastung` ist die sich insgesamt ergebende
    Steuerbelastung (positiv) oder -entlastung (negativ). `gesellschaft` heißt: Gesellschaft im Sinn des § 189 Abs 1 Z 1 und 2.
    @key 10001702/p198/abs9/satz1, 10001702/p198/abs9/satz2 -/
def latenteSteuern (nettoBelastung : Int) (abbauVoraussichtlich : Wertung) (klasse : Klasse) (gesellschaft : Bool) (aufgeschluesselt : Bool) : Ansatz :=
  if nettoBelastung = 0 then .keinAnsatz
  else
    match abbauVoraussichtlich with
    | .nein => .nichtGeregelt
    | .offen => .offen
    | .ja =>
      if 0 < nettoBelastung then .passivPflicht
      else if !gesellschaft then .nichtGeregelt
      else
        match klasse with
        | .mittel => .aktivPflicht
        | .gross => .aktivPflicht
        | .klein => if aufgeschluesselt then .aktivWahlrecht else .aktivUnzulaessig
        | .kleinst => if aufgeschluesselt then .aktivWahlrecht else .aktivUnzulaessig

/-- Abs 9 Satz 3: Bis zu welchem Betrag aktive latente Steuern aus steuerlichen Verlustvorträgen angesetzt werden können: soweit passive latente Steuern vorhanden sind oder überzeugende substantielle Hinweise
    für ein ausreichendes zu versteuerndes Ergebnis vorliegen; `none`, wenn das von den offenen Hinweisen abhängt.
    @key 10001702/p198/abs9/satz3 -/
def verlustvortragAnsetzbarBis (steuerAusVerlustvortrag passiveLatente : Nat) (ueberzeugendeHinweise : Wertung) : Option Nat :=
  match ueberzeugendeHinweise with
  | .ja => some steuerAusVerlustvortrag
  | .nein => some (min steuerAusVerlustvortrag passiveLatente)
  | .offen => if steuerAusVerlustvortrag ≤ passiveLatente then some steuerAusVerlustvortrag else none

/-- Abs 9 Satz 3 zweiter Halbsatz: Werden aktive latente Steuern über die passiven hinaus angesetzt, sind die substantiellen Hinweise in die Angabe nach § 238 Abs 1 Z 3 aufzunehmen.
    @key 10001702/p198/abs9/satz3 -/
def hinweiseImAnhang (angesetzt passiveLatente : Nat) : Bool := passiveLatente < angesetzt

/-- Abs 10 Satz 1: Die Bewertung nach der Höhe der voraussichtlichen Steuerbe- oder -entlastung (Differenz mal künftigem Steuersatz in Promille), nicht abgezinst: Die Jahre bis zum Abbau
    ändern den Betrag nicht.
    @key 10001702/p198/abs10/satz1 -/
def latenteSteuerHoehe (differenz steuersatzPromille : Nat) (_jahreBisAbbau : Nat) : Nat := differenz * steuersatzPromille / 1000

/-- Abs 10 Satz 2: Eine Saldierung ist nicht vorzunehmen, soweit die Aufrechnung der tatsächlichen Steuererstattungsansprüche mit den tatsächlichen Steuerschulden rechtlich nicht möglich ist; `false`
    heißt nur, dass Satz 2 der Saldierung nicht entgegensteht.
    @key 10001702/p198/abs10/satz2 -/
def saldierungVerboten (aufrechnungRechtlichMoeglich : Bool) : Bool := !aufrechnungRechtlichMoeglich

/-- Die Tatsachen zu den Ausnahmen des Abs 10 Satz 3. -/
structure Ausnahme where
  /-- Z 1: aus dem erstmaligen Ansatz eines Geschäfts(Firmen)werts. -/
  erstansatzGeschaeftswert : Bool
  /-- Z 2 lit a: Der Geschäftsvorfall ist keine Umgründung im Sinn des § 202 Abs 2 und keine Übernahme im Sinn des § 203 Abs 5. -/
  keineUmgruendungOderUebernahme : Bool
  /-- Z 2 lit b (verneint): Der Geschäftsvorfall beeinflusst zum Zeitpunkt das bilanzielle Ergebnis vor Steuern oder das zu versteuernde Ergebnis; die Ausnahme gilt nur, wenn er beides nicht beeinflusst. -/
  beeinflusstErgebnis : Bool
  /-- Z 2: erstmaliger Ansatz eines Vermögenswerts oder einer Schuld. -/
  erstansatzVermoegenswertOderSchuld : Bool
  /-- Z 3: in Verbindung mit Anteilen an Tochterunternehmen, assoziierten Unternehmen oder Gemeinschaftsunternehmen. -/
  anteileVerbundene : Bool
  /-- Z 3: Das Mutterunternehmen kann den zeitlichen Verlauf der Auflösung der temporären Differenzen steuern. -/
  mutterKannSteuern : Bool
  /-- Z 3: Es ist wahrscheinlich, dass sich die Differenz in absehbarer Zeit nicht auflösen wird (Wertung). -/
  loestSichNichtAuf : Wertung
  /-- Z 4 lit a: aus dem Mindestbesteuerungsgesetz. -/
  mindestbesteuerungsgesetz : Bool
  /-- Z 4 lit b: aus einem ausländischen Gesetz zur Umsetzung der Richtlinie (EU) 2022/2523 oder der Mustervorschriften der OECD. -/
  auslaendischesMindestbesteuerungsgesetz : Bool
  deriving DecidableEq, Repr

/-- Abs 10 Satz 3: Latente Steuern sind nicht zu berücksichtigen, soweit sie nach einer der Ziffern 1 bis 4 entstehen.
    @key 10001702/p198/abs10/satz3, 10001702/p198/abs10/z1, 10001702/p198/abs10/z2/satz1, 10001702/p198/abs10/z2/lita, 10001702/p198/abs10/z2/litb,
    @key 10001702/p198/abs10/z3, 10001702/p198/abs10/z4/satz1, 10001702/p198/abs10/z4/lita, 10001702/p198/abs10/z4/litb -/
def ausgenommen (a : Ausnahme) : Wertung :=
  Wertung.oder (Wertung.ofBool a.erstansatzGeschaeftswert) <|
  Wertung.oder
    (Wertung.ofBool (a.erstansatzVermoegenswertOderSchuld && a.keineUmgruendungOderUebernahme && !a.beeinflusstErgebnis)) <|
  Wertung.oder
    (Wertung.und (Wertung.ofBool (a.anteileVerbundene && a.mutterKannSteuern)) a.loestSichNichtAuf)
    (Wertung.ofBool (a.mindestbesteuerungsgesetz || a.auslaendischesMindestbesteuerungsgesetz))

/-- Der Posten der Gewinn- und Verlustrechnung für den Aufwand oder Ertrag aus der Veränderung latenter Steuern (Abs 10, Schlussteil Satz 2). -/
inductive GuVPosten where
  | steuernVomEinkommenUndErtrag
  | jahresueberschussOderFehlbetrag
  | bilanzgewinnOderVerlust
  deriving DecidableEq, Repr

/-- Abs 10 Schlussteil Satz 2: Der Aufwand oder Ertrag aus der Veränderung bilanzierter latenter Steuern ist unter dem Posten „Steuern vom Einkommen und vom Ertrag“ gesondert auszuweisen.
    @key 10001702/p198/abs10/s1/satz2 -/
def ausweisLatenteSteuern : GuVPosten := .steuernVomEinkommenUndErtrag

/-- Abs 10 Schlussteil Satz 1: Die ausgewiesenen Posten sind aufzulösen, soweit die Steuerbe- oder -entlastung eintritt oder mit ihr nicht mehr zu rechnen ist.
    @key 10001702/p198/abs10/s1/satz1 -/
def aufzuloesen (steuerEingetreten : Bool) (damitNichtMehrZuRechnen : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool steuerEingetreten) damitNichtMehrZuRechnen

/-! ## § 199 und § 200 -/

/-- Eine Haftung, die § 199 nennen kann. -/
inductive Haftung where
  /-- Verbindlichkeiten aus der Begebung und Übertragung von Wechseln. -/
  | wechsel
  | buergschaft
  | garantie
  /-- Sonstige vertragliche Haftungsverhältnisse. -/
  | sonstigeVertragliche
  /-- Ein gesetzliches Haftungsverhältnis: von § 199 nicht genannt. -/
  | gesetzliche
  deriving DecidableEq, Repr

/-- § 199: Ob das Haftungsverhältnis unter der Bilanz zu vermerken ist: die genannten Arten, soweit sie nicht auf der Passivseite auszuweisen sind, auch wenn ihnen gleichwertige Rückgriffsforderungen
    gegenüberstehen; für gesetzliche Haftungsverhältnisse sagt § 199 nichts (`offen`).
    @key 10001702/p199/t1 -/
def vermerkpflichtig (h : Haftung) (aufPassivseiteAuszuweisen gleichwertigerRueckgriff : Bool) : Wertung :=
  match h, aufPassivseiteAuszuweisen, gleichwertigerRueckgriff with
  | .gesetzliche, _, _ => .offen
  | _, true, _ => .nein
  | _, false, _ => .ja

/-- § 200 Satz 2: Der Jahresüberschuss (Jahresfehlbetrag) und der Bilanzgewinn (Bilanzverlust) sind gesondert auszuweisen; Satz 1: Erträge und Aufwendungen sind unter Bedachtnahme auf § 195 aufzugliedern.
    @key 10001702/p200/t1/satz1, 10001702/p200/t1/satz2 -/
def guvGenuegt (aufgegliedertNach195 : Wertung) (gesondertAusgewiesen : List GuVPosten) : Wertung :=
  Wertung.und aufgegliedertNach195
    (Wertung.ofBool (gesondertAusgewiesen.contains .jahresueberschussOderFehlbetrag && gesondertAusgewiesen.contains .bilanzgewinnOderVerlust))

/-! ## Sätze -/

/-- § 197: Die drei Verbote und die Fälle ohne Aussage. -/
theorem aktivierung_verboten :
    darfAktiviertWerden .gruendungsaufwand = some false ∧ darfAktiviertWerden .eigenkapitalbeschaffung = some false ∧
    darfAktiviertWerden .immateriellUnentgeltlich = some false ∧ darfAktiviertWerden .immateriellEntgeltlich = none ∧
    darfAktiviertWerden .sonstiger = none := by decide

/-- § 198 Abs 1: Alle sechs Gruppen sind gesondert auszuweisen; fehlt eine, nicht. -/
theorem bilanzgruppen_gesondert :
    gesondertAusgewiesen bilanzgruppen = true ∧ gesondertAusgewiesen [] = false ∧
    gesondertAusgewiesen [.anlagevermoegen, .umlaufvermoegen, .eigenkapital, .rueckstellungen, .verbindlichkeiten] = false ∧
    gesondertAusgewiesen [.umlaufvermoegen, .eigenkapital, .rueckstellungen, .verbindlichkeiten, .rechnungsabgrenzungsposten] = false := by decide

/-- § 198 Abs 2 und 4: Anlage und Umlauf sind Gegenstücke (nie beide), offen bleibt offen. -/
theorem anlage_umlauf_gegenseitig :
    vermoegensart .ja = .anlage ∧ vermoegensart .nein = .umlauf ∧ vermoegensart .offen = .offen := by decide

/-- § 198 Abs 5 und 6: Nur soweit der Aufwand oder Ertrag nach dem Stichtag liegt. -/
theorem rap_beidseitig :
    aktiverRap 1200 300 = 300 ∧ aktiverRap 1200 1200 = 1200 ∧ aktiverRap 1200 0 = 0 ∧ aktiverRap 100 300 = 100 ∧
    passiverRap 500 200 = 200 ∧ passiverRap 500 500 = 500 ∧ passiverRap 500 0 = 0 ∧ passiverRap 100 300 = 100 := by decide

/-- § 198 Abs 7: Der Unterschiedsbetrag; der Tilgungsplan muss ihn ganz tilgen. -/
theorem disagio_tilgung :
    disagio ⟨2026, 1, 1⟩ 1000 950 = some 50 ∧ disagio ⟨2026, 1, 1⟩ 1000 1000 = some 0 ∧ disagio ⟨2026, 1, 1⟩ 900 1000 = some 0 ∧
    tilgungsplanGenuegt 50 [10, 10, 10, 10, 10] = true ∧ tilgungsplanGenuegt 50 [10, 10, 10, 10] = false ∧
    tilgungsplanGenuegt 50 [10, 10, 10, 10, 11] = false := by decide

/-- **§ 908 Abs 11 Satz 1:** Ein am 31. Dezember 2026 begonnenes Geschäftsjahr kennt Abs 7 noch, ein am 1. Jänner 2027 begonnenes
    nicht mehr. -/
theorem disagio_ab_2027_nicht_mehr :
    disagio ⟨2026, 12, 31⟩ 1000 950 = some 50 ∧ disagio ⟨2027, 1, 1⟩ 1000 950 = none := by decide

/-- Ein Beispielfall für eine ungewisse Verbindlichkeit, wahrscheinlich, ungewiss, mit Ursache vor dem Stichtag, wesentlich. -/
def beispielFall : Fall where
  art := .ungewisseVerbindlichkeit
  wahrscheinlichOderSicher := .ja
  ungewiss := true
  ursacheVorStichtag := true
  wesentlich := .ja
  gobVerlangtBildung := .nein

/-- Z 1 und Z 4: Pflicht bei wahrscheinlichem, ungewissem, wesentlichem Fall; auch für die Arten der Z 4. -/
theorem rueckstellung_pflicht :
    rueckstellung beispielFall = .pflicht ∧ rueckstellung { beispielFall with art := .drohenderVerlust } = .pflicht ∧
    rueckstellung { beispielFall with art := .abfertigungsanwartschaft } = .pflicht ∧ rueckstellung { beispielFall with art := .pension } = .pflicht ∧
    rueckstellung { beispielFall with art := .kulanzUrlaubJubilaeumHeimfallProdukthaftung } = .pflicht ∧
    rueckstellung { beispielFall with art := .ruecknahmeVerwertung } = .pflicht := by decide

/-- Z 1: Ohne die Voraussetzungen keine Rückstellung (Z 3 Satz 1): nicht wahrscheinlich, nicht ungewiss, keine Ursache vor dem Stichtag; offen bleibt offen. -/
theorem rueckstellung_nicht_vorgesehen :
    rueckstellung { beispielFall with wahrscheinlichOderSicher := .nein } = .nichtVorgesehen ∧
    rueckstellung { beispielFall with ungewiss := false } = .nichtVorgesehen ∧
    rueckstellung { beispielFall with ursacheVorStichtag := false } = .nichtVorgesehen ∧
    rueckstellung { beispielFall with wahrscheinlichOderSicher := .offen } = .offen ∧
    rueckstellung { beispielFall with art := .sonstige } = .nichtVorgesehen := by decide

/-- Z 3 Satz 2: Bei nicht wesentlichen Beträgen entfällt die Pflicht, es bleibt das Wahlrecht; offen bleibt offen. -/
theorem rueckstellung_unwesentlich_wahlrecht :
    rueckstellung { beispielFall with wesentlich := .nein } = .wahlrecht ∧ rueckstellung { beispielFall with wesentlich := .offen } = .offen := by decide

/-- Z 2: Aufwandsrückstellung: Wahlrecht, Pflicht nur wenn die Grundsätze ordnungsmäßiger Buchführung es verlangen; bei offener Wertung offen; ohne Tatbestand nicht vorgesehen. -/
theorem rueckstellung_aufwand_gob :
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .nein } = .wahlrecht ∧
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .ja } = .pflicht ∧
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .offen } = .offen ∧
    rueckstellung { beispielFall with art := .aufwand, wahrscheinlichOderSicher := .nein } = .nichtVorgesehen ∧
    rueckstellung { beispielFall with art := .aufwand, wahrscheinlichOderSicher := .offen } = .offen ∧
    -- Z 3 Satz 2 gilt für jede Pflicht: bei nicht wesentlichem Betrag besteht auch die Pflicht nach Z 2 Satz 2 nicht, bei offener Wesentlichkeit ist es offen
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .ja, wesentlich := .nein } = .wahlrecht ∧
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .ja, wesentlich := .offen } = .offen ∧
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .nein, wesentlich := .offen } = .wahlrecht ∧
    -- nicht wesentlich: die Pflicht entfällt in jedem Fall, das Wahlrecht nach Satz 1 bleibt, auch wenn die GoB offen sind
    rueckstellung { beispielFall with art := .aufwand, gobVerlangtBildung := .offen, wesentlich := .nein } = .wahlrecht := by decide

/-- RS0133203: Künftige Prozesskosten eines nicht anhängigen Verfahrens sind nicht vorgesehen, auch wenn sonst alles zutrifft. -/
theorem rueckstellung_prozesskosten :
    rueckstellung { beispielFall with art := .kuenftigeProzesskostenNichtAnhaengig } = .nichtVorgesehen := by decide

/-- Abs 9 Satz 1: Eine Steuerbelastung durch abbauende Differenzen ist passiv zu bilden; keine Differenz in der Höhe bedeutet keinen Ansatz; sich nicht abbauende Differenzen sind nicht geregelt. -/
theorem latent_passiv_pflicht :
    latenteSteuern 100 .ja .gross true false = .passivPflicht ∧ latenteSteuern 100 .ja .kleinst false true = .passivPflicht ∧
    latenteSteuern 0 .ja .gross true false = .keinAnsatz ∧ latenteSteuern 100 .nein .gross true false = .nichtGeregelt ∧
    latenteSteuern 100 .offen .gross true false = .offen ∧ latenteSteuern (-100) .offen .gross true false = .offen := by decide

/-- Abs 9 Satz 2: Eine Entlastung: mittelgroße und große aktivieren, kleine nur mit Aufschlüsselung im Anhang; andere Unternehmer: nicht geregelt. -/
theorem latent_aktiv_je_groesse :
    latenteSteuern (-100) .ja .mittel true false = .aktivPflicht ∧ latenteSteuern (-100) .ja .gross true false = .aktivPflicht ∧
    latenteSteuern (-100) .ja .klein true true = .aktivWahlrecht ∧ latenteSteuern (-100) .ja .klein true false = .aktivUnzulaessig ∧
    latenteSteuern (-100) .ja .kleinst true true = .aktivWahlrecht ∧ latenteSteuern (-100) .ja .kleinst true false = .aktivUnzulaessig ∧
    latenteSteuern (-100) .ja .gross false false = .nichtGeregelt := by decide

/-- Abs 9 Satz 3: Verlustvorträge: ausreichende passive latente Steuern oder überzeugende Hinweise; die Hinweise sind im Anhang anzugeben, wenn über die passiven hinaus angesetzt wird. -/
theorem latent_verlustvortrag :
    verlustvortragAnsetzbarBis 500 200 .ja = some 500 ∧ verlustvortragAnsetzbarBis 500 200 .nein = some 200 ∧
    verlustvortragAnsetzbarBis 500 200 .offen = none ∧ verlustvortragAnsetzbarBis 500 500 .offen = some 500 ∧
    verlustvortragAnsetzbarBis 500 600 .nein = some 500 ∧
    hinweiseImAnhang 500 200 = true ∧ hinweiseImAnhang 200 200 = false ∧ hinweiseImAnhang 0 200 = false := by decide

/-- Abs 10 Satz 1: Die Höhe ist die Differenz mal Steuersatz, ohne Abzinsung: Die Jahre bis zum Abbau ändern nichts. -/
theorem latent_hoehe_ohne_abzinsung (d s j k : Nat) : latenteSteuerHoehe d s j = latenteSteuerHoehe d s k := by
  simp [latenteSteuerHoehe]

/-- Abs 10 Satz 1: Beispiel: Differenz 10 000 bei 23 % (230 Promille) ergibt 2 300. -/
theorem latent_hoehe_beispiel : latenteSteuerHoehe 10000 230 5 = 2300 ∧ latenteSteuerHoehe 10000 0 5 = 0 := by decide

/-- Abs 10 Satz 2: Keine Saldierung, soweit die Aufrechnung rechtlich nicht möglich ist. -/
theorem latent_saldierung : saldierungVerboten false = true ∧ saldierungVerboten true = false := by decide

/-- Eine Ausnahmelage, in der keine Ausnahme greift. -/
def keineAusnahme : Ausnahme where
  erstansatzGeschaeftswert := false
  keineUmgruendungOderUebernahme := false
  beeinflusstErgebnis := true
  erstansatzVermoegenswertOderSchuld := false
  anteileVerbundene := false
  mutterKannSteuern := false
  loestSichNichtAuf := .nein
  mindestbesteuerungsgesetz := false
  auslaendischesMindestbesteuerungsgesetz := false

/-- Abs 10 Satz 3: Jede der Ziffern 1 bis 4 greift für sich; bei Z 2 müssen beide Buchstaben vorliegen, bei Z 3 beide Merkmale (die Wahrscheinlichkeit ist eine Wertung). -/
theorem latent_ausnahmen :
    ausgenommen keineAusnahme = .nein ∧ ausgenommen { keineAusnahme with erstansatzGeschaeftswert := true } = .ja ∧
    ausgenommen { keineAusnahme with erstansatzVermoegenswertOderSchuld := true, keineUmgruendungOderUebernahme := true, beeinflusstErgebnis := false } = .ja ∧
    ausgenommen { keineAusnahme with erstansatzVermoegenswertOderSchuld := true, keineUmgruendungOderUebernahme := false, beeinflusstErgebnis := false } = .nein ∧
    ausgenommen { keineAusnahme with erstansatzVermoegenswertOderSchuld := true, keineUmgruendungOderUebernahme := true, beeinflusstErgebnis := true } = .nein ∧
    ausgenommen { keineAusnahme with erstansatzVermoegenswertOderSchuld := false, keineUmgruendungOderUebernahme := true, beeinflusstErgebnis := false } = .nein ∧
    ausgenommen { keineAusnahme with anteileVerbundene := true, mutterKannSteuern := true, loestSichNichtAuf := .ja } = .ja ∧
    ausgenommen { keineAusnahme with anteileVerbundene := true, mutterKannSteuern := true, loestSichNichtAuf := .offen } = .offen ∧
    ausgenommen { keineAusnahme with anteileVerbundene := true, mutterKannSteuern := false, loestSichNichtAuf := .ja } = .nein ∧
    ausgenommen { keineAusnahme with anteileVerbundene := false, mutterKannSteuern := true, loestSichNichtAuf := .ja } = .nein ∧
    ausgenommen { keineAusnahme with mindestbesteuerungsgesetz := true } = .ja ∧
    ausgenommen { keineAusnahme with auslaendischesMindestbesteuerungsgesetz := true } = .ja := by decide

/-- Abs 10 Schlussteil: Die Auflösung, wenn die Steuer eintritt oder nicht mehr damit zu rechnen ist; der Ausweis unter „Steuern vom Einkommen und vom Ertrag“. -/
theorem latent_aufloesung :
    aufzuloesen true .nein = .ja ∧ aufzuloesen false .ja = .ja ∧ aufzuloesen false .nein = .nein ∧ aufzuloesen false .offen = .offen ∧
    ausweisLatenteSteuern = .steuernVomEinkommenUndErtrag := by decide

/-- § 199: Die Vermerkpflicht, soweit nicht auf der Passivseite auszuweisen; gesetzliche Haftungsverhältnisse nicht geregelt. -/
theorem haftung_vermerk :
    vermerkpflichtig .wechsel false false = .ja ∧ vermerkpflichtig .buergschaft false false = .ja ∧ vermerkpflichtig .garantie false false = .ja ∧
    vermerkpflichtig .sonstigeVertragliche false false = .ja ∧ vermerkpflichtig .buergschaft true false = .nein ∧
    vermerkpflichtig .gesetzliche false false = .offen := by decide

/-- § 199: Ein gleichwertiger Rückgriff ändert die Vermerkpflicht nicht („auch wenn“). -/
theorem haftung_rueckgriff_unerheblich (h : Haftung) (p : Bool) :
    vermerkpflichtig h p true = vermerkpflichtig h p false := by
  cases h <;> cases p <;> rfl

/-- § 200: Beide Ergebnisposten gesondert und die Gliederung nach § 195. -/
theorem guv_gesondert :
    guvGenuegt .ja [.jahresueberschussOderFehlbetrag, .bilanzgewinnOderVerlust] = .ja ∧
    guvGenuegt .ja [.jahresueberschussOderFehlbetrag] = .nein ∧ guvGenuegt .ja [.bilanzgewinnOderVerlust] = .nein ∧
    guvGenuegt .nein [.jahresueberschussOderFehlbetrag, .bilanzgewinnOderVerlust] = .nein ∧
    guvGenuegt .offen [.jahresueberschussOderFehlbetrag, .bilanzgewinnOderVerlust] = .offen := by decide

/-- § 198 Abs 1: Die Liste der gesondert auszuweisenden Gruppen ist festgelegt. -/
theorem bilanzgruppen_liste :
    bilanzgruppen = [.anlagevermoegen, .umlaufvermoegen, .eigenkapital, .rueckstellungen, .verbindlichkeiten, .rechnungsabgrenzungsposten] := by decide

/-- § 198 Abs 9: Schon eine Nettobelastung von 1 ist passiv anzusetzen. -/
theorem latente_steuern_grenze : latenteSteuern 1 .ja .gross true false = .passivPflicht ∧ latenteSteuern (-1) .ja .gross true false = .aktivPflicht := by decide

/-- Die Ausnahmelage `keineAusnahme` ist durch ihre Felder festgelegt. -/
theorem keine_ausnahme_felder :
    keineAusnahme.erstansatzGeschaeftswert = false ∧ keineAusnahme.keineUmgruendungOderUebernahme = false ∧ keineAusnahme.beeinflusstErgebnis = true ∧
    keineAusnahme.erstansatzVermoegenswertOderSchuld = false ∧ keineAusnahme.anteileVerbundene = false ∧ keineAusnahme.mutterKannSteuern = false ∧
    keineAusnahme.loestSichNichtAuf = .nein ∧ keineAusnahme.mindestbesteuerungsgesetz = false ∧ keineAusnahme.auslaendischesMindestbesteuerungsgesetz = false := by decide

/-- `Vermoegensart` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Vermoegensart.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Vermoegensart := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Vermoegensart.offen
/-- `Rueckstellung` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Rueckstellung.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Rueckstellung := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Rueckstellung.offen
/-- `Ansatz` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Ansatz.offen` (Schnittstelle `Verfeinerbar`). -/
instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ansatz := AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ansatz.offen

/-- **Monotonie (Abs 2 und 4):** Entscheidet man die Bestimmung zum dauernden Dienst, verfeinert sich die Vermögensart. -/
theorem vermoegensart_monoton : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton vermoegensart := by
  intro a a' h
  cases a <;> cases a' <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, vermoegensart]

/-- **Monotonie (Abs 8 Z 3):** Entscheidet man die Wesentlichkeit, verfeinert sich die Rückstellungsfolge (die anderen Eingaben bleiben fest). -/
theorem rueckstellung_wesentlich_monoton (f : Fall) : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w => rueckstellung { f with wesentlich := w }) := by
  intro a a' h
  rcases f with ⟨art, _, _, _, _, _⟩
  cases art <;> cases a <;> cases a' <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, rueckstellung] <;> (repeat' split) <;> simp_all

/-- **Monotonie (Abs 9):** Entscheidet man, ob sich die Differenzen abbauen, verfeinert sich der Ansatz latenter Steuern. -/
theorem latente_steuern_monoton (n : Int) (k : Klasse) (g a : Bool) : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w => latenteSteuern n w k g a) := by
  intro w w' h
  cases w <;> cases w' <;> cases k <;> simp_all [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, AustrianLawLean.Grundlagen.Wertung.Wertung.Verfeinert, latenteSteuern] <;> split <;> simp_all

end AustrianLawLean.UGB.BilanzAnsatzInhalt

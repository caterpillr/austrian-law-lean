import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter
import AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden
import AustrianLawLean.UGB.OGAufloesung
import AustrianLawLean.UGB.OGAnmeldungBeteiligung

/-!
# Liquidation der Gesellschaft: Notwendigkeit, Liquidatoren, Anmeldung, Aufgaben (§§ 145 bis 150 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 145 (`NOR40233273`), § 146 (`NOR40233274`), § 147 (`NOR40069872`), § 148 (`NOR40069874`), § 149 (`NOR40069876`), § 150 (`NOR40069878`).

Zitate:
* **§ 145 UGB:**
  * § 145 Abs 1: „Nach der Auflösung der Gesellschaft findet die Liquidation statt, sofern nicht eine andere Art der Auseinandersetzung von den Gesellschaftern vereinbart oder über das Vermögen der Gesellschaft das Insolvenzverfahren eröffnet ist.“
  * § 145 Abs 2: „Ist die Gesellschaft durch Kündigung nach § 339 Abs. 1 EO oder durch die Eröffnung des Konkursverfahrens über das Vermögen eines Gesellschafters aufgelöst, so kann die Liquidation nur mit Zustimmung des Verwalters oder des Masseverwalters unterbleiben.“
* **§ 146 UGB:**
  * § 146 Abs 1 Satz 1: „Die Liquidation erfolgt, sofern sie nicht durch Beschluß der Gesellschafter oder durch den Gesellschaftsvertrag einzelnen Gesellschaftern oder anderen Personen übertragen ist, durch sämtliche Gesellschafter als Liquidatoren.“
  * § 146 Abs 1 Satz 2: „Mehrere Erben eines Gesellschafters haben einen gemeinsamen Vertreter zu bestellen.“
  * § 146 Abs 2 Satz 1: „Auf Antrag eines Beteiligten kann aus wichtigen Gründen die Ernennung von Liquidatoren durch das Gericht erfolgen, in dessen Sprengel die Gesellschaft ihren Sitz hat; das Gericht kann in einem solchen Falle Personen zu Liquidatoren ernennen, die nicht zu den Gesellschaftern gehören.“
  * § 146 Abs 2 Satz 2: „Als Beteiligter gilt außer den Gesellschaftern im Falle des § 338 Abs. 1 EO auch der Verwalter, durch den die Kündigung erfolgt ist.“
  * § 146 Abs 3: „Ist über das Vermögen eines Gesellschafters das Konkursverfahren eröffnet oder das Sanierungsverfahren eröffnet und dem Gesellschafter die Eigenverwaltung entzogen, so tritt der Insolvenzverwalter an die Stelle des Gesellschafters.“
* **§ 147 UGB:**
  * § 147: „Die Abberufung von Liquidatoren geschieht durch einstimmigen Beschluß der nach § 146 Abs. 2, 3 Beteiligten; sie kann auf Antrag eines Beteiligten aus wichtigen Gründen auch durch das Gericht erfolgen.“
* **§ 148 UGB:**
  * § 148 Abs 1 Satz 1: „Die Liquidatoren sind von sämmtlichen Gesellschaftern zur Eintragung in das Firmenbuch anzumelden.“
  * § 148 Abs 1 Satz 2: „Das Gleiche gilt von jeder Änderung in den Personen der Liquidatoren oder in ihrer Vertretungsmacht.“
  * § 148 Abs 1 Satz 3: „Im Fall des Todes eines Gesellschafters kann, wenn anzunehmen ist, dass die Anmeldung den Tatsachen entspricht, die Eintragung auch ohne Mitwirkung der Erben bei der Anmeldung erfolgen, soweit einer solchen Mitwirkung besondere Hindernisse entgegenstehen.“
  * § 148 Abs 2: „Die Eintragung gerichtlich bestellter Liquidatoren sowie die Eintragung der gerichtlichen Abberufung von Liquidatoren geschieht von Amtswegen.“
  * § 148 Abs 3: „Die Liquidatoren haben ihre Namensunterschrift zur Aufbewahrung bei Gericht zu zeichnen.“
* **§ 149 UGB:**
  * § 149 Abs 1 Satz 1: „Die Liquidatoren haben die laufenden Geschäfte zu beenden, die Forderungen einzuziehen, das übrige Vermögen in Geld umzusetzen und die Gläubiger zu befriedigen; zur Beendigung schwebender Geschäfte können sie auch neue Geschäfte eingehen.“
  * § 149 Abs 1 Satz 2: „Die Liquidatoren vertreten die Gesellschaft gerichtlich und außergerichtlich.“
  * § 149 Abs 2 Satz 1: „Den Gesellschaftern sind die Gegenstände, die sie der Gesellschaft zur Benutzung überlassen haben, zurückzugeben.“
  * § 149 Abs 2 Satz 2: „Für einen durch Zufall abhanden gekommenen oder verschlechterten Gegenstand können sie keinen Ersatz verlangen.“
* **§ 150 UGB:**
  * § 150 Abs 1: „Sind mehrere Liquidatoren vorhanden, so können sie die zur Liquidation gehörenden Handlungen nur in Gemeinschaft vornehmen, sofern nicht bestimmt ist, daß sie einzeln handeln können; eine solche Bestimmung ist zur Eintragung in das Firmenbuch anzumelden.“
  * § 150 Abs 2 Satz 1: „Durch die Vorschrift des Abs. 1 wird nicht ausgeschlossen, daß die Liquidatoren einzelne von ihnen zur Vornahme bestimmter Geschäfte oder bestimmter Arten von Geschäften ermächtigen.“
  * § 150 Abs 2 Satz 2: „Ist der Gesellschaft gegenüber eine Willenserklärung abzugeben, so findet die Vorschrift des § 125 Abs. 2 Satz 3 entsprechende Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 145 (1 Treffer), § 146 (2), § 147 (2), § 148 (0), § 149 (3), § 150 (2). Nicht abgefragt: VwGH und VfGH. Gelesen und eingeordnet:
* § 145, OGH **RS0126312** (`ECLI:AT:OGH0002:2010:RS0126312`, 3Ob165/10a; 2010-10-13): »Er muss das Ergebnis der Liquidation abwarten und kann erst auf die danach dem Verpflichteten zukommenden Vermögenswerte exekutiv greifen, es sei denn, die Gesellschafter beschließen ‑ mit der Zustimmung des Privatgläubigers ‑ eine andere Verwertung des Gesellschaftsvermögens.« Gemeint ist der Privatgläubiger eines Gesellschafters nach Kündigung und Auflösung; er ist am Liquidationsverfahren noch nicht beteiligt. Nicht modelliert (Exekutionsrecht); beim Begriff „Beteiligter“ in `beteiligter` zu beachten.
* § 146, OGH **RS0114803** (`ECLI:AT:OGH0002:2001:RS0114803`, 6Ob19/01i; 6Ob274/00p; 6Ob300/01p; 6Ob314/03z; 6Ob48/05k; 6Ob13/06i; 6Ob203/06f; 6Ob105/08x; 6Ob178/14s; 6Ob28/20s; 1Ob242/22b; 2023-01-27): »Zur Antragstellung ist jeder berechtigt, der ein Interesse an der Verwertung, Befriedigung oder Verteilung von vorhandenem Gesellschaftsvermögen hat (so bereits SZ 64/134).« Das Modell setzt es als zweite Lesart um (`Lesart.rechtsprechung`). Siehe Spannungen.
* § 146, OGH **RS0062298** (`ECLI:AT:OGH0002:1958:RS0062298`, 3Ob407/58; 3Ob408/57; 6Ob214/17i; 2018-01-17): »Bestellung eines Liquidators durch das Gericht.« Der Rechtssatz nennt nur das Thema (Stichwort); nicht modelliert.
* § 147, OGH **RS0060068** (`ECLI:AT:OGH0002:1976:RS0060068`, 6Ob8/76; 6Ob28/20s; 6Ob201/20g; 2021-02-18): »Ist infolge der Uneinigkeit der Liquidatoren eine ordnungsgemäße Beendigung der Abwicklung ohne Nachteil des antragstellenden Gesellschafters nicht gewährleistet, liegt ein wichtiger Grund zur Abberufung der bisherigen Liquidatoren und ihrer Ersetzung durch einen neuen Abwickler vor.« Das Modell setzt es um (`wichtigerGrundAbberufung`).
* § 147, OGH **RS0133279** (`ECLI:AT:OGH0002:2020:RS0133279`, 6Ob28/20s; 2020-09-23): »Die Übertragung der Befugnis zur gerichtlichen Abberufung von Liquidatoren aus wichtigem Grund gemäß § 147 UGB an ein Schiedsgericht ist nicht zulässig.« Das Modell setzt es um (`abberufungDurchGericht`).
* § 149, OGH **RS0119052** (`ECLI:AT:OGH0002:2004:RS0119052`, 5Ob89/03d; 3Ob186/06h; 4Ob207/07f; 6Ob28/18p; 6Ob28/20s; 2020-09-23): »Ihr Ziel muss die bestmögliche Verwertung des Gesellschaftsvermögens sein.« Zweck der Abwicklung; keine Rechenregel, nicht modelliert. Der Rechtssatz sagt auch, die Liquidatoren hätten »vor allem die Interessen der Gesellschafter (und nicht vorrangig die der Gläubiger) zu wahren«; zur zwingenden Gläubigerschutzvorschrift siehe RS0074939.
* § 149, OGH **RS0074939** (`ECLI:AT:OGH0002:1995:RS0074939`, 2Ob594/95; 2Ob184/97s; 8ObA2344/96f; 6Ob161/17w; 2017-11-21; unter § 137 geführt): »Bei einer GmbH & Co KG im eigentlichen Sinn ist das Befriedigungs- bzw Zurückbehaltungsgebot gem §§ 149, 155 HGB zwingendes Recht.« Das Modell setzt es um (`gebotZwingend`).
* § 149, OGH **RS0061834** (`ECLI:AT:OGH0002:1994:RS0061834`, 6Ob670/94; 4Ob188/00a; 3Ob276/01m; 2Ob34/02t; 6Ob113/02i; 3Ob315/05b; 7Ob150/09y; 6Ob39/10v; 6Ob144/14s; 6Ob140/17g; 6Ob28/18p; 6Ob4/21p; 2021-05-12): »Im Sinne einer Gesamtabrechnung sind bei der Ermittlung des Abfindungsanspruches eines ausgeschiedenen Gesellschafters alle wechselseitigen gesellschaftsvertraglichen Ansprüche einzubeziehen.« Betrifft die Abfindung (`abrechnung` im Modul `AuseinandersetzungAusscheidendenGesellschafter`, Eingabewert als Gesamtsaldo); hier nicht weiter modelliert.
* § 149, OGH **RS0122887** (`ECLI:AT:OGH0002:2007:RS0122887`, 4Ob207/07f; 2007-12-11): betrifft die Räumungsklage gegen den Nutzer einer vom Liquidator pflichtwidrig weitergegebenen Bestandsache (§ 90 GmbHG); Mietrecht, nicht modelliert.
* § 150, OGH **RS0131959** (`ECLI:AT:OGH0002:2018:RS0131959`, 6Ob1/18t; 2018-02-28): »Nach § 150 Abs 1 UGB ist die gemeinschaftliche Vertretung der Gesellschaft durch alle Liquidatoren dispositiv. So ist etwa auch die gemeinschaftliche Vertretungsbefugnis von je zwei Liquidatoren möglich.« Das Modell setzt es um (`Vertretungsregel.jeZwei`).
* § 150, OGH **RS0049011** (`ECLI:AT:OGH0002:1981:RS0049011`, 1Ob715/81; 9ObA92/02y; 6Ob1/18t; 6Ob71/19p; 1Ob242/22b; 2023-01-27): »Ist einer von zwei kollektivvertretungsbefugten Liquidatoren durch Interessenkollision nicht mehr befugt, rechtswirksame Erklärungen für die Gesellschaft abzugeben, führt dies nicht zur aktiven Alleinvertretungsbefugnis des verbliebenen Liquidators.« Das Modell setzt es um (`verbliebenerAlleinvertretungsbefugt`).
* § 148: keine Treffer unter der Norm „UGB §148“; ob es Rechtsprechung gibt, die sie anders zitiert, ist nicht geprüft.

## Spannungen

### Antragsberechtigt zur Ernennung von Liquidatoren ist jeder mit Interesse an der Verwertung, nicht nur Gesellschafter und Verwalter
**Art:** Ergänzung

**Wortlaut:** § 146 Abs 2 Satz 1 UGB (NOR40233274): „Auf Antrag eines Beteiligten kann aus wichtigen Gründen die Ernennung von Liquidatoren durch das Gericht erfolgen, in dessen Sprengel die Gesellschaft ihren Sitz hat“; Satz 2: „Als Beteiligter gilt außer den Gesellschaftern im Falle des § 338 Abs. 1 EO auch der Verwalter, durch den die Kündigung erfolgt ist.“

**Rechtsprechung:** OGH RS0114803 (1Ob242/22b, 2023-01-27): »Zur Antragstellung ist jeder berechtigt, der ein Interesse an der Verwertung, Befriedigung oder Verteilung von vorhandenem Gesellschaftsvermögen hat (so bereits SZ 64/134).«

**Modell:** `beteiligter` rechnet zwei Lesarten: nach dem Wortlaut sind Gesellschafter und der kündigende Verwalter Beteiligte und der Interessent `offen`; nach der Rechtsprechung ist auch der Interessent antragsberechtigt (`ja`). `beteiligter_lesarten` zeigt den Unterschied an einem Beispiel. Was für sonstige Personen ohne Interesse gilt, sagt keine der beiden Quellen (`offen`).

**Wortlautfragen (ohne Rechtsprechung):**
* § 145 Abs 1 lässt die Liquidation „sofern nicht“ entfallen, wenn eine andere Art der Auseinandersetzung vereinbart oder das Insolvenzverfahren eröffnet ist; Abs 2 sagt, dass die Liquidation in den dort genannten Fällen „nur mit Zustimmung ... unterbleiben“ kann. Ob Abs 2 auch den Entfall durch Insolvenzverfahren über die Gesellschaft erfasst, sagt der Wortlaut nicht; das Modell gibt dort `Liquidationslage.offen` (`liquidationsLage`). § 145 Abs 1 spricht vom „Insolvenzverfahren“, die §§ 141 und 143 vom „Konkursverfahren“; das Modell folgt hier dem weiteren Wortlaut: Die Eröffnung des Konkursverfahrens ist Eröffnung des Insolvenzverfahrens, die Nichteröffnung mangels Vermögens nicht; die Abänderung des Sanierungsverfahrens in ein Konkursverfahren und die Aufhebung mangels Vermögens lässt es `offen` (Satz `liquidation_andere_insolvenzformen`). Anders als bei den §§ 141 und 143 ist hier also keine enge Konkurslesart gewählt.
* § 146 Abs 2 Satz 1 verlangt „wichtige Gründe“ und einen Antrag; was ein wichtiger Grund ist, ist eine Wertung (RS0060068 nennt die Uneinigkeit der Liquidatoren als einen Fall). Der Satz sagt „kann“ bei wichtigen Gründen und nichts über den Fall ohne wichtigen Grund: Das Modell gibt dann `Deckung.nichtGedeckt` (die Vorschrift trägt die Ernennung nicht), nicht „unzulässig“ (wie bei § 140 Abs 1).
* § 147 sagt, die Abberufung „kann“ auf Antrag aus wichtigen Gründen auch durch das Gericht erfolgen; ohne Antrag oder wichtigen Grund ist sie von der Vorschrift nicht getragen (`Deckung.nichtGedeckt`), mehr sagt der Satz nicht.
* § 147 verlangt einen „einstimmigen Beschluß“; ob Enthaltungen oder nicht abgegebene Stimmen schaden, sagt die Vorschrift nicht (`offen`).
* § 148 Abs 1 Satz 2 „jede Änderung“ umfasst auch die Abberufung durch Beschluss; das Modell liest sie so.
* § 149 Abs 1 Satz 1 sagt, zur Beendigung schwebender Geschäfte „können sie auch neue Geschäfte eingehen“; ob sie andere neue Geschäfte nicht eingehen dürfen, sagt der Satz nicht (`offen`).
* § 150 Abs 1: Ob die Bestimmung, dass Liquidatoren einzeln handeln können, erst mit der Eintragung wirksam wird, sagt die Vorschrift nicht; das Modell trifft keine Annahme darüber (`anmeldepflichtigeBestimmung`).

## Befunde

* **Liquidation (`liquidationsLage`, `liquidations_beispiele`):** Die Liquidation unterbleibt bei vereinbarter anderer Auseinandersetzung oder eröffnetem Insolvenzverfahren; bei Kündigung durch Privatgläubiger oder Konkurs eines Gesellschafters nur mit Zustimmung des Verwalters.
* **Liquidatoren (`liquidatorenNachGesetz`):** Ohne Übertragung sind es sämtliche Gesellschafter; gerichtliche Ernennung braucht Antrag, wichtigen Grund und das Sitzgericht (`gerichtlicheErnennung`, `ernennung_kleene`).
* **Abberufung (`abberufungDurchBeschluss`, `abberufungDurchGericht`):** einstimmig durch die Beteiligten oder gerichtlich; ein Schiedsgericht ist nicht zuständig.
* **Anmeldung (`eintragungsweg`, `eintragungOhneErbenLiquidator`):** Gesellschafter oder Vertrag bestellte Liquidatoren und jede Änderung meldet der Kreis der sämtlichen Gesellschafter an, die gerichtliche Bestellung und Abberufung trägt das Gericht von Amts wegen ein.
* **Vertretung (`handelnWirksam`, `handeln_beispiele`):** Mehrere Liquidatoren handeln gemeinsam, soweit nichts anderes bestimmt oder einer ermächtigt ist; bei Kollision eines von zwei Gemeinschaftsvertretern wird der andere nicht alleinvertretungsbefugt (RS0049011).

**Annahmen:**
* Der Verwalter nach § 146 Abs 2 Satz 2 und § 145 Abs 2 ist der Verwalter, der nach § 339 Abs 1 EO die Kündigung erklärt hat (`EO.Gesellschaftsanteil339.verwalter339`). § 146 Abs 2 Satz 2 nennt im Wortlaut „§ 338 Abs. 1 EO“; der geltende § 338 EO betrifft Ansprüche auf Herausgabe und Leistung von Sachen, die Kündigung der Gesellschaft regelt § 339 Abs 1 EO, auf den auch § 145 Abs 2 verweist. Sein Amt ist Tatsache im Sachverhalt.
* Die Stimmen bei § 147 werden gezählt (Zahl der Beteiligten, Zahl der Ja- und Nein-Stimmen); wer „Beteiligter“ ist, folgt aus `beteiligter`.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 108 Mutanten, 101 gültig, 98 getötet, 3 überlebt, 7 ungültig (Fehler in einer Definition).
* Überlebende, alle gleichwertig: vertauschte Argumente von `gerichtlicheErnennung`, `abberufungDurchGericht` und `eintragungOhneErbenLiquidator` (die Operanden werden symmetrisch verknüpft).
* Satz ohne brechenden Mutanten: `gegenstand_wie_137` (Gleichheit über eine Definition ohne gültigen Mutanten; nicht weiter untersucht).
* Definitionen ohne gültigen automatischen Mutanten: `eintragungsweg`, `gegenstandInLiquidation`; Handmutanten beide getötet.

## Nicht modelliert

* Das Verfahren der gerichtlichen Ernennung und Abberufung, Rechte und Pflichten der Liquidatoren im Einzelnen (Verwertung, Befriedigung der Gläubiger) und die zwingende Wirkung bei der GmbH & Co KG über `gebotZwingend` hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 145 bis 150 UGB (Liquidation, Liquidatoren, Bestellung, Abberufung, Eintragung, Befugnisse), OGH RS0049011, RS0060068, RS0061834, RS0062298, RS0074939, RS0114803, RS0119052, RS0122887, RS0126312, RS0131959, RS0133279 | `liquidations_beispiele`, `liquidation_andere_insolvenzformen`, `abs2_ohne_zustimmung_nie_unterbleibt`, `liquidatoren_beispiele`, `beteiligter_lesarten`, `ernennung_kleene`

namespace AustrianLawLean.UGB.LiquidationGesellschaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.AuseinandersetzungAusscheidendenGesellschafter (GegenstandZustand GegenstandFolge ueberlassenerGegenstand Deckung)
open AustrianLawLean.UGB.OGAufloesung (Insolvenzereignis)
open AustrianLawLean.UGB.AnmeldungAufloesungAusscheiden (Anmeldekreis eintragungOhneErben)

/-! ## § 145: Notwendigkeit der Liquidation -/

/-- Sachverhalt der Auflösung für § 145. -/
structure Aufloesung where
  /-- Eine andere Art der Auseinandersetzung ist von den Gesellschaftern vereinbart. -/
  andereArtVereinbart : Bool
  /-- Das Insolvenzereignis über das Vermögen der Gesellschaft (`OGAufloesung.Insolvenzereignis`), falls eines eingetreten ist. -/
  insolvenz : Option Insolvenzereignis
  /-- Die Gesellschaft ist durch Kündigung nach § 339 Abs 1 EO oder durch Konkurs über das Vermögen eines Gesellschafters aufgelöst (Abs 2). -/
  kuendigungOderKonkursGesellschafter : Bool
  /-- Der Verwalter oder Masseverwalter stimmt zu, dass die Liquidation unterbleibt. -/
  zustimmungVerwalter : Bool

/-- „Das Insolvenzverfahren eröffnet ist“ (§ 145 Abs 1) ist weiter als „Konkursverfahren“: Die Eröffnung des Konkursverfahrens ist `ja`; die Nichteröffnung mangels Vermögens ist `nein` (es wurde kein Verfahren eröffnet); die Abänderung eines Sanierungsverfahrens in ein Konkursverfahren, die Aufhebung mangels Vermögens (das Verfahren war eröffnet, ist es nach dem Präsens des Wortlauts aber noch?) und ein anderes Ereignis sind `offen`; ohne Insolvenzereignis `nein`. -/
def Aufloesung.insolvenzverfahrenEroeffnet (a : Aufloesung) : Wertung :=
  match a.insolvenz with
  | none => .nein
  | some (.konkurseroeffnung _) => .ja
  | some (.nichteroeffnungMangelsVermoegen _) => .nein
  | some _ => .offen

/-- Ob die Liquidation stattfindet. -/
inductive Liquidationslage where
  /-- Die Liquidation findet statt. -/
  | liquidation
  /-- Die Liquidation unterbleibt. -/
  | unterbleibt
  /-- Der Wortlaut lässt es offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 145 Abs 1 und 2: Nach der Auflösung findet die Liquidation statt, sofern nicht eine andere Art der Auseinandersetzung vereinbart oder das Insolvenzverfahren über das Vermögen der Gesellschaft eröffnet ist (Abs 1). Ist die Gesellschaft durch Kündigung nach § 339 Abs 1 EO
    oder Konkurs eines Gesellschafters aufgelöst, kann die Liquidation nur mit Zustimmung des Verwalters unterbleiben (Abs 2): Ohne Zustimmung findet sie statt; ob Abs 2 auch den Entfall durch Insolvenzverfahren über die Gesellschaft einschränkt, sagt der Wortlaut nicht (`offen`).
    @key p145/abs1
    @key p145/abs2 -/
def liquidationsLage (a : Aufloesung) : Liquidationslage :=
  if a.kuendigungOderKonkursGesellschafter && !a.zustimmungVerwalter then
    (if a.insolvenzverfahrenEroeffnet = .nein then .liquidation else .offen)
  else if a.andereArtVereinbart then .unterbleibt
  else match a.insolvenzverfahrenEroeffnet with
    | .ja => .unterbleibt
    | .offen => .offen
    | .nein => .liquidation

/-! ## § 146: Bestellung der Liquidatoren -/

/-- Wer die Liquidation durchführt. -/
inductive Liquidatoren where
  /-- Sämtliche Gesellschafter. -/
  | saemtlicheGesellschafter
  /-- Die durch Beschluss oder Gesellschaftsvertrag bestimmten Gesellschafter oder anderen Personen. -/
  | uebertragenePersonen
  deriving DecidableEq, Repr

/-- § 146 Abs 1 Satz 1: Die Liquidation erfolgt durch sämtliche Gesellschafter als Liquidatoren, sofern sie nicht durch Beschluss der Gesellschafter oder durch den Gesellschaftsvertrag einzelnen Gesellschaftern oder anderen Personen übertragen ist.
    @key p146/abs1/satz1 -/
def liquidatorenNachGesetz (uebertragenDurchBeschlussOderVertrag : Bool) : Liquidatoren :=
  if uebertragenDurchBeschlussOderVertrag then .uebertragenePersonen else .saemtlicheGesellschafter

/-- § 146 Abs 1 Satz 2: Mehrere Erben eines Gesellschafters haben einen gemeinsamen Vertreter zu bestellen (`some true` ab zwei Erben); bei einem Erben sagt der Satz nichts (`none`).
    @key p146/abs1/satz2 -/
def gemeinsamerVertreterZuBestellen (erben : Nat) : Option Bool := if 2 ≤ erben then some true else none

/-- Wer einen Antrag auf gerichtliche Ernennung stellen will. -/
inductive Antragsteller where
  /-- Ein Gesellschafter. -/
  | gesellschafter
  /-- Der Verwalter, durch den im Fall des § 338 Abs 1 EO die Kündigung erfolgt ist. -/
  | verwalterNach338EO
  /-- Jemand, der ein Interesse an der Verwertung, Befriedigung oder Verteilung von Gesellschaftsvermögen hat (RS0114803). -/
  | interessentAnVerwertung
  /-- Jede andere Person. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Lesart des Begriffs „Beteiligter“ (§ 146 Abs 2). -/
inductive Lesart where
  /-- Nach dem Wortlaut (§ 146 Abs 2 Satz 2). -/
  | wortlaut
  /-- Nach der Rechtsprechung (RS0114803). -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 146 Abs 2 Satz 2 und RS0114803: Ist der Antragsteller ein Beteiligter? Nach dem Wortlaut gelten die Gesellschafter und auch der kündigende Verwalter als Beteiligte (der Text nennt dafür § 338 Abs. 1 EO, gemeint ist die Kündigung nach § 339 Abs 1 EO, siehe Annahmen); der Interessent an der Verwertung ist nach dem Wortlaut `offen`,
    nach der Rechtsprechung antragsberechtigt (`ja`). Für sonstige Personen sagt keine Quelle etwas (`offen`).
    @key p146/abs2/satz2 -/
def beteiligter (l : Lesart) (a : Antragsteller) : Wertung :=
  match a with
  | .gesellschafter => .ja
  | .verwalterNach338EO => .ja
  | .interessentAnVerwertung => (match l with | .wortlaut => .offen | .rechtsprechung => .ja)
  | .sonstiger => .offen

/-- § 146 Abs 2 Satz 1: Auf Antrag eines Beteiligten kann aus wichtigen Gründen die Ernennung von Liquidatoren durch das Gericht erfolgen, in dessen Sprengel die Gesellschaft ihren Sitz hat. Das Ergebnis `ja` heißt: Die Vorschrift trägt die Ernennung;
    `nichtGedeckt` heißt nur: Die Vorschrift trägt sie nicht (nicht „unzulässig“; die Vorschrift sagt nichts über die Ernennung ohne wichtigen Grund). Kleene-Verknüpfung: ein feststehendes Fehlen einer Voraussetzung schlägt offene Wertungen.
    @key p146/abs2/satz1 -/
def gerichtlicheErnennung (l : Lesart) (a : Antragsteller) (wichtigerGrund : Wertung) (imSprengelDesSitzes : Bool) : Deckung :=
  Deckung.ofWertung (Wertung.und (Wertung.ofBool imSprengelDesSitzes) (Wertung.und (beteiligter l a) wichtigerGrund))

/-- § 146 Abs 2 Satz 1 zweiter Halbsatz: Das Gericht kann „in einem solchen Falle“ auch Personen zu Liquidatoren ernennen, die nicht zu den Gesellschaftern gehören: Die Deckung für den Nichtgesellschafter besteht genau unter den Voraussetzungen der gerichtlichen Ernennung
    (Antrag eines Beteiligten, wichtiger Grund, Sitzgericht); der Halbsatz erweitert nur den Kreis der Ernennbaren.
    @key p146/abs2/satz1 -/
def nichtGesellschafterErnennbar (l : Lesart) (a : Antragsteller) (wichtigerGrund : Wertung) (imSprengelDesSitzes : Bool) : Deckung :=
  gerichtlicheErnennung l a wichtigerGrund imSprengelDesSitzes

/-- Wer an Stelle des Gesellschafters Liquidator ist. -/
inductive Vertreter where
  /-- Der Insolvenzverwalter tritt an die Stelle des Gesellschafters. -/
  | insolvenzverwalter
  /-- Die Vorschrift sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Lage des Insolvenzverfahrens über das Vermögen eines Gesellschafters. -/
inductive Insolvenzlage where
  /-- Das Konkursverfahren ist eröffnet. -/
  | konkursEroeffnet
  /-- Das Sanierungsverfahren ist eröffnet und dem Gesellschafter die Eigenverwaltung entzogen. -/
  | sanierungOhneEigenverwaltung
  /-- Das Sanierungsverfahren ist mit Eigenverwaltung eröffnet. -/
  | sanierungMitEigenverwaltung
  /-- Kein Insolvenzverfahren. -/
  | keines
  deriving DecidableEq, Repr

/-- § 146 Abs 3: Bei Konkurs oder bei Sanierungsverfahren mit entzogener Eigenverwaltung tritt der Insolvenzverwalter an die Stelle des Gesellschafters; für die anderen Fälle sagt der Absatz nichts.
    @key p146/abs3 -/
def anStelleDesGesellschafters (l : Insolvenzlage) : Vertreter :=
  match l with
  | .konkursEroeffnet | .sanierungOhneEigenverwaltung => .insolvenzverwalter
  | .sanierungMitEigenverwaltung | .keines => .nichtGeregelt

/-! ## § 147: Abberufung -/

/-- § 147 (erster Halbsatz): Die Abberufung durch einstimmigen Beschluss der Beteiligten: `ja`, wenn alle Beteiligten zustimmen; `nein`, wenn ein Beteiligter widerspricht; sonst (Enthaltung oder nicht abgegebene Stimme) `offen`. Ohne Beteiligte `offen`.
    @key p147/t1 -/
def abberufungDurchBeschluss (beteiligte dafuer dagegen : Nat) : Wertung :=
  if beteiligte = 0 then .offen
  else if 0 < dagegen then .nein
  else if dafuer = beteiligte then .ja
  else .offen

/-- Wer über die Abberufung aus wichtigem Grund entscheidet. -/
inductive Organ where
  /-- Das staatliche Gericht. -/
  | staatlichesGericht
  /-- Ein Schiedsgericht. -/
  | schiedsgericht
  deriving DecidableEq, Repr

/-- § 147 (zweiter Halbsatz) und RS0133279: Auf Antrag eines Beteiligten kann das Gericht aus wichtigen Gründen abberufen; die Übertragung dieser Befugnis an ein Schiedsgericht ist nicht zulässig (`nichtGedeckt`).
    Fehlt feststehend Antrag oder wichtiger Grund, trägt die Vorschrift die gerichtliche Abberufung nicht (`nichtGedeckt`), sagt aber nicht, dass sie unzulässig ist.
    @key p147/t1 -/
def abberufungDurchGericht (o : Organ) (antragEinesBeteiligten wichtigerGrund : Wertung) : Deckung :=
  match o with
  | .schiedsgericht => .nichtGedeckt
  | .staatlichesGericht => Deckung.ofWertung (Wertung.und antragEinesBeteiligten wichtigerGrund)

/-- RS0060068: Ist infolge der Uneinigkeit der Liquidatoren eine ordnungsgemäße Beendigung der Abwicklung ohne Nachteil des antragstellenden Gesellschafters nicht gewährleistet, liegt ein wichtiger Grund vor (`ja`); für andere Umstände sagt der Rechtssatz nichts (`offen`). -/
def wichtigerGrundAbberufung (uneinigkeitDerLiquidatoren ordnungsgemaesseBeendigungOhneNachteilNichtGewaehrleistet : Bool) : Wertung :=
  if uneinigkeitDerLiquidatoren && ordnungsgemaesseBeendigungOhneNachteilNichtGewaehrleistet then .ja else .offen

/-! ## § 148: Anmeldung der Liquidatoren -/

/-- Vorgang, der im Firmenbuch einzutragen ist. -/
inductive Vorgang where
  /-- Bestellung durch Beschluss der Gesellschafter oder durch den Gesellschaftsvertrag. -/
  | bestellungDurchGesellschafterOderVertrag
  /-- Bestellung durch das Gericht. -/
  | bestellungDurchGericht
  /-- Abberufung durch das Gericht. -/
  | abberufungDurchGericht
  /-- Jede andere Änderung in den Personen der Liquidatoren oder in ihrer Vertretungsmacht (auch die Abberufung durch Beschluss). -/
  | aenderungPersonenOderVertretungsmacht
  deriving DecidableEq, Repr

/-- Weg der Eintragung. -/
inductive Eintragungsweg where
  /-- Anmeldung durch einen Kreis. -/
  | anmeldung (kreis : Anmeldekreis)
  /-- Von Amts wegen. -/
  | vonAmtswegen
  deriving DecidableEq, Repr

/-- § 148 Abs 1 Satz 1 und 2, Abs 2: Die Liquidatoren und jede Änderung in ihren Personen oder in ihrer Vertretungsmacht sind von sämtlichen Gesellschaftern zur Eintragung anzumelden; die Eintragung gerichtlich bestellter Liquidatoren und die der gerichtlichen Abberufung geschieht von Amts wegen.
    @key p148/abs1/satz1
    @key p148/abs1/satz2
    @key p148/abs2 -/
def eintragungsweg (v : Vorgang) : Eintragungsweg :=
  match v with
  | .bestellungDurchGericht | .abberufungDurchGericht => .vonAmtswegen
  | .bestellungDurchGesellschafterOderVertrag | .aenderungPersonenOderVertretungsmacht => .anmeldung .saemtlicheGesellschafter

/-- § 148 Abs 1 Satz 3: Im Fall des Todes eines Gesellschafters kann die Eintragung auch ohne Mitwirkung der Erben erfolgen, wenn anzunehmen ist, dass die Anmeldung den Tatsachen entspricht, soweit besondere Hindernisse entgegenstehen
    (gleich gebaut wie § 143 Abs 3: `ja` nur bei beiden Voraussetzungen, sonst `offen`; ohne Todesfall sagt Satz 3 nichts, `offen`).
    @key p148/abs1/satz3 -/
def eintragungOhneErbenLiquidator (todEinesGesellschafters : Bool) (anmeldungEntsprichtTatsachen besondereHindernisse : Wertung) : Wertung :=
  if todEinesGesellschafters then eintragungOhneErben anmeldungEntsprichtTatsachen besondereHindernisse else .offen

/-- § 148 Abs 3: Die Liquidatoren haben ihre Namensunterschrift zur Aufbewahrung bei Gericht zu zeichnen: Zeichnungspflichtig sind alle Liquidatoren (wie § 107 Abs 2 bei der Anmeldung der Gesellschaft: `OGAnmeldungBeteiligung.zeichnungspflichtige`, hier mit dem Merkmal „ist Liquidator“ für jeden).
    @key p148/abs3 -/
def liquidatorenZeichnungspflichtig (liquidatoren : List Nat) : List Nat :=
  AustrianLawLean.UGB.OGAnmeldungBeteiligung.zeichnungspflichtige (liquidatoren.map (fun l => (l, true)))

/-! ## § 149: Rechte und Pflichten der Liquidatoren -/

/-- Handlung der Liquidatoren. -/
inductive Handlung where
  /-- Die laufenden Geschäfte beenden. -/
  | laufendeGeschaefteBeenden
  /-- Die Forderungen einziehen. -/
  | forderungenEinziehen
  /-- Das übrige Vermögen in Geld umsetzen. -/
  | vermoegenInGeldUmsetzen
  /-- Die Gläubiger befriedigen. -/
  | glaeubigerBefriedigen
  /-- Ein neues Geschäft eingehen; `zurBeendigungSchwebender` sagt, ob es der Beendigung schwebender Geschäfte dient. -/
  | neuesGeschaeft (zurBeendigungSchwebender : Bool)
  /-- Die Gesellschaft gerichtlich vertreten. -/
  | gerichtlichVertreten
  /-- Die Gesellschaft außergerichtlich vertreten. -/
  | aussergerichtlichVertreten
  /-- Jede andere Handlung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 149 Abs 1 Satz 1 und 2: Die Liquidatoren haben die laufenden Geschäfte zu beenden, die Forderungen einzuziehen, das übrige Vermögen in Geld umzusetzen und die Gläubiger zu befriedigen; zur Beendigung schwebender Geschäfte können sie auch neue Geschäfte eingehen;
    sie vertreten die Gesellschaft gerichtlich und außergerichtlich: `ja`. Für andere neue Geschäfte und sonstige Handlungen sagt die Vorschrift nichts (`offen`, nicht `nein`).
    @key p149/abs1/satz1
    @key p149/abs1/satz2 -/
def liquidatorenBefugt (h : Handlung) : Wertung :=
  match h with
  | .laufendeGeschaefteBeenden | .forderungenEinziehen | .vermoegenInGeldUmsetzen | .glaeubigerBefriedigen => .ja
  | .neuesGeschaeft true => .ja
  | .neuesGeschaeft false => .offen
  | .gerichtlichVertreten | .aussergerichtlichVertreten => .ja
  | .sonstige => .offen

/-- § 149 Abs 2 Satz 1 und 2: Den Gesellschaftern sind die der Gesellschaft zur Benutzung überlassenen Gegenstände zurückzugeben; für durch Zufall abhanden gekommene oder verschlechterte kein Ersatz (wie § 137 Abs 1: `ueberlassenerGegenstand`).
    @key p149/abs2/satz1
    @key p149/abs2/satz2 -/
def gegenstandInLiquidation (z : GegenstandZustand) : GegenstandFolge := ueberlassenerGegenstand z

/-- RS0074939: Das Befriedigungs- und Zurückbehaltungsgebot der §§ 149, 155 ist bei der GmbH & Co KG im eigentlichen Sinn zwingendes Recht (`ja`); für andere Gesellschaften sagt der Rechtssatz nichts (`offen`). -/
def gebotZwingend (gmbhCoKgImEigentlichenSinn : Bool) : Wertung := if gmbhCoKgImEigentlichenSinn then .ja else .offen

/-! ## § 150: Mehrere Liquidatoren -/

/-- Regel der Vertretung durch mehrere Liquidatoren. -/
inductive Vertretungsregel where
  /-- Gemeinschaftlich durch alle Liquidatoren (gesetzlicher Regelfall). -/
  | gemeinschaft
  /-- Jeder Liquidator allein (bestimmt). -/
  | einzeln
  /-- Je zwei Liquidatoren gemeinsam (RS0131959). -/
  | jeZwei
  deriving DecidableEq, Repr

/-- § 150 Abs 1 und Abs 2 Satz 1 mit RS0131959: Mehrere Liquidatoren können die zur Liquidation gehörenden Handlungen nur in Gemeinschaft vornehmen, sofern nicht bestimmt ist, dass sie einzeln handeln können; sie können einzelne von ihnen zu bestimmten Geschäften ermächtigen.
    `handelnde` Liquidatoren von `liquidatoren` handeln; `ermaechtigt` sagt, ob die Handelnden für das Geschäft von den anderen ermächtigt sind. Unmögliche Zahlen (null Handelnde oder mehr Handelnde als Liquidatoren) geben `offen`.
    @key p150/abs1
    @key p150/abs2/satz1 -/
def handelnWirksam (r : Vertretungsregel) (liquidatoren handelnde : Nat) (ermaechtigt : Bool) : Wertung :=
  if handelnde = 0 || liquidatoren < handelnde then .offen
  else match r with
    | .einzeln => .ja
    | .gemeinschaft => if handelnde = liquidatoren || ermaechtigt then .ja else .nein
    | .jeZwei => if 2 ≤ handelnde || ermaechtigt then .ja else .nein

/-- § 150 Abs 1 letzter Halbsatz: Die Bestimmung, dass die Liquidatoren einzeln handeln können, ist zur Eintragung anzumelden (`ja`); für den gesetzlichen Regelfall und für die Bestimmung je zwei (Rechtsprechung, nicht Wortlaut) sagt der Halbsatz nichts (`offen`).
    @key p150/abs1 -/
def anmeldepflichtigeBestimmung (r : Vertretungsregel) : Wertung :=
  match r with
  | .einzeln => .ja
  | .gemeinschaft => .offen
  | .jeZwei => .offen

/-- § 150 Abs 2 Satz 2 mit § 125 Abs 2 Satz 3 UGB: Ist der Gesellschaft gegenüber eine Willenserklärung abzugeben, genügt jedenfalls die Abgabe gegenüber einem der zur Mitwirkung bei der Vertretung befugten Liquidatoren (`ja`); ohne einen solchen Adressaten sagt die Vorschrift nichts (`offen`).
    @key p150/abs2/satz2 -/
def empfangGenuegt (erklaertGegenuebertBefugtenLiquidatoren : Nat) : Wertung := if 1 ≤ erklaertGegenuebertBefugtenLiquidatoren then .ja else .offen

/-- RS0049011: Ist einer von zwei kollektivvertretungsbefugten Liquidatoren durch Interessenkollision nicht mehr befugt, führt das nicht zur aktiven Alleinvertretungsbefugnis des verbliebenen (`nein`); für andere Lagen sagt der Rechtssatz nichts (`offen`). -/
def verbliebenerAlleinvertretungsbefugt (r : Vertretungsregel) (liquidatoren durchKollisionVerhindert : Nat) : Wertung :=
  if r = .gemeinschaft && liquidatoren = 2 && durchKollisionVerhindert = 1 then .nein else .offen

/-! ## Sätze -/

/-- § 145: Die Fälle des Abs 1 und 2 an Beispielen (beidseitig: andere Art, Insolvenz, Abs 2 mit und ohne Zustimmung). -/
theorem liquidations_beispiele :
    liquidationsLage ⟨false, none, false, false⟩ = .liquidation ∧ liquidationsLage ⟨true, none, false, false⟩ = .unterbleibt ∧
    liquidationsLage ⟨false, some (.konkurseroeffnung true), false, false⟩ = .unterbleibt ∧
    liquidationsLage ⟨true, none, true, false⟩ = .liquidation ∧ liquidationsLage ⟨true, none, true, true⟩ = .unterbleibt ∧
    liquidationsLage ⟨false, none, true, true⟩ = .liquidation ∧ liquidationsLage ⟨false, some (.konkurseroeffnung true), true, false⟩ = .offen ∧
    liquidationsLage ⟨false, some (.konkurseroeffnung true), true, true⟩ = .unterbleibt := by decide

/-- § 145 Abs 1 und § 131 Z 3: „Insolvenzverfahren eröffnet“ ist weiter als „Konkursverfahren“. Abänderung und Aufhebung mangels Vermögens ergeben `offen`, nicht positiv `liquidation`; die Nichteröffnung mangels Vermögens lässt die Liquidation stattfinden. Mit anderer Vereinbarung unterbleibt sie in jedem Fall. -/
theorem liquidation_andere_insolvenzformen :
    liquidationsLage ⟨false, some .abaenderungSanierungInKonkurs, false, false⟩ = .offen ∧
    liquidationsLage ⟨false, some (.nichteroeffnungMangelsVermoegen true), false, false⟩ = .liquidation ∧
    liquidationsLage ⟨false, some (.aufhebungMangelsVermoegen true), false, false⟩ = .offen ∧
    liquidationsLage ⟨true, some .abaenderungSanierungInKonkurs, false, false⟩ = .unterbleibt ∧
    liquidationsLage ⟨false, some .abaenderungSanierungInKonkurs, true, true⟩ = .offen := by decide

/-- § 145 Abs 2: Ohne Zustimmung des Verwalters unterbleibt die Liquidation in den Fällen des Abs 2 nie, es sei denn, der Wortlaut lässt es offen (Insolvenz über die Gesellschaft). -/
theorem abs2_ohne_zustimmung_nie_unterbleibt (andere : Bool) (insolvenz : Option Insolvenzereignis) :
    liquidationsLage ⟨andere, insolvenz, true, false⟩ ≠ .unterbleibt := by
  cases andere <;> rcases insolvenz with _ | e <;> try cases e
  all_goals simp [liquidationsLage, Aufloesung.insolvenzverfahrenEroeffnet]

/-- § 146 Abs 1: Ohne Übertragung alle Gesellschafter; Vertreter der Erben ab zwei Erben. -/
theorem liquidatoren_beispiele :
    liquidatorenNachGesetz false = .saemtlicheGesellschafter ∧ liquidatorenNachGesetz true = .uebertragenePersonen ∧
    gemeinsamerVertreterZuBestellen 2 = some true ∧ gemeinsamerVertreterZuBestellen 1 = none ∧ gemeinsamerVertreterZuBestellen 0 = none := by decide

/-- Lesarten zu § 146 Abs 2 Satz 2: Der Interessent an der Verwertung ist nach dem Wortlaut `offen`, nach der Rechtsprechung `ja`; Gesellschafter und Verwalter sind nach beiden Beteiligte. -/
theorem beteiligter_lesarten :
    beteiligter .wortlaut .interessentAnVerwertung = .offen ∧ beteiligter .rechtsprechung .interessentAnVerwertung = .ja ∧
    beteiligter .wortlaut .gesellschafter = .ja ∧ beteiligter .rechtsprechung .gesellschafter = .ja ∧
    beteiligter .wortlaut .verwalterNach338EO = .ja ∧ beteiligter .rechtsprechung .verwalterNach338EO = .ja ∧
    beteiligter .wortlaut .sonstiger = .offen ∧ beteiligter .rechtsprechung .sonstiger = .offen := by decide

/-- § 146 Abs 2 Satz 1: Feststehendes Fehlen schlägt Offenes (Kleene): Fehlt die Zuständigkeit des Sitzgerichts oder der wichtige Grund, ist die Ernennung nicht gedeckt, auch wenn der Antragsteller offen ist; alles erfüllt: gedeckt.
    Der Nichtgesellschafter ist unter denselben Voraussetzungen ernennbar, nicht unbedingt. -/
theorem ernennung_kleene :
    gerichtlicheErnennung .wortlaut .gesellschafter .ja true = .gedeckt ∧ gerichtlicheErnennung .wortlaut .gesellschafter .ja false = .nichtGedeckt ∧
    gerichtlicheErnennung .wortlaut .gesellschafter .nein true = .nichtGedeckt ∧ gerichtlicheErnennung .wortlaut .interessentAnVerwertung .nein true = .nichtGedeckt ∧
    gerichtlicheErnennung .wortlaut .interessentAnVerwertung .ja false = .nichtGedeckt ∧ gerichtlicheErnennung .wortlaut .interessentAnVerwertung .ja true = .offen ∧
    gerichtlicheErnennung .rechtsprechung .interessentAnVerwertung .ja true = .gedeckt ∧
    nichtGesellschafterErnennbar .wortlaut .gesellschafter .ja true = .gedeckt ∧ nichtGesellschafterErnennbar .wortlaut .gesellschafter .nein true = .nichtGedeckt ∧
    nichtGesellschafterErnennbar .wortlaut .gesellschafter .offen true = .offen := by decide

/-- § 146 Abs 3: Konkurs und Sanierungsverfahren ohne Eigenverwaltung: Insolvenzverwalter; sonst nichts geregelt. -/
theorem liquid_insolvenz_beispiele :
    anStelleDesGesellschafters .konkursEroeffnet = .insolvenzverwalter ∧ anStelleDesGesellschafters .sanierungOhneEigenverwaltung = .insolvenzverwalter ∧
    anStelleDesGesellschafters .sanierungMitEigenverwaltung = .nichtGeregelt ∧ anStelleDesGesellschafters .keines = .nichtGeregelt := by decide

/-- § 147: Einstimmigkeit beidseitig: alle dafür `ja`; eine Gegenstimme `nein`; Enthaltung `offen`. -/
theorem abberufung_beschluss_beispiele :
    abberufungDurchBeschluss 3 3 0 = .ja ∧ abberufungDurchBeschluss 3 2 1 = .nein ∧ abberufungDurchBeschluss 3 2 0 = .offen ∧
    abberufungDurchBeschluss 0 0 0 = .offen ∧ abberufungDurchBeschluss 3 0 3 = .nein := by decide

/-- § 147 mit RS0133279 und RS0060068: Das Schiedsgericht kann nie abberufen; das staatliche Gericht braucht Antrag und wichtigen Grund (sonst ist die Abberufung durch das Gericht nicht gedeckt, nicht „unzulässig“); die Uneinigkeit der Liquidatoren mit Nachteil ist ein wichtiger Grund. -/
theorem abberufung_gericht_beispiele :
    abberufungDurchGericht .schiedsgericht .ja .ja = .nichtGedeckt ∧ abberufungDurchGericht .staatlichesGericht .ja .ja = .gedeckt ∧
    abberufungDurchGericht .staatlichesGericht .ja .nein = .nichtGedeckt ∧ abberufungDurchGericht .staatlichesGericht .offen .ja = .offen ∧
    wichtigerGrundAbberufung true true = .ja ∧ wichtigerGrundAbberufung true false = .offen ∧ wichtigerGrundAbberufung false true = .offen := by decide

/-- § 148: Die Bestellung durch die Gesellschafter und jede Änderung wird von sämtlichen Gesellschaftern angemeldet, die gerichtliche Bestellung und Abberufung von Amts wegen eingetragen; Tod: ohne Erben nur bei beiden Voraussetzungen. -/
theorem liquidator_eintragung_beispiele :
    eintragungsweg .bestellungDurchGesellschafterOderVertrag = .anmeldung .saemtlicheGesellschafter ∧
    eintragungsweg .aenderungPersonenOderVertretungsmacht = .anmeldung .saemtlicheGesellschafter ∧
    eintragungsweg .bestellungDurchGericht = .vonAmtswegen ∧ eintragungsweg .abberufungDurchGericht = .vonAmtswegen ∧
    eintragungOhneErbenLiquidator true .ja .ja = .ja ∧ eintragungOhneErbenLiquidator true .ja .nein = .offen ∧ eintragungOhneErbenLiquidator true .nein .ja = .offen ∧
    eintragungOhneErbenLiquidator false .ja .ja = .offen := by decide

/-- § 148 Abs 3: Zeichnungspflichtig sind alle Liquidatoren. -/
theorem liquidator_zeichnung_beispiele :
    liquidatorenZeichnungspflichtig [1, 2, 3] = [1, 2, 3] ∧ liquidatorenZeichnungspflichtig [] = [] := by decide

/-- § 149: Die aufgezählten Aufgaben und das neue Geschäft zur Beendigung sind Befugnisse (`ja`); ein anderes neues Geschäft oder eine sonstige Handlung ist `offen`, nie `nein`. -/
theorem befugnis_beispiele :
    liquidatorenBefugt .laufendeGeschaefteBeenden = .ja ∧ liquidatorenBefugt .forderungenEinziehen = .ja ∧ liquidatorenBefugt .vermoegenInGeldUmsetzen = .ja ∧
    liquidatorenBefugt .glaeubigerBefriedigen = .ja ∧ liquidatorenBefugt (.neuesGeschaeft true) = .ja ∧ liquidatorenBefugt (.neuesGeschaeft false) = .offen ∧
    liquidatorenBefugt .gerichtlichVertreten = .ja ∧ liquidatorenBefugt .aussergerichtlichVertreten = .ja ∧ liquidatorenBefugt .sonstige = .offen := by decide

/-- § 149 Abs 2 ist § 137 Abs 1: dieselbe Folge für überlassene Gegenstände. -/
theorem gegenstand_wie_137 (z : GegenstandZustand) : gegenstandInLiquidation z = ueberlassenerGegenstand z := rfl

/-- RS0074939: Bei der GmbH & Co KG im eigentlichen Sinn zwingend, sonst offen. -/
theorem gebot_zwingend_beispiele : gebotZwingend true = .ja ∧ gebotZwingend false = .offen := by decide

/-- § 150 und RS0131959: Gemeinschaft (alle drei, nur zwei ohne Ermächtigung, mit Ermächtigung), einzeln, je zwei; unmögliche Zahlen `offen`. -/
theorem handeln_beispiele :
    handelnWirksam .gemeinschaft 3 3 false = .ja ∧ handelnWirksam .gemeinschaft 3 2 false = .nein ∧ handelnWirksam .gemeinschaft 3 1 true = .ja ∧
    handelnWirksam .einzeln 3 1 false = .ja ∧ handelnWirksam .jeZwei 3 2 false = .ja ∧ handelnWirksam .jeZwei 3 1 false = .nein ∧ handelnWirksam .jeZwei 3 1 true = .ja ∧
    handelnWirksam .gemeinschaft 1 1 false = .ja ∧ handelnWirksam .gemeinschaft 3 0 false = .offen ∧ handelnWirksam .gemeinschaft 3 4 true = .offen := by decide

/-- § 150 Abs 1: Die Bestimmung des Einzelhandelns ist anzumelden, für den Regelfall und für je zwei sagt der Halbsatz nichts. Abs 2 Satz 2: Empfang bei einem Liquidator genügt. -/
theorem anmeldung_empfang_beispiele :
    anmeldepflichtigeBestimmung .einzeln = .ja ∧ anmeldepflichtigeBestimmung .gemeinschaft = .offen ∧ anmeldepflichtigeBestimmung .jeZwei = .offen ∧
    empfangGenuegt 1 = .ja ∧ empfangGenuegt 3 = .ja ∧ empfangGenuegt 0 = .offen := by decide

/-- RS0049011: Bei zwei Gemeinschaftsvertretern, von denen einer verhindert ist, nicht allein vertretungsbefugt; sonst offen. -/
theorem kollision_beispiele :
    verbliebenerAlleinvertretungsbefugt .gemeinschaft 2 1 = .nein ∧ verbliebenerAlleinvertretungsbefugt .gemeinschaft 3 1 = .offen ∧
    verbliebenerAlleinvertretungsbefugt .einzeln 2 1 = .offen ∧ verbliebenerAlleinvertretungsbefugt .gemeinschaft 2 0 = .offen := by decide

end AustrianLawLean.UGB.LiquidationGesellschaft

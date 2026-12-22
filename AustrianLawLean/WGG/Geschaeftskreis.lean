import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.AnerkennungAufbau

/-!
# Geschäftskreis: Haupt- und Nebengeschäfte, Zustimmung der Landesregierung (§ 7 Abs 1 bis 4e WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 7 (`NOR40216868`). Das RIS führt die Bestimmung als Art. 1 § 7.

Zitate:
* **§ 7 WGG:**
  * § 7 Abs 1 Satz 1: „Die Bauvereinigung hat sich nach ihrem Genossenschaftsvertrag (Gesellschaftsvertrag, Satzung) und tatsächlich mit der Errichtung und Verwaltung von Wohnungen mit einer Nutzfläche von höchstens 150 m 2 mit normaler Ausstattung, von Eigenheimen mit höchstens zwei Wohnungen dieser Art und von Heimen sowie mit Sanierungen größeren Umfanges im Inland zu befassen und ihr Eigenkapital vornehmlich für diese Zwecke einzusetzen.“
  * § 7 Abs 1 Satz 2: „Diesfalls wird die Bauvereinigung im eigenen Namen und auf eigene Rechnung tätig.“
  * § 7 Abs 1 Satz 3: „Mit der Errichtung und Verwaltung zusammenhängende Geschäfte und Tätigkeiten können auch für andere gemeinnützige Bauvereinigungen vorgenommen werden.“
  * § 7 Abs 1 Satz 4: „Die Verwaltung schließt alle Maßnahmen der Gebäudebewirtschaftung einschließlich deren Finanzierung, insbesondere die Instandhaltung und Instandsetzung samt der Errichtung von Hauswerkstätten zur Durchführung kleinerer Instandhaltungs- und Instandsetzungsarbeiten im Umfang des nötigen Bedarfs sowie die befugte Ausstellung von Energieausweisen und die Verbesserung mit ein.“
  * § 7 Abs 1a Satz 1: „Zu den Hauptgeschäften einer Bauvereinigung gehören auch:“
  * § 7 Abs 1a Z 1: „alle Rechtsgeschäfte, die mit der Errichtung, Erwerbung, Finanzierung und Überlassung ihrer Bauten und Anlagen in dem üblichen Rahmen ordnungsmäßiger Wohnungswirtschaft zusammenhängen, insbesondere der Erwerb, die Belastung und Übertragung von Grundstücken und Baurechten, der Erwerb von Grundstücken und deren Veräußerung oder die Übertragung im Baurecht an andere Bauvereinigungen, die Einräumung des Eigentums (Miteigentum, Wohnungseigentum) und die Aufnahme von Zwischenkrediten und Baudarlehen;“
  * § 7 Abs 1a Z 2: „alle Rechtsgeschäfte, die mit der nachträglichen Übertragung des Eigentums (Miteigentum, Wohnungseigentum) an Wohnungen und Geschäftsräumen an die bisherigen Mieter und sonstigen Nutzungsberechtigten gem. § 15c zusammenhängen.“
  * § 7 Abs 2: „Die Verwaltung erstreckt sich auch auf Wohnhäuser, Eigenheime, Wohn-, Geschäfts- und Büroräume, Gemeinschaftseinrichtungen, Einstellplätze (Garagen), Abstellplätze oder Heime, welche von einer gemeinnützigen Bauvereinigung, einer Beteiligungsgesellschaft gemäß § 7 Abs. 4 oder 4b, einer Gebietskörperschaft oder einem Unternehmen, das mindestens zu 50 vH im Eigentum einer Gebietskörperschaft steht, errichtet oder – sei es auch nur als Mehrheitseigentümer – erworben wurden.“
  * § 7 Abs 3 Satz 1: „Die Bauvereinigung hat überwiegend die in Abs. 1 bis 2 genannten Geschäfte zu betreiben.“
  * § 7 Abs 3 Satz 2: „Neben diesen Geschäften darf die Bauvereinigung unbeschadet des Abs. 4 nachfolgende Geschäfte im Inland betreiben:“
  * § 7 Abs 3 Z 1: „die Errichtung von Wohnungen und Eigenheimen im Sinne des Abs. 1 sowie von Heimen im fremden Namen;“
  * § 7 Abs 3 Z 2: „die Errichtung von Geschäftsräumen im eigenen oder fremden Namen im Zuge der Errichtung von Wohnungen, Eigenheimen oder Heimen, sofern die Nutzfläche (§ 16) aller Geschäftsräume eines Bauvorhabens ein Drittel der Gesamtnutzfläche nicht übersteigt oder, falls ein dieses Maß übersteigender Anteil an Geschäftsräumen baubehördlich vorgeschrieben ist, die Nutzflächen der Wohnungen überwiegen;“
  * § 7 Abs 3 Z 3: „die Errichtung von Einstellplätzen (Garagen) oder Abstellplätzen im eigenen oder fremden Namen, soweit sie überwiegend zur Befriedigung des Bedarfs der Benützer der in Abs. 1 oder in diesem Absatz genannten Räumlichkeiten dienen;“
  * § 7 Abs 3 Z 4: „die Errichtung, Erwerbung und den Betrieb von Gemeinschaftseinrichtungen (einschließlich Einrichtungen zur Erzeugung und Versorgung mit erneuerbarer Energie), die den Bewohnern der von der Bauvereinigung errichteten oder verwalteten Wohnungen dienen, einschließlich der von der Bauvereinigung zur Verwaltung benötigten Räumlichkeiten sowie die Errichtung und Erwerbung von Gemeinschaftseinrichtungen zur Befriedigung des Bedarfs der Wohnbevölkerung, soweit der Betrieb dieser Einrichtungen nicht den Bestimmungen der Gewerbeordnung 1994. unterliegt;“
  * § 7 Abs 3 Z 4a: „die Durchführung von anderen Maßnahmen zur Verbesserung des Wohnumfeldes; als solche gelten nur Maßnahmen, die zeitlich und räumlich in unmittelbarem Zusammenhang mit der Errichtung und Sanierung von Gebäuden oder Wohnhausanlagen stehen, vorwiegend deren Bewohnern dienen und für die eine Förderung aus öffentlichen Mitteln für den Wohnbau und die Wohnhaussanierung gewährt wird;“
  * § 7 Abs 3 Z 4b: „die Verwaltung von Baulichkeiten, die im Miteigentum der verwaltenden Bauvereinigung stehen oder an denen sie eine Sanierung größeren Umfanges durchgeführt hat oder deren Errichtung aus öffentlichen Mitteln gefördert wurde;“
  * § 7 Abs 3 Z 5: „die Übernahme von aus öffentlichen Mitteln geförderten Aufgaben der Wohnhaussanierung, von Maßnahmen der Stadt- oder Dorferneuerung insbesondere im Rahmen von Stadt- oder Dorferneuerungsplänen von Gemeinden und von Assanierungen und Aufgaben nach dem Stadterneuerungsgesetz BGBl. Nr. 287/1974;“
  * § 7 Abs 3 Z 6: „alle Rechtsgeschäfte, die – unter Bedachtnahme auf die Grundsätze des § 23 – mit der nachträglichen Übertragung des Eigentums (Miteigentum, Wohnungseigentum) an ihren Bauten und Anlagen zusammenhängen, sofern es sich nicht um Rechtsgeschäfte gemäß § 7 Abs. 1a Z 2 handelt und keine ausdrückliche Zustimmung der Landesregierung gemäß § 10a Abs. 1 lit. d und e erforderlich ist;“
  * § 7 Abs 3 Z 7: „die Entgegennahme von Geldern von Genossenschaftern, Gesellschaftern und Aktionären auch in Form von Darlehen, Einlagen und dergleichen;“
  * § 7 Abs 3 Z 8: „den Erwerb von Baustoffen und Ausstattungsgegenständen, die zur Errichtung von Baulichkeiten gemäß Abs. 1 und den Z. 1 und 2 dieses Absatzes oder zur Instandhaltung, Instandsetzung und Verbesserung von verwalteten Baulichkeiten bestimmt sind;“
  * § 7 Abs 3 Z 9: „die Beteiligung an gemeinnützigen Bauvereinigungen sowie die Mitgliedschaft bei nicht auf Gewinn ausgerichteten Vereinen, deren Tätigkeit die Förderung des Wohnungs- und Siedlungswesens zum Ziel hat.“
  * § 7 Abs 3 Z 10: „die Beteiligung an Kreditunternehmungen in der Rechtsform der Genossenschaft mit beschränkter Haftung, soweit sie im gegebenen Fall zur Kreditbeschaffung für die Bauvereinigung erforderlich ist, die Beteiligung an Wohnbaubanken gemäß § 1 Abs. 2 Z 1 lit. a des Bundesgesetzes über Steuerliche Sondermaßnahmen zur Förderung des Wohnbaus, BGBl. Nr. 253/1993, sowie die Beteiligung an Bausparkassen gemäß § 1 Abs. 1 des Bausparkassengesetzes, BGBl. Nr. 532/1993, und den Abschluss von Bausparverträgen als Bausparer, wobei bei allen Beteiligungen gemäß § 7 Abs. 3 keine übermäßige Kapitalbindung erfolgen darf;“
  * § 7 Abs 3 Z 11: „die Einrichtung von Stellen, die sich unentgeltlich mit der Auskunftserteilung über Bauvorhaben und über bestehende Bauten gemeinnütziger Bauvereinigungen und mit der Information von Wohnungsuchenden und Wohnungsinhabern (Mitgliedern) über rechtliche, technische und finanzielle Belange befassen;“
  * § 7 Abs 3 Z 12: „die Betreuung von Tochtergesellschaften gemäß Abs. 4b;“
  * § 7 Abs 3 Z 13: „die Zurverfügungstellung von Wohnraum im Sinne des § 1 Abs. 2 lit. 1a MRG.“
  * § 7 Abs 3a: „Auf Antrag der Bauvereinigung hat die Landesregierung im Zweifelsfall bescheidmäßig festzustellen, ob ein geplantes Geschäft oder eine geplante Beteiligung unter Abs. 1 bis 3 fällt oder nicht.“
  * § 7 Abs 4 Satz 1: „Andere im Rahmen ordnungsmäßiger Wirtschaftsführung notwendig werdende Geschäfte einer Bauvereinigung als die in den Abs. 1 bis 3 angeführten bedürfen der Zustimmung der Landesregierung.“
  * § 7 Abs 4 Satz 2: „Der Beteiligung einer gemeinnützigen Bauvereinigung an anderen als den in Abs. 3 Z. 9 und 10 angeführten Unternehmungen darf die Landesregierung nur zustimmen, wenn“
  * § 7 Abs 4 Z 1: „dies zur Durchführung der Aufgaben der Bauvereinigung erforderlich ist,“
  * § 7 Abs 4 Z 2: „die Unternehmung in der Rechtsform einer Kapitalgesellschaft errichtet ist und“
  * § 7 Abs 4 Z 3: „das Kapital der Bauvereinigung durch die Beteiligung nicht übermäßig gebunden wird sowie“
  * § 7 Abs 4 Z 4: „im Gesellschaftsvertrag sichergestellt ist, dass die Bestimmung des § 9a Abs. 2a eingehalten wird.“
  * § 7 Abs 4a: „Im Zusammenhang mit der Gebäudebewirtschaftung (Abs. 1 vierter Satz) erbrachte wohnungsbezogene Dienstleistungen, die vorwiegend den Bewohnern der von der Bauvereinigung verwalteten Wohnungen dienen, bedürfen nicht der Zustimmung der Landesregierung.“
  * § 7 Abs 4b Satz 1: „Die Beteiligung einer Bauvereinigung an anderen als den in Abs. 3 Z 9 und 10 angeführten Unternehmungen bedarf nicht der Zustimmung der Landesregierung, wenn“
  * § 7 Abs 4b Z 1: „die Unternehmung in der Rechtsform einer Gesellschaft mit beschränkter Haftung errichtet ist,“
  * § 7 Abs 4b Z 2: „die Gesellschaft ihren Geschäftskreis auf Tätigkeiten im Sinne der Abs. 1 bis 3 und 4a sowie einem Mutterunternehmen gemäß Z 3 ausdrücklich genehmigte Geschäfte gemäß Abs. 4 beschränkt, wobei die Beschränkung auf das Inland nicht und die Beschränkungen des § 7 Abs. 3 Z 4a zweiter Halbsatz dann nicht gelten, wenn es sich um öffentliche Auftraggeber handelt,“
  * § 7 Abs 4b Z 3: „die Mehrheit der Anteile im Eigentum der Bauvereinigung oder anderer Bauvereinigungen stehen und“
  * § 7 Abs 4b Z 4: „das Kapital der Bauvereinigung durch die Beteiligung nicht übermäßig gebunden wird sowie“
  * § 7 Abs 4b Z 5: „im Gesellschaftsvertrag sichergestellt ist, dass die Bestimmung des § 9a Abs. 2a eingehalten wird.“
  * § 7 Abs 4b Schlussteil: „Die Gesellschaft gilt diesfalls als Unternehmen im Sinne des § 1 Abs. 2 des Genossenschaftsrevisionsgesetzes 1997 der beteiligten Bauvereinigung(en).“
  * § 7 Abs 4c: „Alle gemäß § 6a Körperschaftsteuergesetz gestellten Anträge für Geschäfte und Beteiligungen gemäß Abs. 4 bis 4b sind von der Bauvereinigung unverzüglich dem Revisionsverband und die dazu ergangenen Bescheide sind von den Finanzbehörden unverzüglich dem Revisionsverband zu übermitteln.“
  * § 7 Abs 4d Satz 1: „Mit Geschäften gemäß Abs. 1 bis 3 artverwandte Maßnahmen zugunsten der sozialen Infrastruktur sind grundsätzlich genehmigungsfähig, wenn sie öffentlich finanziert, gefördert oder beauftragt sind.“
  * § 7 Abs 4d Satz 2: „Gleiches gilt für Beherbergungsbetriebe ohne touristische Nutzung gemäß § 20 Abs. 1 Z 1 lit. c sublit. aa die keine Heime im Sinne des § 2 Z 3 sind.“
  * § 7 Abs 4e Satz 1: „Der Bundesminister für Wirtschaft und Arbeit kann durch Verordnung nähere Bestimmungen zu Abs. 4 festlegen.“
  * § 7 Abs 4e Satz 2: „Vor Erlassung ist auch jeder Revisionsverband im Sinne des § 5 Abs. 1 zu hören.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die §§ 15c (Abs 1a Z 2), 20 Abs 1 Z 1 lit c sublit aa (Abs 4d) und 23 (Abs 3 Z 6) sind hier nur genannt.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, „WGG §7“, 27 Treffer, nur die ersten 10 gelesen). VwGH und VfGH nicht abgefragt.

Gerechnet (bei § 1 Abs 2): OGH RS0083235 nennt die Nebengeschäfte des § 7 Abs 3 als von der Gewerbeordnung ausgenommen (`AnerkennungAufbau.gewoAnwendbar1`).

Nicht übernommen:
* OGH **RS0116913** (`ECLI:AT:OGH0002:2002:RS0116913`, 5Ob149/02a): zu § 7 Abs 3 Z 6a in der Fassung vor der WRN 2002; Z 6a ist aufgehoben.
* OGH **RS0108936**, **RS0083878**, **RS0083305**, **RS0083311**, **RS0083313**, **RS0105671**: zu § 7 Abs 2 WGG 1940 (Mietzins und Kaufpreis früheren Rechts), nicht zum Geschäftskreis.
* OGH **RS0025359** (`ECLI:AT:OGH0002:1959:RS0025359`): »Die "Überlassung" erfolgt durch Einweisung zum bloßen Gebrauch durch Vermietung oder durch Abgabe zur genossenschaftlichen Nutzung.« (1959, früheres Recht; kein Kriterium in § 7 Abs 1a Z 1).
* OGH **RS0083869**, **RS0083324**: Aufteilung von Betriebskosten nach WGG 1940 und Nutzungsvertrag der Erben, nicht § 7.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 7 Abs 3 Z 2: ‚die Nutzflächen der Wohnungen überwiegen‘ sagt nicht, gegenüber den Geschäftsräumen oder gegenüber der Gesamtfläche; beide Lesarten werden gerechnet, bei Abweichung offen (`geschaeftsraeume_grenzen`).
* § 7 Abs 4b Z 2: Ob ‚wenn es sich um öffentliche Auftraggeber handelt‘ auch die Befreiung vom Inland bedingt, ist offen (`geschaeftskreis4b_beispiele`).
* § 7 Abs 4d Satz 2: Ob ‚Gleiches gilt‘ die Bedingung der öffentlichen Finanzierung, Förderung oder Beauftragung übernimmt, sagt der Text nicht; das Modell nimmt es an.
* § 7 Abs 3 Satz 2: ‚darf … betreiben‘ erlaubt die Ziffern; ein Geschäft außerhalb ist nicht verboten, sondern fällt unter Abs 4.
* § 7 Abs 3 Satz 1: Maß des Überwiegens nicht genannt.

## Befunde

* **Hauptgeschäfte (`objektNachAbs1_grenzen`):** Wohnungen bis 150 m², Eigenheime mit höchstens zwei solcher Wohnungen.
* **Nebengeschäfte (`nebengeschaeft3_beispiele`):** nur im Inland (`nebengeschaeft_ausland`); Beteiligungen der Z 9 und 10 ohne übermäßige Kapitalbindung.
* **Zustimmung (`zustimmbar_beispiele`, `zustimmungsfrei_beispiele`):** Abs 4 Satz 2 sind notwendige, Abs 4b hinreichende Bedingungen.

**Annahmen:** Flächen in Hundertstel Quadratmeter, Anteile in Hundertstel Prozent. In § 7 Abs 2 gelten die 50 vH je Gebietskörperschaft. ‚Mehrheit der Anteile‘ ist mehr als die Hälfte.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 211 Mutanten, 205 gültig, 196 getötet, 9 überlebt, 6 ungültig. Fünf vertauschen die Argumente von `Wertung.und` oder `Wertung.oder`. Vier sind gleichwertig, weil in beiden Lesartpaaren die engere Lesart die weitere einschließt (mehr als die Hälfte enthält mehr als die Geschäftsräume) und das Drittel an der Stelle schon verfehlt ist. `giltAlsUnternehmenGenRevG` erreicht das Werkzeug nicht; ein gezielter Mutant scheitert.

## Nicht modelliert

* @nicht-modelliert p7/abs3/satz1: Das Maß des Überwiegens (Umsatz, Zahl der Geschäfte, Kapital) nennt der Text nicht; eine Wertung ohne weitere Voraussetzung.
* @nicht-modelliert p7/abs4e/satz1: Verordnungsermächtigung ohne Voraussetzung, Zahl oder Frist.
* Die §§ 10a, 15c, 16 und 23, auf die verwiesen wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 1 bis 4e WGG | `objektNachAbs1_grenzen`, `geschaeftsraeume_grenzen`, `nebengeschaeft3_beispiele`, `zustimmbar_beispiele`, `zustimmungsfrei_beispiele`, `geschaeftskreis4b_beispiele`

namespace AustrianLawLean.WGG.Geschaeftskreis

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.AnerkennungAufbau (Ausstattung Heim normaleAusstattung istHeim alleVerbaendeAngehoert)

/-! ## § 7 Abs 1: Hauptgeschäfte -/

/-- Eine Sache, mit der sich die Bauvereinigung befasst. Flächen in Hundertstel Quadratmeter. -/
inductive Objekt7 where
  | wohnung (nutzflaeche : Nat) (ausstattung : Ausstattung)
  /-- Eigenheim mit den Nutzflächen seiner Wohnungen. -/
  | eigenheim (wohnungen : List Nat) (ausstattung : Ausstattung)
  | heim (h : Heim)
  /-- Sanierung größeren Umfanges. -/
  | sanierung (groesserenUmfanges : Wertung)

/-- § 7 Abs 1 Satz 1: Fällt das Objekt unter die genannten? Wohnungen höchstens 150 m², Eigenheime höchstens zwei solcher Wohnungen, Heime (§ 2 Z 3),
    Sanierungen größeren Umfanges; die Sache muss im Inland sein.

    @key p7/abs1/satz1 -/
def objektNachAbs1 (o : Objekt7) (inland : Bool) : Wertung :=
  if !inland then .nein
  else match o with
    | .wohnung n a => Wertung.und (Wertung.ofBool (decide (n ≤ 15000))) (normaleAusstattung a)
    | .eigenheim ws a =>
      Wertung.und (Wertung.ofBool (!ws.isEmpty && decide (ws.length ≤ 2) && ws.all (fun n => decide (n ≤ 15000)))) (normaleAusstattung a)
    | .heim h => istHeim h
    | .sanierung u => u

/-- § 7 Abs 1 Satz 1: Die Befassung muss nach Vertrag (Satzung) und tatsächlich bestehen, und das Eigenkapital ist vornehmlich dafür einzusetzen.

    @key p7/abs1/satz1 -/
def pflichtNachAbs1 (nachVertrag tatsaechlich eigenkapitalVornehmlich : Wertung) : Wertung :=
  Wertung.und nachVertrag (Wertung.und tatsaechlich eigenkapitalVornehmlich)

/-- Die Fläche von genau 150 m² gehört dazu, ein Hundertstel mehr nicht; drei Wohnungen sind zu viel. -/
theorem objektNachAbs1_grenzen :
    objektNachAbs1 (.wohnung 15000 ⟨.ja, false, false, false, .ja⟩) true = .ja ∧
    objektNachAbs1 (.wohnung 15001 ⟨.ja, false, false, false, .ja⟩) true = .nein ∧
    objektNachAbs1 (.wohnung 15000 ⟨.ja, false, false, false, .ja⟩) false = .nein ∧
    objektNachAbs1 (.wohnung 15000 ⟨.nein, false, false, false, .ja⟩) true = .nein ∧
    objektNachAbs1 (.eigenheim [15000, 15000] ⟨.ja, false, false, false, .ja⟩) true = .ja ∧
    objektNachAbs1 (.eigenheim [100, 15001] ⟨.ja, false, false, false, .ja⟩) true = .nein ∧
    objektNachAbs1 (.eigenheim [100, 100, 100] ⟨.ja, false, false, false, .ja⟩) true = .nein ∧
    objektNachAbs1 (.eigenheim [] ⟨.ja, false, false, false, .ja⟩) true = .nein ∧
    objektNachAbs1 (.heim ⟨.ja, ⟨.ja, false, false, false, .ja⟩, true, false⟩) true = .ja ∧
    objektNachAbs1 (.sanierung .ja) true = .ja ∧ objektNachAbs1 (.sanierung .offen) true = .offen := by decide

/-- Vertrag, Tatsache und Eigenkapitaleinsatz: jedes einzeln. -/
theorem pflichtNachAbs1_beispiele :
    pflichtNachAbs1 .ja .ja .ja = .ja ∧ pflichtNachAbs1 .nein .ja .ja = .nein ∧ pflichtNachAbs1 .ja .nein .ja = .nein ∧
    pflichtNachAbs1 .ja .ja .nein = .nein ∧ pflichtNachAbs1 .ja .offen .ja = .offen := by decide

/-- In wessen Namen und Rechnung die Errichtung geschieht. -/
inductive Namen7 where
  | eigen
  | fremd
  deriving DecidableEq, Repr

/-- § 7 Abs 1 Satz 2 und Abs 3 Z 1: Für die Geschäfte des Abs 1 wird die Bauvereinigung im eigenen Namen und auf eigene Rechnung tätig; die Errichtung
    im fremden Namen steht nicht dort, sondern unter Abs 3 Z 1. `name`: in wessen Namen, `rechnung`: auf wessen Rechnung.

    @key p7/abs1/satz2 -/
def errichtungNachAbs1 (name rechnung : Namen7) : Bool := name == .eigen && rechnung == .eigen

/-- Name und Rechnung je einzeln. -/
theorem errichtungNachAbs1_beispiele :
    errichtungNachAbs1 .eigen .eigen = true ∧ errichtungNachAbs1 .fremd .eigen = false ∧ errichtungNachAbs1 .eigen .fremd = false ∧
    errichtungNachAbs1 .fremd .fremd = false := by decide

/-- § 7 Abs 1 Satz 3: Zusammenhängende Geschäfte „können“ auch für andere gemeinnützige Bauvereinigungen vorgenommen werden: Befugnis; für andere
    Auftraggeber sagt der Satz nichts.

    @key p7/abs1/satz3 -/
def fuerAndereVornehmbar (zusammenhaengend : Wertung) (auftraggeberGemeinnuetzigeBauvereinigung : Bool) : Wertung :=
  if zusammenhaengend = .ja ∧ auftraggeberGemeinnuetzigeBauvereinigung = true then .ja else .offen

/-- Nur mit Zusammenhang und gemeinnützigem Auftraggeber bejaht. -/
theorem fuerAndere_beispiele :
    fuerAndereVornehmbar .ja true = .ja ∧ fuerAndereVornehmbar .ja false = .offen ∧ fuerAndereVornehmbar .nein true = .offen := by decide

/-- § 7 Abs 1 Satz 4: Maßnahmen der Verwaltung. -/
inductive Verwaltungsmassnahme where
  | finanzierungDerBewirtschaftung
  | instandhaltung
  | instandsetzung
  /-- Errichtung von Hauswerkstätten für kleinere Arbeiten, „im Umfang des nötigen Bedarfs“. -/
  | hauswerkstatt (imUmfangDesBedarfs : Wertung)
  /-- Ausstellung eines Energieausweises. -/
  | energieausweis (befugt : Bool)
  | verbesserung
  /-- Eine nicht genannte Maßnahme der Gebäudebewirtschaftung. -/
  | sonstigeBewirtschaftung (gehoertDazu : Wertung)

/-- § 7 Abs 1 Satz 4: Schließt die Verwaltung die Maßnahme ein? Genannt sind Finanzierung, Instandhaltung und Instandsetzung samt Hauswerkstätten,
    die befugte Ausstellung von Energieausweisen und die Verbesserung; „insbesondere“ lässt Weiteres zu.

    @key p7/abs1/satz4 -/
def inVerwaltungEingeschlossen : Verwaltungsmassnahme → Wertung
  | .finanzierungDerBewirtschaftung | .instandhaltung | .instandsetzung | .verbesserung => .ja
  | .hauswerkstatt u => if u = .ja then .ja else .offen
  | .energieausweis befugt => if befugt then .ja else .offen
  | .sonstigeBewirtschaftung g => g

/-- Die genannten Maßnahmen und die Bedingungen der zwei beschränkten. -/
theorem verwaltung7_beispiele :
    inVerwaltungEingeschlossen .finanzierungDerBewirtschaftung = .ja ∧ inVerwaltungEingeschlossen .instandhaltung = .ja ∧
    inVerwaltungEingeschlossen .instandsetzung = .ja ∧ inVerwaltungEingeschlossen .verbesserung = .ja ∧
    inVerwaltungEingeschlossen (.hauswerkstatt .ja) = .ja ∧ inVerwaltungEingeschlossen (.hauswerkstatt .nein) = .offen ∧
    inVerwaltungEingeschlossen (.energieausweis true) = .ja ∧ inVerwaltungEingeschlossen (.energieausweis false) = .offen ∧
    inVerwaltungEingeschlossen (.sonstigeBewirtschaftung .nein) = .nein := by decide

/-! ## § 7 Abs 1a: weitere Hauptgeschäfte -/

/-- Ein Rechtsgeschäft zu den Bauten und Anlagen der Bauvereinigung. -/
inductive Hauptgeschaeft1a where
  /-- Z 1: zusammenhängend mit Errichtung, Erwerbung, Finanzierung oder Überlassung. -/
  | zusammenhaengend (imUeblichenRahmen : Wertung)
  /-- Z 2: nachträgliche Übertragung an bisherige Mieter oder Nutzungsberechtigte nach § 15c. -/
  | uebertragungAnBisherigeNutzer (nach15c : Bool)
  | anderes

/-- § 7 Abs 1a: Gehört das Geschäft zu den Hauptgeschäften? Die Ziffern zählen auf („auch“); für anderes sagt der Absatz nichts.

    @key p7/abs1a/satz1
    @key p7/abs1a/z1
    @key p7/abs1a/z2 -/
def hauptgeschaeftNach1a : Hauptgeschaeft1a → Wertung
  | .zusammenhaengend r => if r = .ja then .ja else .offen
  | .uebertragungAnBisherigeNutzer n => if n then .ja else .offen
  | .anderes => .offen

/-- Beide Ziffern. -/
theorem hauptgeschaeft1a_beispiele :
    hauptgeschaeftNach1a (.zusammenhaengend .ja) = .ja ∧ hauptgeschaeftNach1a (.zusammenhaengend .nein) = .offen ∧
    hauptgeschaeftNach1a (.uebertragungAnBisherigeNutzer true) = .ja ∧ hauptgeschaeftNach1a (.uebertragungAnBisherigeNutzer false) = .offen ∧
    hauptgeschaeftNach1a .anderes = .offen := by decide

/-! ## § 7 Abs 2: Verwaltung fremd errichteter Baulichkeiten -/

/-- Was verwaltet wird. -/
inductive Verwaltungsgegenstand where
  | wohnhaus
  | eigenheim
  | wohnraum
  | geschaeftsraum
  | bueroraum
  | gemeinschaftseinrichtung
  | einstellplatz
  | abstellplatz
  | heim
  | sonstiger
  deriving DecidableEq, Repr

/-- Von wem errichtet oder (auch nur als Mehrheitseigentümer) erworben. -/
inductive Herkunft7 where
  | gemeinnuetzigeBauvereinigung
  /-- Beteiligungsgesellschaft nach § 7 Abs 4 oder 4b. -/
  | beteiligungsgesellschaft
  | gebietskoerperschaft
  /-- Unternehmen mit diesem Anteil (Hundertstel Prozent) im Eigentum einer Gebietskörperschaft. -/
  | unternehmen (anteilGebietskoerperschaft : Nat)
  | sonstige
  deriving DecidableEq, Repr

/-- § 7 Abs 2: Erstreckt sich die Verwaltung auch auf diese Baulichkeit? Das „mindestens zu 50 vH“ gilt je Gebietskörperschaft („einer“). Für andere
    Baulichkeiten sagt der Absatz nichts.

    @key p7/abs2 -/
def verwaltungErstrecktSich (g : Verwaltungsgegenstand) (h : Herkunft7) : Wertung :=
  let herkunftPasst : Bool := match h with
    | .gemeinnuetzigeBauvereinigung | .beteiligungsgesellschaft | .gebietskoerperschaft => true
    | .unternehmen a => decide (5000 ≤ a)
    | .sonstige => false
  if g != .sonstiger && herkunftPasst then .ja else .offen

/-- Die Schwelle von 50 vH beidseitig. -/
theorem verwaltung2_grenzen :
    verwaltungErstrecktSich .wohnhaus (.unternehmen 5000) = .ja ∧ verwaltungErstrecktSich .wohnhaus (.unternehmen 4999) = .offen ∧
    verwaltungErstrecktSich .heim .gemeinnuetzigeBauvereinigung = .ja ∧ verwaltungErstrecktSich .einstellplatz .beteiligungsgesellschaft = .ja ∧
    verwaltungErstrecktSich .abstellplatz .gebietskoerperschaft = .ja ∧ verwaltungErstrecktSich .sonstiger .gebietskoerperschaft = .offen ∧
    verwaltungErstrecktSich .wohnhaus .sonstige = .offen := by decide

/-! ## § 7 Abs 3 Z 1 bis 13: Nebengeschäfte -/

/-- Flächen eines Bauvorhabens (Hundertstel Quadratmeter). -/
structure Flaechen7 where
  wohnungen : Nat
  geschaeftsraeume : Nat
  sonstige : Nat

/-- § 7 Abs 3 Z 2: Überschreiten die Geschäftsräume ein Drittel der Gesamtnutzfläche nicht? -/
def drittelEingehalten (f : Flaechen7) : Bool :=
  decide (3 * f.geschaeftsraeume ≤ f.wohnungen + f.geschaeftsraeume + f.sonstige)

/-- „Die Nutzflächen der Wohnungen überwiegen“: gegenüber den Geschäftsräumen (erste Lesart). -/
def wohnungenUeberGeschaeftsraeume (f : Flaechen7) : Bool := decide (f.geschaeftsraeume < f.wohnungen)

/-- „Die Nutzflächen der Wohnungen überwiegen“: mehr als die Hälfte der Gesamtnutzfläche (zweite Lesart). -/
def wohnungenUeberHaelfte (f : Flaechen7) : Bool := decide (f.geschaeftsraeume + f.sonstige < f.wohnungen)

/-- § 7 Abs 3 Z 2: Geschäftsräume im Zuge der Errichtung von Wohnungen: zulässig bis zu einem Drittel; darüber nur, wenn der übersteigende Anteil
    baubehördlich vorgeschrieben ist und die Wohnungsflächen überwiegen. Beide Lesarten des Überwiegens werden gerechnet; weichen sie ab, ist es offen.
    `nein` heißt: nicht unter Z 2.

    @key p7/abs3/z2 -/
def geschaeftsraeumeNachZ2 (imZugeDerErrichtung baubehoerdlichVorgeschrieben : Bool) (f : Flaechen7) : Wertung :=
  if !imZugeDerErrichtung then .nein
  else if drittelEingehalten f then .ja
  else if !baubehoerdlichVorgeschrieben then .nein
  else if wohnungenUeberGeschaeftsraeume f && wohnungenUeberHaelfte f then .ja
  else if !wohnungenUeberGeschaeftsraeume f && !wohnungenUeberHaelfte f then .nein
  else .offen

/-- Die Drittelgrenze beidseitig, die Ausnahme und der Fall abweichender Lesarten. -/
theorem geschaeftsraeume_grenzen :
    geschaeftsraeumeNachZ2 true false ⟨200, 100, 0⟩ = .ja ∧ geschaeftsraeumeNachZ2 true false ⟨200, 101, 0⟩ = .nein ∧
    geschaeftsraeumeNachZ2 false true ⟨200, 100, 0⟩ = .nein ∧ geschaeftsraeumeNachZ2 true true ⟨200, 101, 0⟩ = .ja ∧
    geschaeftsraeumeNachZ2 true true ⟨100, 101, 0⟩ = .nein ∧ geschaeftsraeumeNachZ2 true true ⟨200, 151, 100⟩ = .offen ∧
    geschaeftsraeumeNachZ2 true true ⟨300, 201, 99⟩ = .offen ∧ geschaeftsraeumeNachZ2 true true ⟨301, 201, 99⟩ = .ja ∧
    geschaeftsraeumeNachZ2 true true ⟨150, 150, 0⟩ = .nein ∧ geschaeftsraeumeNachZ2 true false ⟨100, 60, 100⟩ = .ja := by decide

/-- § 7 Abs 3 Z 4: Art der Gemeinschaftseinrichtung. -/
inductive Einrichtung7 where
  /-- Dient den Bewohnern der von der Bauvereinigung errichteten oder verwalteten Wohnungen (auch erneuerbare Energie, Verwaltungsräume). -/
  | bewohner
  /-- Befriedigt den Bedarf der Wohnbevölkerung; `betriebUnterGewo`: ob der Betrieb der Gewerbeordnung 1994 unterliegt. -/
  | wohnbevoelkerung (betriebUnterGewo : Bool)
  deriving DecidableEq, Repr

/-- Tätigkeit an der Einrichtung. -/
inductive EinrichtungsTaetigkeit where
  | errichtung
  | erwerbung
  | betrieb
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Z 4: Für die Bewohner sind Errichtung, Erwerbung und Betrieb genannt; für die Wohnbevölkerung nur Errichtung und Erwerbung, soweit der
    Betrieb nicht der Gewerbeordnung unterliegt.

    @key p7/abs3/z4 -/
def einrichtungNachZ4 : Einrichtung7 → EinrichtungsTaetigkeit → Bool
  | .bewohner, _ => true
  | .wohnbevoelkerung g, t => !g && t != .betrieb

/-- Betrieb für die Wohnbevölkerung nicht. -/
theorem einrichtung_beispiele :
    einrichtungNachZ4 .bewohner .betrieb = true ∧ einrichtungNachZ4 (.wohnbevoelkerung false) .errichtung = true ∧
    einrichtungNachZ4 (.wohnbevoelkerung false) .erwerbung = true ∧ einrichtungNachZ4 (.wohnbevoelkerung false) .betrieb = false ∧
    einrichtungNachZ4 (.wohnbevoelkerung true) .errichtung = false := by decide

/-- § 7 Abs 3 Z 4a: Maßnahme zur Verbesserung des Wohnumfeldes. -/
structure Wohnumfeld where
  unmittelbarerZusammenhang : Wertung
  vorwiegendFuerBewohner : Wertung
  foerderungGewaehrt : Bool

/-- § 7 Abs 3 Z 4a: „als solche gelten nur“ Maßnahmen, die alle drei Merkmale haben. Bei öffentlichen Auftraggebern entfallen die Beschränkungen des
    zweiten Halbsatzes nach Abs 4b Z 2 (`geschaeftskreisBeschraenkung4b`).

    @key p7/abs3/z4a -/
def wohnumfeldNachZ4a (w : Wohnumfeld) : Wertung :=
  Wertung.und w.unmittelbarerZusammenhang (Wertung.und w.vorwiegendFuerBewohner (Wertung.ofBool w.foerderungGewaehrt))

/-- Jedes der drei Merkmale einzeln fehlend. -/
theorem wohnumfeld_beispiele :
    wohnumfeldNachZ4a ⟨.ja, .ja, true⟩ = .ja ∧ wohnumfeldNachZ4a ⟨.nein, .ja, true⟩ = .nein ∧ wohnumfeldNachZ4a ⟨.ja, .nein, true⟩ = .nein ∧
    wohnumfeldNachZ4a ⟨.ja, .ja, false⟩ = .nein ∧ wohnumfeldNachZ4a ⟨.offen, .ja, true⟩ = .offen := by decide

/-- § 7 Abs 3 Z 5: Aufgaben der Erneuerung. -/
inductive Aufgabe5 where
  /-- Wohnhaussanierung; nur die aus öffentlichen Mitteln geförderte zählt. -/
  | wohnhaussanierung (oeffentlichGefoerdert : Bool)
  | stadtOderDorferneuerung
  | assanierung
  /-- Aufgaben nach dem Stadterneuerungsgesetz. -/
  | stadterneuerungsgesetz
  | andere
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Z 5: Ist die Aufgabe genannt? -/
def aufgabeNachZ5 : Aufgabe5 → Bool
  | .wohnhaussanierung g => g
  | .stadtOderDorferneuerung | .assanierung | .stadterneuerungsgesetz => true
  | .andere => false

/-- § 7 Abs 3 Z 7: Von wem Gelder entgegengenommen werden. -/
inductive Geldgeber where
  | genossenschafter
  | gesellschafter
  | aktionaer
  | dritter
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Z 8: Wozu Baustoffe und Ausstattungsgegenstände bestimmt sind. -/
inductive Baustoffzweck where
  /-- Errichtung von Baulichkeiten nach Abs 1 und Z 1 und 2. -/
  | errichtung
  /-- Instandhaltung, Instandsetzung und Verbesserung verwalteter Baulichkeiten. -/
  | erhaltungVerwalteter
  | anderer
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Z 9: Ziel der Beteiligung oder Mitgliedschaft. -/
inductive Ziel9 where
  | gemeinnuetzigeBauvereinigung
  /-- Verein zur Förderung des Wohnungs- und Siedlungswesens. -/
  | wohnungsverein (gewinnorientiert : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- § 7 Abs 3 Z 10: Ziel der Finanzbeteiligung. -/
inductive Finanzziel where
  /-- Kreditunternehmung als Genossenschaft mit beschränkter Haftung; `erforderlich` zur Kreditbeschaffung. -/
  | kreditgenossenschaft (erforderlich : Wertung)
  | wohnbaubank
  | bausparkasse
  | bausparvertragAlsBausparer
  | anderes

/-- § 7 Abs 3 Z 1 bis 13: die Nebengeschäfte. -/
inductive Nebengeschaeft where
  /-- Z 1: Errichtung von Wohnungen, Eigenheimen und Heimen im fremden Namen. -/
  | errichtungFremd
  /-- Z 2: Geschäftsräume. -/
  | geschaeftsraeume (imZugeDerErrichtung baubehoerdlichVorgeschrieben : Bool) (flaechen : Flaechen7)
  /-- Z 3: Einstell- oder Abstellplätze, soweit sie überwiegend dem Bedarf der Benützer dienen. -/
  | stellplaetze (ueberwiegendFuerBenuetzer : Wertung)
  /-- Z 4. -/
  | gemeinschaftseinrichtung (art : Einrichtung7) (taetigkeit : EinrichtungsTaetigkeit)
  /-- Z 4a. -/
  | wohnumfeld (w : Wohnumfeld)
  /-- Z 4b: Verwaltung von Baulichkeiten im Miteigentum, nach Sanierung größeren Umfanges oder öffentlich geförderter Errichtung. -/
  | verwaltungEigenerBaulichkeit (imMiteigentum : Bool) (sanierungDurchgefuehrt : Wertung) (errichtungGefoerdert : Bool)
  /-- Z 5: Aufgaben der Wohnhaussanierung, Stadt- oder Dorferneuerung, Assanierung, Stadterneuerung. -/
  | erneuerungsaufgabe (art : Aufgabe5)
  /-- Z 6: Rechtsgeschäfte zur nachträglichen Übertragung des Eigentums. -/
  | nachtraeglicheUebertragung (abs1aZ2 zustimmungNach10aLitDEErforderlich : Bool)
  /-- Z 7: Entgegennahme von Geldern. -/
  | gelder (von7 : Geldgeber)
  /-- Z 8: Erwerb von Baustoffen und Ausstattungsgegenständen. -/
  | baustoffe (zweck : Baustoffzweck)
  /-- Z 9: Beteiligung an gemeinnützigen Bauvereinigungen oder Mitgliedschaft in Vereinen. -/
  | beteiligungOderMitgliedschaft (ziel : Ziel9)
  /-- Z 10: Kreditgenossenschaft (soweit zur Kreditbeschaffung erforderlich), Wohnbaubank, Bausparkasse, Bausparvertrag. -/
  | finanzbeteiligung (ziel : Finanzziel)
  /-- Z 11: unentgeltliche Auskunftsstellen. -/
  | auskunftsstelle (unentgeltlich : Bool)
  /-- Z 12: Betreuung von Tochtergesellschaften nach Abs 4b. -/
  | betreuungTochtergesellschaft (nachAbs4b : Bool)
  /-- Z 13: Wohnraum im Sinn des § 1 Abs 2 Z 1a MRG. -/
  | wohnraumNachMrg (nach1Abs2Z1a : Bool)

/-- § 7 Abs 3: Fällt das Geschäft unter eine Ziffer? Nur im Inland (Satz 2). `ja`: ja; `nein`: keine Ziffer (dann Abs 4, sofern das Geschäft nicht schon unter Abs 1 bis 2 fällt, etwa nach Abs 1a Z 2);
    `offen`: eine Wertung fehlt.
    Die Beteiligungen der Z 9 und 10 verlangen, dass keine übermäßige Kapitalbindung erfolgt (Z 10 letzter Halbsatz, „bei allen Beteiligungen“).

    @key p7/abs3/satz2
    @key p7/abs3/z1
    @key p7/abs3/z3
    @key p7/abs3/z4b
    @key p7/abs3/z5
    @key p7/abs3/z6
    @key p7/abs3/z7
    @key p7/abs3/z8
    @key p7/abs3/z9
    @key p7/abs3/z10
    @key p7/abs3/z11
    @key p7/abs3/z12
    @key p7/abs3/z13 -/
def nebengeschaeft3 (inland : Bool) (uebermaessigeKapitalbindung : Wertung) (g : Nebengeschaeft) : Wertung :=
  if !inland then .nein
  else match g with
    | .errichtungFremd => .ja
    | .geschaeftsraeume z b f => geschaeftsraeumeNachZ2 z b f
    | .stellplaetze u => u
    | .gemeinschaftseinrichtung a t => Wertung.ofBool (einrichtungNachZ4 a t)
    | .wohnumfeld w => wohnumfeldNachZ4a w
    | .verwaltungEigenerBaulichkeit m s f => Wertung.oder (Wertung.ofBool m) (Wertung.oder s (Wertung.ofBool f))
    | .erneuerungsaufgabe a => Wertung.ofBool (aufgabeNachZ5 a)
    | .nachtraeglicheUebertragung z2 zust => Wertung.ofBool (!z2 && !zust)
    | .gelder v => Wertung.ofBool (v != .dritter)
    | .baustoffe z => Wertung.ofBool (z != .anderer)
    | .beteiligungOderMitgliedschaft z =>
      match z with
      | .gemeinnuetzigeBauvereinigung => Wertung.nicht uebermaessigeKapitalbindung
      | .wohnungsverein gewinnorientiert => Wertung.ofBool (!gewinnorientiert)
      | .anderes => .nein
    | .finanzbeteiligung z =>
      match z with
      | .kreditgenossenschaft erforderlich => Wertung.und erforderlich (Wertung.nicht uebermaessigeKapitalbindung)
      | .wohnbaubank | .bausparkasse => Wertung.nicht uebermaessigeKapitalbindung
      | .bausparvertragAlsBausparer => .ja
      | .anderes => .nein
    | .auskunftsstelle u => Wertung.ofBool u
    | .betreuungTochtergesellschaft b => Wertung.ofBool b
    | .wohnraumNachMrg w => Wertung.ofBool w

/-- Im Ausland fällt kein Geschäft unter Abs 3. -/
theorem nebengeschaeft_ausland (k : Wertung) (g : Nebengeschaeft) : nebengeschaeft3 false k g = .nein := rfl

/-- Die Ziffern, je erfüllt und verfehlt. -/
theorem nebengeschaeft3_beispiele :
    nebengeschaeft3 true .nein .errichtungFremd = .ja ∧
    nebengeschaeft3 true .nein (.geschaeftsraeume true false ⟨200, 100, 0⟩) = .ja ∧
    nebengeschaeft3 true .nein (.stellplaetze .nein) = .nein ∧ nebengeschaeft3 true .nein (.stellplaetze .offen) = .offen ∧
    nebengeschaeft3 true .nein (.gemeinschaftseinrichtung .bewohner .betrieb) = .ja ∧
    nebengeschaeft3 true .nein (.gemeinschaftseinrichtung (.wohnbevoelkerung false) .betrieb) = .nein ∧
    nebengeschaeft3 true .nein (.wohnumfeld ⟨.ja, .ja, false⟩) = .nein ∧
    nebengeschaeft3 true .nein (.verwaltungEigenerBaulichkeit true .nein false) = .ja ∧
    nebengeschaeft3 true .nein (.verwaltungEigenerBaulichkeit false .ja false) = .ja ∧
    nebengeschaeft3 true .nein (.verwaltungEigenerBaulichkeit false .nein true) = .ja ∧
    nebengeschaeft3 true .nein (.verwaltungEigenerBaulichkeit false .nein false) = .nein ∧
    nebengeschaeft3 true .nein (.verwaltungEigenerBaulichkeit false .offen false) = .offen := by decide

/-- Z 5 bis Z 8. -/
theorem nebengeschaeft_beispiele_5bis8 :
    nebengeschaeft3 true .nein (.erneuerungsaufgabe (.wohnhaussanierung true)) = .ja ∧
    nebengeschaeft3 true .nein (.erneuerungsaufgabe (.wohnhaussanierung false)) = .nein ∧
    nebengeschaeft3 true .nein (.erneuerungsaufgabe .stadtOderDorferneuerung) = .ja ∧
    nebengeschaeft3 true .nein (.erneuerungsaufgabe .assanierung) = .ja ∧
    nebengeschaeft3 true .nein (.erneuerungsaufgabe .stadterneuerungsgesetz) = .ja ∧
    nebengeschaeft3 true .nein (.erneuerungsaufgabe .andere) = .nein ∧
    nebengeschaeft3 true .nein (.nachtraeglicheUebertragung false false) = .ja ∧
    nebengeschaeft3 true .nein (.nachtraeglicheUebertragung true false) = .nein ∧
    nebengeschaeft3 true .nein (.nachtraeglicheUebertragung false true) = .nein ∧
    nebengeschaeft3 true .nein (.gelder .genossenschafter) = .ja ∧ nebengeschaeft3 true .nein (.gelder .gesellschafter) = .ja ∧
    nebengeschaeft3 true .nein (.gelder .aktionaer) = .ja ∧ nebengeschaeft3 true .nein (.gelder .dritter) = .nein ∧
    nebengeschaeft3 true .nein (.baustoffe .errichtung) = .ja ∧ nebengeschaeft3 true .nein (.baustoffe .erhaltungVerwalteter) = .ja ∧
    nebengeschaeft3 true .nein (.baustoffe .anderer) = .nein := by decide

/-- Z 9 bis Z 13 samt Kapitalbindung. -/
theorem nebengeschaeft_beispiele_9bis13 :
    nebengeschaeft3 true .nein (.beteiligungOderMitgliedschaft .gemeinnuetzigeBauvereinigung) = .ja ∧
    nebengeschaeft3 true .ja (.beteiligungOderMitgliedschaft .gemeinnuetzigeBauvereinigung) = .nein ∧
    nebengeschaeft3 true .offen (.beteiligungOderMitgliedschaft .gemeinnuetzigeBauvereinigung) = .offen ∧
    nebengeschaeft3 true .ja (.beteiligungOderMitgliedschaft (.wohnungsverein false)) = .ja ∧
    nebengeschaeft3 true .nein (.beteiligungOderMitgliedschaft (.wohnungsverein true)) = .nein ∧
    nebengeschaeft3 true .nein (.beteiligungOderMitgliedschaft .anderes) = .nein ∧
    nebengeschaeft3 true .nein (.finanzbeteiligung (.kreditgenossenschaft .ja)) = .ja ∧
    nebengeschaeft3 true .nein (.finanzbeteiligung (.kreditgenossenschaft .nein)) = .nein ∧
    nebengeschaeft3 true .ja (.finanzbeteiligung (.kreditgenossenschaft .ja)) = .nein ∧
    nebengeschaeft3 true .nein (.finanzbeteiligung .wohnbaubank) = .ja ∧ nebengeschaeft3 true .ja (.finanzbeteiligung .wohnbaubank) = .nein ∧
    nebengeschaeft3 true .ja (.finanzbeteiligung .bausparkasse) = .nein ∧
    nebengeschaeft3 true .ja (.finanzbeteiligung .bausparvertragAlsBausparer) = .ja ∧
    nebengeschaeft3 true .nein (.finanzbeteiligung .anderes) = .nein ∧
    nebengeschaeft3 true .nein (.auskunftsstelle true) = .ja ∧ nebengeschaeft3 true .nein (.auskunftsstelle false) = .nein ∧
    nebengeschaeft3 true .nein (.betreuungTochtergesellschaft true) = .ja ∧
    nebengeschaeft3 true .nein (.betreuungTochtergesellschaft false) = .nein ∧
    nebengeschaeft3 true .nein (.wohnraumNachMrg true) = .ja ∧ nebengeschaeft3 true .nein (.wohnraumNachMrg false) = .nein := by decide

/-! ## § 7 Abs 3a und 4: Feststellung und Zustimmung der Landesregierung -/

/-- § 7 Abs 3a: Auf Antrag hat die Landesregierung im Zweifelsfall bescheidmäßig festzustellen, ob das geplante Geschäft unter Abs 1 bis 3 fällt.

    @key p7/abs3a -/
def feststellungspflicht3a (antrag : Bool) (zweifel : Wertung) : Wertung :=
  if antrag && zweifel = .ja then .ja else .offen

/-- Nur auf Antrag und im Zweifel bejaht. -/
theorem feststellung3a_beispiele :
    feststellungspflicht3a true .ja = .ja ∧ feststellungspflicht3a false .ja = .offen ∧ feststellungspflicht3a true .nein = .offen := by decide

/-- Eine Beteiligung an anderen als den in Abs 3 Z 9 und 10 genannten Unternehmungen (Abs 4 Satz 2). -/
structure Beteiligung4 where
  /-- Zur Durchführung der Aufgaben erforderlich. -/
  erforderlich : Wertung
  kapitalgesellschaft : Bool
  uebermaessigeKapitalbindung : Wertung
  /-- Der Gesellschaftsvertrag stellt die Einhaltung des § 9a Abs 2a sicher. -/
  sichert9a2a : Bool

/-- Ergebnis für die Zustimmung. -/
inductive Zustimmbarkeit where
  /-- Die Landesregierung darf nicht zustimmen. -/
  | ausgeschlossen
  /-- Die vier Voraussetzungen liegen vor; ob zugestimmt wird, ist nicht gesagt. -/
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 4 Satz 2 Z 1 bis 4: „darf … nur zustimmen, wenn“: notwendige Bedingungen.

    @key p7/abs4/satz2
    @key p7/abs4/z1
    @key p7/abs4/z2
    @key p7/abs4/z3
    @key p7/abs4/z4 -/
def zustimmbar4 (b : Beteiligung4) : Zustimmbarkeit :=
  match Wertung.und b.erforderlich (Wertung.und (Wertung.ofBool b.kapitalgesellschaft)
      (Wertung.und (Wertung.nicht b.uebermaessigeKapitalbindung) (Wertung.ofBool b.sichert9a2a))) with
  | .ja => .nichtAusgeschlossen
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Je Ziffer ein Fall, in dem nur diese fehlt. -/
theorem zustimmbar_beispiele :
    zustimmbar4 ⟨.ja, true, .nein, true⟩ = .nichtAusgeschlossen ∧ zustimmbar4 ⟨.nein, true, .nein, true⟩ = .ausgeschlossen ∧
    zustimmbar4 ⟨.ja, false, .nein, true⟩ = .ausgeschlossen ∧ zustimmbar4 ⟨.ja, true, .ja, true⟩ = .ausgeschlossen ∧
    zustimmbar4 ⟨.ja, true, .nein, false⟩ = .ausgeschlossen ∧ zustimmbar4 ⟨.offen, true, .nein, true⟩ = .offen ∧
    zustimmbar4 ⟨.ja, true, .offen, true⟩ = .offen := by decide

/-- § 7 Abs 4a: Wohnungsbezogene Dienstleistungen im Zusammenhang mit der Gebäudebewirtschaftung, vorwiegend für die Bewohner, bedürfen keiner
    Zustimmung. Sonst sagt der Absatz nichts.

    @key p7/abs4a -/
def dienstleistungOhneZustimmung4a (imZusammenhang vorwiegendFuerBewohner : Wertung) : Wertung :=
  if imZusammenhang = .ja ∧ vorwiegendFuerBewohner = .ja then .ja else .offen

/-- Beide Merkmale nötig. -/
theorem dienstleistung_beispiele :
    dienstleistungOhneZustimmung4a .ja .ja = .ja ∧ dienstleistungOhneZustimmung4a .nein .ja = .offen ∧
    dienstleistungOhneZustimmung4a .ja .nein = .offen := by decide

/-! ## § 7 Abs 4b: zustimmungsfreie Tochtergesellschaft -/

/-- Eine Tätigkeit der Tochtergesellschaft, für die Beschränkung des Geschäftskreises (Abs 4b Z 2). -/
structure Tochtertaetigkeit where
  /-- Tätigkeit nach Abs 1 bis 3 oder 4a, oder ein dem Mutterunternehmen ausdrücklich genehmigtes Geschäft nach Abs 4. -/
  imKreis : Bool
  imInland : Bool
  /-- Eine Maßnahme nach Abs 3 Z 4a. -/
  wohnumfeldMassnahme : Bool
  /-- Die Beschränkungen des Z 4a zweiter Halbsatz sind erfüllt. -/
  z4aErfuellt : Bool
  oeffentlicherAuftraggeber : Bool

/-- § 7 Abs 4b Z 2, erste Lesart: Die Inlandsbeschränkung gilt nie, die Beschränkungen des Z 4a nicht bei öffentlichen Auftraggebern. -/
def erlaubtLesartInlandImmerFrei (t : Tochtertaetigkeit) : Bool :=
  t.imKreis && (!t.wohnumfeldMassnahme || t.z4aErfuellt || t.oeffentlicherAuftraggeber)

/-- § 7 Abs 4b Z 2, zweite Lesart: Beides („nicht … und … dann nicht“) entfällt nur bei öffentlichen Auftraggebern. -/
def erlaubtLesartInlandNurOeffentlich (t : Tochtertaetigkeit) : Bool :=
  t.imKreis && (t.imInland || t.oeffentlicherAuftraggeber) && (!t.wohnumfeldMassnahme || t.z4aErfuellt || t.oeffentlicherAuftraggeber)

/-- § 7 Abs 4b Z 2: Passt die Tätigkeit in den beschränkten Geschäftskreis? Beide Lesarten; bei Abweichung offen.

    @key p7/abs4b/z2 -/
def geschaeftskreisBeschraenkung4b (t : Tochtertaetigkeit) : Wertung :=
  if erlaubtLesartInlandImmerFrei t && erlaubtLesartInlandNurOeffentlich t then .ja
  else if !erlaubtLesartInlandImmerFrei t && !erlaubtLesartInlandNurOeffentlich t then .nein
  else .offen

/-- Die Lesarten trennen sich nur im Ausland ohne öffentlichen Auftraggeber. -/
theorem geschaeftskreis4b_beispiele :
    geschaeftskreisBeschraenkung4b ⟨true, true, false, false, false⟩ = .ja ∧
    geschaeftskreisBeschraenkung4b ⟨true, false, false, false, false⟩ = .offen ∧
    geschaeftskreisBeschraenkung4b ⟨true, false, false, false, true⟩ = .ja ∧
    geschaeftskreisBeschraenkung4b ⟨false, true, false, false, true⟩ = .nein ∧
    geschaeftskreisBeschraenkung4b ⟨true, true, true, false, false⟩ = .nein ∧
    geschaeftskreisBeschraenkung4b ⟨true, true, true, false, true⟩ = .ja ∧
    geschaeftskreisBeschraenkung4b ⟨true, true, true, true, false⟩ = .ja ∧
    geschaeftskreisBeschraenkung4b ⟨true, false, true, false, false⟩ = .nein := by decide

/-- Eine Tochtergesellschaft nach Abs 4b. -/
structure Tochter4b where
  gmbh : Bool
  /-- Der Geschäftskreis ist im Gesellschaftsvertrag nach Z 2 beschränkt. -/
  geschaeftskreisBeschraenkt : Bool
  /-- Anteile der Bauvereinigung und anderer Bauvereinigungen (Hundertstel Prozent). -/
  anteilBauvereinigungen : Nat
  uebermaessigeKapitalbindung : Wertung
  sichert9a2a : Bool

/-- § 7 Abs 4b Z 1 bis 5: Die Beteiligung bedarf keiner Zustimmung, wenn alle fünf vorliegen (hinreichend). Fehlt eine, sagt der Satz nichts; dann
    richtet sich die Zustimmung nach Abs 4. Das „Mehrheit der Anteile“ ist mehr als die Hälfte.

    @key p7/abs4b/satz1
    @key p7/abs4b/z1
    @key p7/abs4b/z3
    @key p7/abs4b/z4
    @key p7/abs4b/z5 -/
def zustimmungsfrei4b (t : Tochter4b) : Wertung :=
  match Wertung.und (Wertung.ofBool (t.gmbh && t.geschaeftskreisBeschraenkt && decide (5000 < t.anteilBauvereinigungen) && t.sichert9a2a))
      (Wertung.nicht t.uebermaessigeKapitalbindung) with
  | .ja => .ja
  | _ => .offen

/-- Je Ziffer ein Fall, in dem nur diese fehlt; die Hälfte genau genügt nicht. -/
theorem zustimmungsfrei_beispiele :
    zustimmungsfrei4b ⟨true, true, 5001, .nein, true⟩ = .ja ∧ zustimmungsfrei4b ⟨false, true, 5001, .nein, true⟩ = .offen ∧
    zustimmungsfrei4b ⟨true, false, 5001, .nein, true⟩ = .offen ∧ zustimmungsfrei4b ⟨true, true, 5000, .nein, true⟩ = .offen ∧
    zustimmungsfrei4b ⟨true, true, 5001, .ja, true⟩ = .offen ∧ zustimmungsfrei4b ⟨true, true, 5001, .offen, true⟩ = .offen ∧
    zustimmungsfrei4b ⟨true, true, 5001, .nein, false⟩ = .offen := by decide

/-- § 7 Abs 4b Schlussteil: In diesem Fall gilt die Gesellschaft als Unternehmen nach § 1 Abs 2 GenRevG 1997 der beteiligten Bauvereinigung(en).

    @key p7/abs4b/s1 -/
def giltAlsUnternehmenGenRevG (t : Tochter4b) : Wertung := zustimmungsfrei4b t

/-- Die Fiktion folgt der Zustimmungsfreiheit. -/
theorem genRevG_fiktion_beispiele :
    giltAlsUnternehmenGenRevG ⟨true, true, 5001, .nein, true⟩ = .ja ∧ giltAlsUnternehmenGenRevG ⟨true, true, 1, .nein, true⟩ = .offen := by decide

/-! ## § 7 Abs 4 Satz 1 mit den Ausnahmen der Abs 4a und 4b -/

/-- Was für ein Geschäft es ist, soweit es für die Ausnahmen der Abs 4a und 4b zählt. -/
inductive Gegenstand4 where
  /-- Wohnungsbezogene Dienstleistung der Gebäudebewirtschaftung (Abs 4a) mit den zwei Merkmalen. -/
  | dienstleistung (imZusammenhang vorwiegendFuerBewohner : Wertung)
  /-- Beteiligung an anderen als den in Abs 3 Z 9 und 10 genannten Unternehmungen (Abs 4b). -/
  | beteiligung (t : Tochter4b)
  /-- Weder noch. -/
  | anderes

/-- Ist das Geschäft nach Abs 4a oder 4b von der Zustimmung ausgenommen? `ja`: ausgenommen (`dienstleistungOhneZustimmung4a` bzw. `zustimmungsfrei4b`);
    `nein`: eine Voraussetzung fehlt feststehend (dann gilt Abs 4 Satz 1) oder die Ausnahmen sind nicht einschlägig; `offen`: eine Wertung fehlt. -/
def ausnahme4 : Gegenstand4 → Wertung
  | .dienstleistung z v =>
    if dienstleistungOhneZustimmung4a z v = .ja then .ja else if z = .nein ∨ v = .nein then .nein else .offen
  | .beteiligung t =>
    if zustimmungsfrei4b t = .ja then .ja
    else if !(t.gmbh && t.geschaeftskreisBeschraenkt && decide (5000 < t.anteilBauvereinigungen) && t.sichert9a2a) ||
        t.uebermaessigeKapitalbindung = .ja then .nein
    else .offen
  | .anderes => .nein

/-- § 7 Abs 4 Satz 1 mit Abs 4a und 4b: Bedarf ein Geschäft der Zustimmung? Fällt es unter Abs 1 bis 3 oder ist es feststehend nach Abs 4a oder 4b
    ausgenommen, nein. Ist die Ausnahme offen, offen. Sonst: wenn es im Rahmen ordnungsmäßiger Wirtschaftsführung notwendig wird, ja; für nicht
    notwendige Geschäfte sagt der Satz nichts (`offen`).

    @key p7/abs4/satz1 -/
def zustimmungNoetig4 (unterAbs1bis3 notwendig : Wertung) (gegenstand : Gegenstand4) : Wertung :=
  match unterAbs1bis3, ausnahme4 gegenstand with
  | .ja, _ | _, .ja => .nein
  | _, .offen => .offen
  | .nein, .nein => if notwendig = .ja then .ja else .offen
  | .offen, .nein => .offen

/-- Was nach Abs 4a oder 4b keiner Zustimmung bedarf, bedarf ihrer auch nach Abs 4 Satz 1 nicht. -/
theorem zustimmungNoetig4_folgt_abs4a_4b (u n : Wertung) :
    (∀ z v, dienstleistungOhneZustimmung4a z v = .ja → zustimmungNoetig4 u n (.dienstleistung z v) = .nein) ∧
    (∀ t, zustimmungsfrei4b t = .ja → zustimmungNoetig4 u n (.beteiligung t) = .nein) := by
  constructor
  · intro z v h
    unfold zustimmungNoetig4 ausnahme4
    cases u <;> simp [h]
  · intro t h
    unfold zustimmungNoetig4 ausnahme4
    cases u <;> simp [h]

/-- Zuordnung, Ausnahmen und Notwendigkeit je einzeln. -/
theorem zustimmungNoetig_beispiele :
    zustimmungNoetig4 .ja .ja .anderes = .nein ∧ zustimmungNoetig4 .nein .ja .anderes = .ja ∧
    zustimmungNoetig4 .nein .nein .anderes = .offen ∧ zustimmungNoetig4 .offen .ja .anderes = .offen ∧
    zustimmungNoetig4 .nein .ja (.dienstleistung .ja .ja) = .nein ∧ zustimmungNoetig4 .offen .ja (.dienstleistung .ja .ja) = .nein ∧
    zustimmungNoetig4 .nein .ja (.dienstleistung .offen .ja) = .offen ∧ zustimmungNoetig4 .nein .ja (.dienstleistung .offen .nein) = .ja ∧
    zustimmungNoetig4 .nein .ja (.dienstleistung .nein .ja) = .ja ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨true, true, 5001, .nein, true⟩) = .nein ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨true, true, 5001, .offen, true⟩) = .offen ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨true, true, 5001, .ja, true⟩) = .ja ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨false, true, 5001, .nein, true⟩) = .ja ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨true, false, 5001, .nein, true⟩) = .ja ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨true, true, 5000, .nein, true⟩) = .ja ∧
    zustimmungNoetig4 .nein .ja (.beteiligung ⟨true, true, 5001, .nein, false⟩) = .ja := by decide

/-! ## § 7 Abs 4c, 4d und 4e -/

/-- Zu übermittelnde Schriftstücke nach § 6a KStG. -/
inductive Schriftstueck4c where
  | antrag
  | bescheid
  deriving DecidableEq, Repr

/-- Wer übermittelt. -/
inductive Uebermittler4c where
  | bauvereinigung
  | finanzbehoerde
  deriving DecidableEq, Repr

/-- § 7 Abs 4c: Anträge nach § 6a KStG für Geschäfte und Beteiligungen nach Abs 4 bis 4b übermittelt die Bauvereinigung unverzüglich dem
    Revisionsverband, die Bescheide die Finanzbehörden. Für andere Anträge sagt der Absatz nichts (`none`).

    @key p7/abs4c -/
def uebermittelt4c (betrifftAbs4bis4b : Bool) (s : Schriftstueck4c) : Option Uebermittler4c :=
  if betrifftAbs4bis4b then
    match s with
    | .antrag => some .bauvereinigung
    | .bescheid => some .finanzbehoerde
  else none

/-- Wer was schickt. -/
theorem uebermittlung4c_beispiele :
    uebermittelt4c true .antrag = some .bauvereinigung ∧ uebermittelt4c true .bescheid = some .finanzbehoerde ∧
    uebermittelt4c false .antrag = none := by decide

/-- Wie eine Maßnahme zugunsten der sozialen Infrastruktur gefördert wird. -/
structure OeffentlicherBezug where
  finanziert : Bool
  gefoerdert : Bool
  beauftragt : Bool

/-- § 7 Abs 4d Satz 1 und 2: Die Maßnahme ist grundsätzlich genehmigungsfähig, wenn sie artverwandt (Satz 1) oder ein Beherbergungsbetrieb ohne
    touristische Nutzung nach § 20 Abs 1 Z 1 lit c sublit aa ist, der kein Heim nach § 2 Z 3 ist (Satz 2), und öffentlich finanziert, gefördert oder
    beauftragt wird. Annahme: „Gleiches gilt“ übernimmt die Bedingung der Öffentlichkeit. Sonst sagt der Absatz nichts.

    @key p7/abs4d/satz1
    @key p7/abs4d/satz2 -/
def grundsaetzlichGenehmigungsfaehig4d (artverwandt beherbergungOhneTouristik : Wertung) (heim : Wertung) (o : OeffentlicherBezug) : Wertung :=
  if (o.finanziert || o.gefoerdert || o.beauftragt) &&
      (artverwandt = .ja || (beherbergungOhneTouristik = .ja && heim = .nein)) then .ja else .offen

/-- Jede der drei Arten des öffentlichen Bezugs; die Bedingungen des Satz 2 einzeln. -/
theorem genehmigungsfaehig_beispiele :
    grundsaetzlichGenehmigungsfaehig4d .ja .nein .ja ⟨true, false, false⟩ = .ja ∧
    grundsaetzlichGenehmigungsfaehig4d .ja .nein .ja ⟨false, true, false⟩ = .ja ∧
    grundsaetzlichGenehmigungsfaehig4d .ja .nein .ja ⟨false, false, true⟩ = .ja ∧
    grundsaetzlichGenehmigungsfaehig4d .ja .ja .nein ⟨false, false, false⟩ = .offen ∧
    grundsaetzlichGenehmigungsfaehig4d .nein .ja .nein ⟨true, false, false⟩ = .ja ∧
    grundsaetzlichGenehmigungsfaehig4d .nein .ja .ja ⟨true, false, false⟩ = .offen ∧
    grundsaetzlichGenehmigungsfaehig4d .nein .ja .offen ⟨true, false, false⟩ = .offen ∧
    grundsaetzlichGenehmigungsfaehig4d .nein .nein .nein ⟨true, false, false⟩ = .offen := by decide

/-- § 7 Abs 4e Satz 2: Vor Erlassung einer Verordnung zu Abs 4 ist jeder Revisionsverband zu hören (die Ermächtigung selbst, Satz 1, hat keine
    Voraussetzung).

    @key p7/abs4e/satz2 -/
def anhoerung4e (verbaende angehoert : List Nat) : Bool := alleVerbaendeAngehoert verbaende angehoert

/-- Die Anhörungspflicht ist die des § 5 Abs 2 Satz 3. -/
theorem anhoerung4e_beispiele : anhoerung4e [1, 2] [1, 2] = true ∧ anhoerung4e [1, 2] [2] = false := by decide

end AustrianLawLean.WGG.Geschaeftskreis

import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Heizkosten: Begriffe (§§ 0 bis 2 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Heiz- und Kältekostenabrechnungsgesetz (HeizKG,
Gesetzesnummer `10007277`): § 0 (`NOR40234230`), § 1 (`NOR40234260`), § 2 (`NOR40234261`). Zum Vergleich die
Vorfassung des § 2 (`NOR40030018`, am 1. Juni 2020 in Geltung).

Zitate:
* **§ 0 HeizKG (Kopfdokument), Titel:** „Bundesgesetz über die sparsamere Nutzung von Energie durch verbrauchsabhängige
  Abrechnung der Heiz-, Warmwasser- und Kältekosten (Heiz- und Kältekostenabrechnungsgesetz – HeizKG)“.
* **§ 1 HeizKG:**
  * § 1 Abs 1: „Zur rationellen und sparsamen Energieverwendung in Gebäuden mit mindestens vier Nutzungsobjekten, die durch gemeinsame Wärme- oder Kälteversorgungsanlagen mit Wärme oder Kälte versorgt werden, sind die Heiz-, Warmwasser- und Kältekosten unabhängig von der Rechtsform zum überwiegenden Teil auf der Grundlage des tatsächlichen Verbrauchs abzurechnen, sofern die Wärme- und Kälteabnehmer Einfluss auf den Verbrauch haben und die erwartete Energieeinsparung die Kosten übersteigt, die sich aus dem Einbau und Betrieb der Vorrichtungen zur Ermittlung der Verbrauchsanteile ergeben.“
  * § 1 Abs 2: „Durch dieses Bundesgesetz werden Bestimmungen der Richtlinie 2012/27/EU zur Energieeffizienz, zur Änderung der Richtlinien 2009/125/EG und 2010/30/EU und zur Aufhebung der Richtlinien 2004/8/EG und 2006/32/EG, ABl. Nr. L 315 vom 14.11.2012 S. 1 zuletzt geändert durch die Richtlinie (EU) 2018/2002 zur Änderung der Richtlinie 2012/27/EU zur Energieeffizienz vom 11. Dezember 2018, ABl. Nr. L 328 S. 210-238 vom 21.12.2018 umgesetzt.“
* **§ 2 HeizKG:**
  * § 2 Satz 1: „Im Sinne dieses Bundesgesetzes bedeuten:“
  * § 2 Z 1: „Wärme die Energie zur Raumbeheizung (Raumwärme) sowie zur Warmwasserbereitung;“
  * § 2 Z 1a: „Kälte die Energie zur Raumkühlung (Raumkälte);“
  * § 2 Z 2: „gemeinsame Versorgungsanlage eine Einrichtung, die für ein oder mehrere Gebäude einer oder mehrerer abgeschlossener wirtschaftlicher Einheiten, von denen zumindest eine mindestens vier Nutzungsobjekte umfassen muss, Wärme oder Kälte erzeugt und bereitstellt;“
  * § 2 Z 3: „Abgeber denjenigen, der“, lit a: „eine gemeinsame Versorgungsanlage im eigenen Namen betreibt und Wärme oder Kälte unmittelbar an die Abnehmer weitergibt oder“, lit b: „Wärme oder Kälte vom Erzeuger übernimmt und im eigenen Namen an die Abnehmer weitergibt;“
  * § 2 Z 4: „Abnehmer denjenigen, der ein mit Wärme oder Kälte versorgtes Nutzungsobjekt im Sinn der Z 5 entweder“, lit a: „als Eigentümer oder Fruchtnießer des Gebäudes selbst oder“, lit b: „als einer, der sein Benützungsrecht am Nutzungsobjekt unmittelbar vom Eigentümer oder Fruchtnießer des Gebäudes ableitet, oder“, lit c: „als Wohnungseigentümer“, Schlussteil: „nutzt;“
  * § 2 Z 5: „Nutzungsobjekte die mit Wärme oder Kälte versorgten Wohnungen, sonstigen selbständigen Räumlichkeiten und Abstellplätze für Kraftfahrzeuge – diese jedoch nur, wenn der Verbrauch durch Messung zugeordnet und vom Abnehmer beeinflusst werden kann – im Sinne des § 6 Abs. 1 Z 2 des Wohnungseigentumsgesetzes 2002 – WEG 2002, BGBl. I Nr. 70/2002, einschließlich solcher, die der allgemeinen Benützung dienen, und jener, deren Zweckbestimmung einer ausschließlichen Benützung entgegensteht (wie Hobbyraum und Sauna);“
  * § 2 Z 6: „versorgbare Nutzfläche“, lit a: „jedenfalls die Nutzfläche im Sinne des § 2 Abs. 7 in Verbindung mit § 7 des WEG 2002, ausgenommen jener offener Loggien sowie jener von Abstellplätzen für Kraftfahrzeuge, die nicht von einer gemeinsamen Versorgungsanlage mit Wärme oder Kälte versorgt werden, und“, lit b: „die Flächen von sonstigen Räumen im Sinne der Z 5 sowie von Keller-, Dachboden- und Hobbyräumen und Saunen; diese jedoch nur dann, wenn sie von einer gemeinsamen Versorgungsanlage mit Wärme oder Kälte versorgt werden;“
  * § 2 Z 7: „wirtschaftliche Einheit eine Mehrzahl von Nutzungsobjekten in einem oder mehreren Gebäuden oder Gebäudeteilen mit gemeinsamer Wärme- oder Kälteversorgung und -abrechnung, unabhängig davon, ob die Gebäude oder Gebäudeteile auf einer Liegenschaft oder auf mehreren Liegenschaften errichtet sind;“
  * § 2 Z 8: „Versorgungskosten die Energiekosten sowie die sonstigen Kosten des Betriebes; im Fall einer Wärme- oder Kälteversorgung nach § 4 Abs. 2 die Kosten der Wärme- oder Kälteversorgung auf Grund der vertraglich in den Wärme- oder Kältelieferungsverträgen vereinbarten oder behördlich festgesetzten Preise;“
  * § 2 Z 9: „Energiekosten die Kosten jener Energieträger, die zur Umwandlung in Wärme oder Kälte bestimmt sind, wie Kohle, Öl, Gas, Strom, Biomasse oder Abwärme, und die Kosten der sonst für den Betrieb der gemeinsamen Versorgungsanlage erforderlichen Energieträger, wie etwa Stromkosten für die Umwälzpumpe, für den Brenner oder für die Regelung der Aggregate;“
  * § 2 Z 10: „sonstige Kosten des Betriebes alle übrigen Kosten des Betriebes, zu denen die Kosten für die Betreuung und Wartung einschließlich des Ersatzes von Verschleißteilen – insbesondere von Vorrichtungen zur Erfassung (Messung) der Verbrauchsanteile – und die angemessenen Kosten der Abrechnung, nicht aber der Aufwand für die Errichtung, die Finanzierung, die Erhaltung oder Verbesserung der gemeinsamen Versorgungsanlage zählen;“
  * § 2 Z 11: „Verbrauchsanteile die auf die einzelnen Nutzungsobjekte entfallenden Anteile an der gesamten Heizungs-, Warmwasser- oder Kälteversorgung;“
  * § 2 Z 12: „Stand der Technik den auf den einschlägigen wissenschaftlichen Erkenntnissen beruhenden Entwicklungsstand fortschrittlicher technologischer Verfahren, Einrichtungen und Betriebsweisen, deren Funktionstüchtigkeit erprobt und erwiesen ist; bei der Bestimmung des Standes der Technik sind insbesondere vergleichbare Verfahren, Einrichtungen oder Betriebsweisen heranzuziehen.“
* **Anwendungszeitpunkte (§ 29 HeizKG, hier nur umschrieben, Paket 2):** Abs 1c: Z 5 und 6 in der Fassung BGBl. I Nr. 71/2002
  gelten erst für Abrechnungsperioden, die nach dem 30. Juni 2002 beginnen. Abs 10: Auf die Versorgungskosten einer Periode, die vor dem
  31. Dezember 2021 begonnen hat, findet das Gesetz insoweit Anwendung, als die letzten angewendeten
  Aufteilungsgrundsätze als vereinbart gelten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, je erste zehn Treffer: § 1 (2 Treffer), § 2 (8 Treffer). Nicht abgefragt: VwGH und VfGH. Zum Kopfdokument § 0 wurde nichts abgefragt. Die Rechtssätze stammen überwiegend aus Verfahren zu früheren Fassungen (vor BGBl. I Nr. 101/2021), in denen die Begriffe nur die Wärme betrafen; das Modell überträgt sie auf die geltende Fassung.
* OGH **RS0115398** (`ECLI:AT:OGH0002:2001:RS0115398`, 5Ob70/01g; 5Ob40/07d; 5Ob193/09g; 5Ob5/22d; 5Ob203/22x; 2023-02-16): »Ziel des Heizkostenabrechnungsgesetzes ist es, zu erreichen, dass beim Einsatz von Energie zur Erzeugung von Wärme so sparsam wie möglich vorgegangen wird, um einerseits die nicht unerschöpflichen Ressourcen an Energieträgern nicht zu vergeuden und andererseits die bei der Energieumwandlung entstehenden Umweltbelastungen zu minimieren. Es steht primär die Energiereduktion im Interesse des Umweltschutzes im Vordergrund steht und nicht die Ersparnis der einzelnen Wohnungseigentümer. Die zu erwartende Einsparung an Energiekosten soll aber höher anzusetzen sein, als die durch die Erfassung der Verbrauchsanteile entstehenden Kosten.« Zum Zweck des Gesetzes (§ 1); nicht als Regel modelliert.
* OGH **RS0131809** (`ECLI:AT:OGH0002:2017:RS0131809`, 5Ob99/17w; 10Ob6/20k; 5Ob5/22d; 5Ob203/22x; 5Ob62/25s; 9Ob47/26s; 2026-10-22): »Das HeizKG regelt schließlich (nur) die Aufteilung der Gesamtsumme der mit der Versorgung der wirtschaftlichen Einheit verbundenen Heiz- und Warmwasserkosten auf die einzelnen Nutzungsobjekte, nicht aber die Kostentragungspflicht der einzelnen Nutzer.« Zu § 2 Z 3: das Gesetz regelt die Aufteilung, nicht wer die Kosten zu tragen hat.
* OGH **RS0122298** (`ECLI:AT:OGH0002:2007:RS0122298`, 5Ob40/07d; 5Ob193/09g; 5Ob169/12g; 10Ob6/20k; 5Ob5/22d; 10Ob36/21y; 2022-06-21): »Wirtschaftliche Einheiten sind nach dem HeizKG nach den technischen Möglichkeiten der Zuordnung des Energieverbrauches zu bilden und nicht durch autonome Willensbildung, sei es im Rahmen der ordentlichen oder außerordentlichen Verwaltung nach WEG, sei es im Rahmen der Verwaltung nach ABGB. Liegen die technischen Voraussetzungen für die Abrechnung getrennter wirtschaftlicher Einheiten im Rahmen des Anforderungsprofiles des HeizKG an Messgenauigkeit und Beeinflussbarkeit der Energieabnahme vor, sind zur Erreichung der Ziele des HeizKG den technischen Möglichkeiten entsprechend getrennte wirtschaftliche Einheiten zu bilden, ohne dass eine davon abweichende autonome Festlegung durch den Wärmeabgeber oder gemeinsam mit den Wärmeabnehmern möglich wäre.« Zu § 2 Z 7: im Modell `getrennteEinheiten`.
* OGH **RS0134005** (`ECLI:AT:OGH0002:2022:RS0134005`, 5Ob5/22d; 2022-04-21): »Mit der Zählermiete werden Kosten der Errichtung und Finanzierung abgedeckt, die ausdrücklich nicht sonstige Kosten iSd § 2 Z 10 HeizKG sind.« Zu § 2 Z 10: im Modell `Kostenart.zaehlermiete`.
* OGH **RS0117385** (`ECLI:AT:OGH0002:2002:RS0117385`, 5Ob224/02f; 5Ob168/04y; 5Ob13/08k; 5Ob175/18y; 5Ob101/21w; 2021-08-05): »Ein mit dem Wohnungseigentümer abgeschlossener Hauptmietvertrag verleiht dem Hauptmieter nicht die Stellung eines Wärmeabnehmers. Abweichungen vom Nutzflächenschlüssel bei der Verteilung der Kosten einer gemeinsamen Wärmeversorgungsanlage können vom Mieter einer Eigentumswohnung nicht auf die Bestimmungen des Heizkostenabrechnungsgesetz gestützt und in einem Verfahren nach § 25 Abs 1 leg cit durchgesetzt werden; hiefür bieten sich nur die Bestimmungen des MRG (§§ 17, 24, 37 Abs 1 Z 9 und Z 12) an.« Zu § 2 Z 4: im Modell `Nutzerstellung.mittelbarAbgeleitet`.
* OGH **RS0131808** (`ECLI:AT:OGH0002:2017:RS0131808`, 5Ob99/17w; 5Ob83/18v; 10Ob6/20k; 2020-05-26): »Allein der Tatbestand der tatsächlichen Weitergabe der Wärme an die Wärmeabgeber löst ‑ unabhängig von der Frage der Rechtswirksamkeit zugrunde liegender Verträge ‑ die mit der Qualifikation als Wärmeabgeber iSd HeizKG verbundenen Rechtsfolgen aus. Das ergibt sich nicht nur aus der Definition des Wärmeabgebers in § 2 Z 3 HeizKG, die ausdrücklich auf die faktische Weitergabe abstellt, sondern auch aus dem Regelungsgegenstand des Heizkostenabrechnungsgesetzes.« Zu § 2 Z 3: im Modell zählt die tatsächliche Weitergabe (`istAbgeber`).
* OGH **RS0108576** (`ECLI:AT:OGH0002:1997:RS0108576`, 5Ob265/97z; 5Ob83/18v; 2018-06-12): »Von einer gemeinsamen Wärmeversorgungsanlage kann nur gesprochen werden, wenn die zu dieser Einheit gehörigen Räumlichkeiten die Wärmeenergie der Gemeinschaftsanlage über besondere Einrichtungen bzw Zuleitungen beziehen. Daß Räumlichkeiten ohne eigene Wärmeversorgungseinrichtung (hier:) durch Tür- oder sonstige Maueröffnungen miterwärmt werden, stellt keine "Versorgung" mit Wärme dar und erlaubt es nicht, diese Räumlichkeiten in die wirtschaftliche (Versorgungs-)Einheit im Sinne des § 2 Z 7 HeizKG einzubeziehen.« Zu § 2 Z 2 und 7: im Modell `versorgtUeberZuleitung`.
* LG **RFE0000146** (`ECLI:AT:LG00929:2006:RFE0000146`, 2R45/06t; 2006-03-20): »Ist eine verbrauchsabhängige Zuordnung der Wärmeenergie zu den einzelnen Gebäuden bereits technisch möglich, besteht kein Anlass, den Begriff der wirtschaftlichen Einheit auf mehrere Gebäude auszudehnen, auch wenn sie von derselben Heizanlage versorgt werden. Zum Begriff des Wärmeabgebers.« Entscheidung des LG; zu § 2 Z 7, deckt sich mit RS0122298.
* OGH **RS0108143** (`ECLI:AT:OGH0002:1997:RS0108143`, 5Ob150/97p; 1997-06-10): »Wenngleich es sich bei einem Trockenraum, der allgemeiner Benützung zugänglich ist, um ein Nutzungsobjekt im Sinne des § 2 Z 5 HeizKG handelt, ergibt sich daraus allein noch nicht die Tragung der für diesen Raum - wenngleich nach den Aufteilungsregeln des Heizkostengesetzes ermittelten - angefallenen Heizkosten.« Zu § 2 Z 5: ein Trockenraum zur allgemeinen Benützung ist Nutzungsobjekt; wer die Kosten trägt, sagt das nicht.

## Spannungen

* **Wirtschaftliche Einheit:** § 2 Z 7 sagt, es sei gleich, ob die Gebäude auf einer oder mehreren Liegenschaften stehen. RS0122298 (und RFE0000146) verlangen getrennte Einheiten, soweit die getrennte Erfassung technisch möglich ist, und lassen keine abweichende Festlegung zu. Der Wortlaut sagt zur Frage, wie fein zu teilen ist, nichts; das Modell führt die Rechtsprechung als eigene Funktion und behauptet nichts für den Fall, dass die Trennung nicht möglich ist.

## Befunde

* **Nutzerstellung (`abnehmer_nur_drei_stellungen`):** Wer sein Recht nicht unmittelbar vom Eigentümer oder Fruchtnießer ableitet (etwa Mieter einer Eigentumswohnung, RS0117385), ist nicht Abnehmer.
* **Versorgbare Nutzfläche (`keller_nur_versorgt`, `wohnung_zaehlt_jedenfalls`):** Die Nutzfläche nach dem WEG zählt „jedenfalls“, Keller und Hobbyraum nur, wenn sie von der gemeinsamen Anlage versorgt werden.
* **Abrechnungskosten (`abrechnungskosten_unangemessen_offen`):** Der Wortlaut nennt die „angemessenen“ Kosten; was mit dem unangemessenen Teil geschieht, sagt er nicht.
* **Finanzierung ist keine Versorgungskost (`errichtung_nie_versorgungskost`).**

**Annahmen:**
1. Maßgeblich für die neue Rechtslage der Kostenbegriffe ist der Beginn der Abrechnungsperiode am oder nach dem 31. Dezember 2021 (§ 29 Abs 10). Für frühere Perioden sagen die Funktionen nichts (`none`); die Vorfassungen und § 29 gehören zu Paket 2.
2. Die Begriffe Nutzungsobjekt und versorgbare Nutzfläche gelten nach § 29 Abs 1c erst für Perioden, die nach dem 30. Juni 2002 beginnen. Für Wärme ist der Inhalt seither gleich (Vorfassung `NOR40030018` spricht von der „beheizbaren“ Nutzfläche). Kälte kommt erst mit der geltenden Fassung dazu; für Kälte verlangt das Modell daher eine Periode ab dem 31. Dezember 2021.

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach dem Review): `kostenklasse` und `inkrafttreten2021` (geändert) 17 gültige Mutanten, alle getötet.

## Nicht modelliert

* @nicht-modelliert p1/abs1: Zielbestimmung. Ihre Voraussetzungen werden in §§ 3, 5 und 6 konkretisiert (`HeizKG.Aufteilung`, `HeizKG.Ausstattung`); eine zweite Funktion könnte dieselbe Frage anders beantworten.
* @nicht-modelliert p1/abs2: Umsetzungshinweis auf die Richtlinie 2012/27/EU ohne Rechtsfolge.
* @nicht-modelliert p2/t1/satz1: Einleitung der Begriffsbestimmungen.
* @nicht-modelliert p2/z11: Definition der Verbrauchsanteile; die Anteile sind Eingaben der Aufteilungsrechnung (`HeizKG.Aufteilung.aufteilung`).
* @nicht-modelliert p2/z12: Definition des unbestimmten Begriffs Stand der Technik; er ist überall eine Wertung.
* @nicht-modelliert p0: Titel, Fundstellen und Inhaltsverzeichnis, keine Rechtsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 0 bis 2 HeizKG, OGH RS0122298, RS0117385, RS0134005, RS0131808, RS0108576 | `abnehmer_nur_drei_stellungen`, `wohnung_zaehlt_jedenfalls`, `keller_nur_versorgt`, `errichtung_nie_versorgungskost`, `abrechnungskosten_unangemessen_offen`

namespace AustrianLawLean.HeizKG.Begriffe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HeizKG.Aufteilung

/-! ## Stichtage -/

/-- § 29 Abs 10: Die Abrechnungsperiode, die am oder nach dem 31. Dezember 2021 begonnen hat, unterliegt der
    geltenden Fassung ohne Einschränkung. -/
def neuePeriode (beginn : Datum) : Bool := Datum.le ⟨2021, 12, 31⟩ beginn

/-- § 29 Abs 1e: Mit Ablauf des Kundmachungstages von BGBl. I Nr. 101/2021 (4. Juni 2021) tritt die geltende
    Fassung in Kraft, also am 5. Juni 2021 (gemeinsame Konstante für die §§ 5, 7, 8, 10 und 11 dieses Pakets). -/
def inkrafttreten2021 : Datum := ⟨2021, 6, 5⟩

/-- § 29 Abs 1c: § 2 Z 5 und 6 gelten erst für Perioden, die nach dem 30. Juni 2002 beginnen. -/
def periodeNachJuni2002 (beginn : Datum) : Bool := Datum.lt ⟨2002, 6, 30⟩ beginn

/-- Grenztage: 30. und 31. Dezember 2021, 30. Juni und 1. Juli 2002. -/
theorem heizkg_stichtage_grenzen :
    neuePeriode ⟨2021, 12, 30⟩ = false ∧ neuePeriode ⟨2021, 12, 31⟩ = true ∧
    periodeNachJuni2002 ⟨2002, 6, 30⟩ = false ∧ periodeNachJuni2002 ⟨2002, 7, 1⟩ = true := by
  decide

/-! ## Wärme und Kälte (Z 1, 1a) -/

/-- Wofür Energie verwendet wird. -/
inductive Zweck where
  | raumheizung
  | warmwasser
  | raumkuehlung
  deriving DecidableEq, Repr

/-- § 2 Z 1 und 1a: Raumwärme und Warmwasserbereitung sind Wärme, Raumkühlung ist Kälte (Energieart wie in § 10).

    @key p2/z1, p2/z1a -/
def energieart : Zweck → Energieart
  | .raumheizung => .heizungWarmwasser
  | .warmwasser => .heizungWarmwasser
  | .raumkuehlung => .kaelte

/-- Warmwasser ist Wärme, die Kühlung ist Kälte. -/
theorem energieart_beispiele :
    energieart .warmwasser = .heizungWarmwasser ∧ energieart .raumheizung = .heizungWarmwasser ∧
    energieart .raumkuehlung = .kaelte := by decide

/-! ## Versorgungsanlage, Abgeber, Abnehmer (Z 2 bis 4) -/

/-- § 2 Z 2: gemeinsame Versorgungsanlage: erzeugt und stellt bereit, und zumindest eine der versorgten
    wirtschaftlichen Einheiten hat mindestens vier Nutzungsobjekte.

    @key p2/z2 -/
def istGemeinsameAnlage (erzeugtUndStelltBereit : Bool) (objekteJeEinheit : List Nat) : Bool :=
  erzeugtUndStelltBereit && objekteJeEinheit.any (fun n => 4 ≤ n)

/-- Genau vier Objekte in einer Einheit reichen, auch wenn die andere nur eine hat; drei und drei reichen nicht. -/
theorem gemeinsame_anlage_grenzen :
    istGemeinsameAnlage true [1, 4] = true ∧ istGemeinsameAnlage true [3, 3] = false ∧
    istGemeinsameAnlage false [8] = false ∧ istGemeinsameAnlage true [] = false := by decide

/-- § 2 Z 3: Abgeber ist, wer die Anlage im eigenen Namen betreibt und unmittelbar weitergibt (lit a) oder
    vom Erzeuger übernimmt und im eigenen Namen weitergibt (lit b). Nach RS0131808 zählt die tatsächliche
    Weitergabe, nicht die Wirksamkeit eines Vertrags; beide `Weitergabe`-Eingaben meinen das Tatsächliche.

    @key p2/z3/satz1, p2/z3/lita, p2/z3/litb -/
def istAbgeber (betreibtImEigenenNamen gibtUnmittelbarWeiter uebernimmtVomErzeuger gibtImEigenenNamenWeiter : Bool) :
    Bool :=
  (betreibtImEigenenNamen && gibtUnmittelbarWeiter) || (uebernimmtVomErzeuger && gibtImEigenenNamenWeiter)

/-- Jeder der beiden Wege genügt, eine Hälfte allein nicht. -/
theorem abgeber_wege :
    istAbgeber true true false false = true ∧ istAbgeber false false true true = true ∧
    istAbgeber true false false true = false ∧ istAbgeber false true true false = false := by decide

/-- Wie jemand ein Nutzungsobjekt nutzt. -/
inductive Nutzerstellung where
  /-- § 2 Z 4 lit a: Eigentümer oder Fruchtnießer des Gebäudes. -/
  | eigentuemerOderFruchtniesser
  /-- § 2 Z 4 lit b: Benützungsrecht unmittelbar vom Eigentümer oder Fruchtnießer abgeleitet. -/
  | unmittelbarAbgeleitet
  /-- § 2 Z 4 lit c: Wohnungseigentümer. -/
  | wohnungseigentuemer
  /-- Recht nur mittelbar abgeleitet, etwa Mieter eines Wohnungseigentümers (RS0117385). -/
  | mittelbarAbgeleitet
  deriving DecidableEq, Repr

/-- § 2 Z 4: Abnehmer ist, wer ein versorgtes Nutzungsobjekt in einer der drei Stellungen nutzt.

    @key p2/z4/satz1, p2/z4/lita, p2/z4/litb, p2/z4/litc, p2/z4/s1 -/
def istAbnehmer (stellung : Nutzerstellung) (nutztVersorgtesObjekt : Bool) : Bool :=
  nutztVersorgtesObjekt &&
    match stellung with
    | .mittelbarAbgeleitet => false
    | _ => true

/-- Abnehmer ist genau, wer nutzt und nicht bloß mittelbar berechtigt ist. -/
theorem abnehmer_nur_drei_stellungen (s : Nutzerstellung) (n : Bool) :
    istAbnehmer s n = true ↔ n = true ∧ s ≠ .mittelbarAbgeleitet := by
  cases s <;> cases n <;> simp [istAbnehmer]

/-! ## Nutzungsobjekte und versorgbare Nutzfläche (Z 5, 6) -/

/-- Art eines Raumes als Nutzungsobjekt. -/
inductive Objektart where
  | wohnung
  | sonstigeRaeumlichkeit
  | abstellplatz
  /-- Räume der allgemeinen Benützung oder deren Zweck eine ausschließliche Benützung ausschließt (Hobbyraum, Sauna). -/
  | allgemeinraum
  deriving DecidableEq, Repr

/-- § 2 Z 5: Ist ein versorgter Raum ein Nutzungsobjekt? Ein Abstellplatz nur, wenn der Verbrauch durch Messung
    zugeordnet und vom Abnehmer beeinflusst werden kann (`messbarUndBeeinflussbar`). Ein nicht versorgter Raum ist
    keines. `versorgt` meint vor dem 31. Dezember 2021 die Versorgung mit Wärme (Annahme 2). `none`: die Periode beginnt nicht nach dem 30. Juni 2002, die Vorfassung ist nicht modelliert.

    @key p2/z5 -/
def istNutzungsobjekt (periodenBeginn : Datum) (art : Objektart) (versorgt : Bool)
    (messbarUndBeeinflussbar : Wertung) : Option Wertung :=
  if periodeNachJuni2002 periodenBeginn = false then none
  else some (if versorgt = false then .nein
    else match art with
      | .abstellplatz => messbarUndBeeinflussbar
      | _ => .ja)

/-- Ein versorgter Trockenraum ist Nutzungsobjekt (RS0108143), ein Abstellplatz hängt an Messung und
    Beeinflussbarkeit, ein nicht versorgter Raum ist keines, und vor dem 1. Juli 2002 wird nichts gesagt. -/
theorem nutzungsobjekt_beispiele :
    istNutzungsobjekt ⟨2025, 1, 1⟩ .allgemeinraum true .offen = some .ja ∧
    istNutzungsobjekt ⟨2025, 1, 1⟩ .abstellplatz true .offen = some .offen ∧
    istNutzungsobjekt ⟨2025, 1, 1⟩ .abstellplatz true .nein = some .nein ∧
    istNutzungsobjekt ⟨2025, 1, 1⟩ .wohnung false .ja = some .nein ∧
    istNutzungsobjekt ⟨2002, 6, 30⟩ .wohnung true .ja = none ∧
    istNutzungsobjekt ⟨2002, 7, 1⟩ .wohnung true .ja = some .ja := by decide

/-- Art einer Fläche für die versorgbare Nutzfläche. -/
inductive Flaechenart where
  /-- Nutzfläche nach § 2 Abs 7 in Verbindung mit § 7 WEG 2002 ohne offene Loggien. -/
  | wegNutzflaeche
  | offeneLoggia
  | abstellplatz
  /-- Sonstige Räume im Sinne der Z 5 sowie Keller-, Dachboden-, Hobbyräume und Saunen. -/
  | nebenraum
  deriving DecidableEq, Repr

/-- § 2 Z 6 lit a und b: zählt eine Fläche zur versorgbaren Nutzfläche? Die Nutzfläche nach dem WEG zählt
    „jedenfalls“, offene Loggien nie, Abstellplätze und Nebenräume nur, wenn sie versorgt werden.

    @key p2/z6/satz1, p2/z6/lita, p2/z6/litb -/
def zaehltZurNutzflaeche (art : Flaechenart) (versorgt : Bool) : Bool :=
  match art with
  | .wegNutzflaeche => true
  | .offeneLoggia => false
  | .abstellplatz => versorgt
  | .nebenraum => versorgt

/-- Die Nutzfläche einer Wohnung zählt, auch wenn sie nicht versorgt wird. -/
theorem wohnung_zaehlt_jedenfalls (v : Bool) : zaehltZurNutzflaeche .wegNutzflaeche v = true := rfl

/-- Keller und Abstellplätze zählen nur versorgt; die offene Loggia nie. -/
theorem keller_nur_versorgt :
    zaehltZurNutzflaeche .nebenraum true = true ∧ zaehltZurNutzflaeche .nebenraum false = false ∧
    zaehltZurNutzflaeche .abstellplatz true = true ∧ zaehltZurNutzflaeche .abstellplatz false = false ∧
    zaehltZurNutzflaeche .offeneLoggia true = false := by decide

/-- Eine Fläche (in Hundertstel Quadratmetern). -/
structure Flaeche where
  art : Flaechenart
  groesse : Nat
  versorgt : Bool
  deriving DecidableEq, Repr

/-- § 2 Z 6: versorgbare Nutzfläche in Hundertstel Quadratmetern, die Summe der zählenden Flächen. `none`: Die
    Periode ist für die Energieart noch nicht nach der geltenden Fassung zu beurteilen (Wärme: § 29 Abs 1c,
    Beginn nach dem 30. Juni 2002; Kälte: Beginn ab 31. Dezember 2021, Annahme 2). -/
def versorgbareNutzflaeche (periodenBeginn : Datum) (art : Energieart) (flaechen : List Flaeche) : Option Nat :=
  let anwendbar := match art with
    | .heizungWarmwasser => periodeNachJuni2002 periodenBeginn
    | .kaelte => neuePeriode periodenBeginn
  if anwendbar = false then none
  else some ((flaechen.filter (fun f => zaehltZurNutzflaeche f.art f.versorgt)).map (·.groesse)).sum

/-- Wohnung 70 m², versorgter Keller 8 m², unversorgter Keller 6 m², offene Loggia 4 m²: 78 m². Vor dem
    Stichtag nichts; für Kälte gilt der spätere Stichtag. -/
theorem versorgbare_nutzflaeche_beispiele :
    versorgbareNutzflaeche ⟨2025, 1, 1⟩ .heizungWarmwasser
      [⟨.wegNutzflaeche, 7000, true⟩, ⟨.nebenraum, 800, true⟩, ⟨.nebenraum, 600, false⟩,
        ⟨.offeneLoggia, 400, true⟩] = some 7800 ∧
    versorgbareNutzflaeche ⟨2002, 6, 30⟩ .heizungWarmwasser [⟨.wegNutzflaeche, 7000, true⟩] = none ∧
    versorgbareNutzflaeche ⟨2002, 7, 1⟩ .heizungWarmwasser [⟨.wegNutzflaeche, 7000, true⟩] = some 7000 ∧
    versorgbareNutzflaeche ⟨2021, 12, 30⟩ .kaelte [⟨.wegNutzflaeche, 7000, true⟩] = none ∧
    versorgbareNutzflaeche ⟨2021, 12, 31⟩ .kaelte [⟨.wegNutzflaeche, 7000, true⟩] = some 7000 := by decide

/-! ## Wirtschaftliche Einheit (Z 7) -/

/-- § 2 Z 7: eine Mehrzahl (mindestens zwei) von Nutzungsobjekten mit gemeinsamer Versorgung und gemeinsamer
    Abrechnung; ob die Gebäude auf einer oder mehreren Liegenschaften stehen, ist nach dem Wortlaut gleich und
    daher keine Eingabe.

    @key p2/z7 -/
def istWirtschaftlicheEinheit (objekte : Nat) (gemeinsameVersorgung gemeinsameAbrechnung : Bool) : Bool :=
  2 ≤ objekte && gemeinsameVersorgung && gemeinsameAbrechnung

/-- Zwei Objekte reichen, eines nicht; beides Gemeinsame ist nötig. -/
theorem wirtschaftliche_einheit_grenzen :
    istWirtschaftlicheEinheit 2 true true = true ∧ istWirtschaftlicheEinheit 1 true true = false ∧
    istWirtschaftlicheEinheit 8 false true = false ∧ istWirtschaftlicheEinheit 8 true false = false := by decide

/-- RS0108576: Versorgt ist ein Raum nur über eigene Einrichtungen oder Zuleitungen; bloßes Miterwärmen durch
    Türöffnungen genügt nicht. -/
def versorgtUeberZuleitung (eigeneEinrichtungOderZuleitung nurMiterwaermt : Bool) : Bool :=
  eigeneEinrichtungOderZuleitung && !nurMiterwaermt

/-- Miterwärmt ist nicht versorgt. -/
theorem miterwaermt_nicht_versorgt :
    versorgtUeberZuleitung true false = true ∧ versorgtUeberZuleitung false false = false ∧
    versorgtUeberZuleitung true true = false := by decide

/-- RS0122298 (zu einer früheren Fassung): Ist die getrennte Abrechnung technisch möglich, sind getrennte
    Einheiten zu bilden. Sonst sagt der Rechtssatz nichts: `none`. -/
def getrennteEinheiten (technischMoeglich : Wertung) : Option Bool :=
  match technischMoeglich with
  | .ja => some true
  | .nein => none
  | .offen => none

/-- Nur das bejahte technische Vermögen verlangt Trennung. -/
theorem getrennte_einheiten_nur_bei_ja :
    getrennteEinheiten .ja = some true ∧ getrennteEinheiten .nein = none ∧
    getrennteEinheiten .offen = none := by decide

/-! ## Versorgungskosten (Z 8 bis 10) -/

/-- Woraus die Versorgungskosten bestehen. -/
inductive Versorgungsfall where
  /-- Eigener Betrieb: Energiekosten und sonstige Kosten des Betriebes. -/
  | eigenbetrieb (k : Kosten)
  /-- Lieferung nach § 4 Abs 2: Kosten nach den vereinbarten oder behördlich festgesetzten Preisen (Cent). -/
  | lieferung (preisKosten : Nat)
  deriving DecidableEq, Repr

/-- § 2 Z 8: die Versorgungskosten in Cent.

    @key p2/z8 -/
def versorgungskosten : Versorgungsfall → Nat
  | .eigenbetrieb k => k.gesamt
  | .lieferung p => p

/-- Eigenbetrieb addiert, Lieferung nimmt die Preiskosten. -/
theorem versorgungskosten_beispiele :
    versorgungskosten (.eigenbetrieb ⟨100000, 20000⟩) = 120000 ∧ versorgungskosten (.lieferung 130000) = 130000 := by
  decide

/-- Eine Aufwendung. -/
inductive Kostenart where
  /-- § 2 Z 9: Energieträger, die in Wärme oder Kälte umgewandelt werden (Kohle, Öl, Gas, Strom, Biomasse, Abwärme). -/
  | brennstoff
  /-- § 2 Z 9: sonst für den Betrieb nötige Energieträger (Strom für Pumpe, Brenner, Regelung). -/
  | betriebsstrom
  | betreuungWartung
  | verschleissteil
  /-- § 2 Z 10: „alle übrigen Kosten des Betriebes“, die unter keine andere Art fallen. Errichtung, Finanzierung,
      Erhaltung und Verbesserung (und die Zählermiete) gehen vor und sind hier nicht gemeint. -/
  | uebrigeBetriebskosten
  /-- § 2 Z 10: „die angemessenen Kosten der Abrechnung“. -/
  | abrechnung (angemessen : Wertung)
  | errichtung
  | finanzierung
  | erhaltungVerbesserung
  /-- Zählermiete: nach RS0134005 (zu § 2 Z 10) Kosten der Errichtung und Finanzierung. -/
  | zaehlermiete
  deriving DecidableEq, Repr

/-- Einordnung einer Aufwendung. -/
inductive Kostenklasse where
  | energiekosten
  | sonstigeKosten
  | keineVersorgungskosten
  /-- Das Gesetz sagt es nicht. -/
  | nichtGeregelt
  /-- Die Wertung ‚angemessen‘ ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2 Z 9 und 10: Einordnung einer Aufwendung bei einer Periode nach neuem Recht; `none` bei älteren Perioden
    (Annahme 1).

    @key p2/z9, p2/z10 -/
def kostenklasse (periodenBeginn : Datum) (k : Kostenart) : Option Kostenklasse :=
  if neuePeriode periodenBeginn = false then none
  else some (match k with
    | .brennstoff => .energiekosten
    | .betriebsstrom => .energiekosten
    | .betreuungWartung => .sonstigeKosten
    | .verschleissteil => .sonstigeKosten
    | .uebrigeBetriebskosten => .sonstigeKosten
    | .abrechnung .ja => .sonstigeKosten
    | .abrechnung .nein => .nichtGeregelt
    | .abrechnung .offen => .offen
    | .errichtung => .keineVersorgungskosten
    | .finanzierung => .keineVersorgungskosten
    | .erhaltungVerbesserung => .keineVersorgungskosten
    | .zaehlermiete => .keineVersorgungskosten)

/-- Alle Arten in neuen Perioden, und nichts davor. -/
theorem kostenklasse_beispiele :
    kostenklasse ⟨2025, 1, 1⟩ .brennstoff = some .energiekosten ∧
    kostenklasse ⟨2025, 1, 1⟩ .betriebsstrom = some .energiekosten ∧
    kostenklasse ⟨2025, 1, 1⟩ .betreuungWartung = some .sonstigeKosten ∧
    kostenklasse ⟨2025, 1, 1⟩ .verschleissteil = some .sonstigeKosten ∧
    kostenklasse ⟨2025, 1, 1⟩ .uebrigeBetriebskosten = some .sonstigeKosten ∧
    kostenklasse ⟨2025, 1, 1⟩ (.abrechnung .ja) = some .sonstigeKosten ∧
    kostenklasse ⟨2025, 1, 1⟩ (.abrechnung .offen) = some .offen ∧
    kostenklasse ⟨2025, 1, 1⟩ .zaehlermiete = some .keineVersorgungskosten ∧
    kostenklasse ⟨2021, 12, 30⟩ .brennstoff = none := by decide

/-- Errichtung, Finanzierung, Erhaltung und Verbesserung sind nie Versorgungskosten. -/
theorem errichtung_nie_versorgungskost :
    kostenklasse ⟨2025, 1, 1⟩ .errichtung = some .keineVersorgungskosten ∧
    kostenklasse ⟨2025, 1, 1⟩ .finanzierung = some .keineVersorgungskosten ∧
    kostenklasse ⟨2025, 1, 1⟩ .erhaltungVerbesserung = some .keineVersorgungskosten := by decide

/-- Unangemessene Abrechnungskosten: das Gesetz sagt nur, dass die angemessenen zählen. -/
theorem abrechnungskosten_unangemessen_offen :
    kostenklasse ⟨2025, 1, 1⟩ (.abrechnung .nein) = some .nichtGeregelt := by decide

end AustrianLawLean.HeizKG.Begriffe

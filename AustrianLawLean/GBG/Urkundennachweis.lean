import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Urkunden: Auslandsurkunden, Vollmacht, besondere Urkunden und Zeugen (GBG §§ 28, 31 bis 34)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 28 (`NOR12025544`), § 31 (`NOR40204928`), § 32 (`NOR12025548`), § 33 (`NOR40173191`), § 34 (`NOR40021736`). Frühere Fassungen zum Vergleich: § 27 (`NOR12025543`), § 27 (`NOR40099853`), § 31 (`NOR12025547`), § 31 (`NOR40099854`), § 33 (`NOR40099855`), § 34 (`NOR12035043`).

§§ 31, 32 und 33 sind nur in den Absätzen abgedeckt, die `GBG.Eintragung` nicht rechnet.

Zitate:
* **§ 28 GBG:** „Inwiefern Rechte, die dritte Personen im Vertrauen auf die öffentlichen Bücher erwerben, angefochten werden können, wird in den §§ 63 ff. bestimmt.“
* **§ 31 Abs 1 GBG:** „Die Einverleibung (§ 8 Z 1) kann nur auf Grund öffentlicher Urkunden oder solcher Privaturkunden geschehen, auf denen die Unterschriften der Parteien gerichtlich oder notariell beglaubigt sind und der Beglaubigungsvermerk bei natürlichen Personen auch das Geburtsdatum enthält.“
* **§ 31 Abs 2 GBG:** „Die gerichtliche oder notarielle Beglaubigung der Unterschrift auf einer Privaturkunde ist nicht erforderlich, wenn diese Urkunde mit der genehmigenden Erklärung einer Behörde des Bundes oder eines Landes versehen ist, die berufen erscheint, die Interessen desjenigen wahrzunehmen, dessen Recht beschränkt, belastet, aufgehoben oder auf eine andere Person übertragen werden soll.“
* **§ 31 Abs 3 Satz 1 GBG:** „Die Beglaubigung ausländischer Urkunden wird durch Staatsverträge geregelt.“
* **§ 31 Abs 3 Satz 2 GBG:** „Urkunden, die von der österreichischen Vertretungsbehörde, in deren Sprengel die Urkunde errichtet oder beglaubigt worden ist, oder von der inländischen Vertretungsbehörde des Staates, in dem die Urkunde errichtet oder beglaubigt worden ist, beglaubigt sind, bedürfen keiner weiteren Beglaubigung.“
* **§ 31 Abs 4 GBG:** „Besteht weder für den Staat, in dem die ausländische Urkunde ausgestellt wurde, eine österreichische Vertretungsbehörde noch für Österreich eine Vertretungsbehörde dieses Staates, so kann das Bundesministerium für Justiz von der nach den bestehenden Vorschriften erforderlichen diplomatischen Beglaubigung (Abs. 3) Nachsicht erteilen.“
* **§ 31 Abs 5 GBG:** „Das gleiche gilt, wenn die Einholung einer Beglaubigung nach Abs. 3 infolge außergewöhnlicher Verhältnisse unmöglich ist oder doch auf erhebliche Schwierigkeiten stößt.“
* **§ 31 Abs 6 GBG:** „Auf Grund von Urkunden eines Machthabers kann eine Einverleibung gegen den Machtgeber überdies nur dann bewilligt werden, wenn die von diesem ausgefertigte Vollmacht entweder auf das bestimmte Geschäft lautet oder nicht früher als drei Jahre vor dem Ansuchen um die Einverleibung ausgestellt ist oder eine Vorsorgevollmacht oder gewählte Erwachsenenvertretung ist.“
* **§ 32 Abs 1 Satz 1 GBG:** „Privaturkunden, auf Grund deren eine Einverleibung stattfinden soll, müssen außer den Erfordernissen der §§ 26, 27 enthalten:“
* **§ 32 Abs 1 lit a GBG:** „die genaue Angabe der Liegenschaft oder des Rechtes, in betreff deren die Einverleibung erfolgen soll;“
* **§ 32 Abs 1 lit b GBG:** „die ausdrückliche Erklärung desjenigen, dessen Recht beschränkt, belastet, aufgehoben oder auf eine andere Person übertragen werden soll, daß er in die Einverleibung einwillige.“
* **§ 32 Abs 2 Satz 1 GBG:** „Diese Erklärung kann auch in einer besonderen Urkunde oder in dem Grundbuchsgesuch abgegeben werden.“
* **§ 32 Abs 2 Satz 2 GBG:** „In solchen Fällen muß aber die Urkunde oder das Gesuch, in dem die Erklärung enthalten ist, mit den Erfordernissen zur Einverleibung versehen sein.“
* **§ 33 Abs 1 Satz 1 GBG:** „Öffentliche Urkunden, auf Grund deren Einverleibungen stattfinden können, sind:“
* **§ 33 Abs 1 lit a GBG:** „die über Rechtsgeschäfte von einer öffentlichen Behörde oder von einem Notar innerhalb der Grenzen ihrer Amtsbefugnisse aufgenommenen Urkunden, wenn sie mit den im § 32 vorgeschriebenen Erfordernissen versehen sind;“
* **§ 33 Abs 1 lit b GBG:** „die von den Gerichten oder anderen dazu berechtigten Behörden oder Personen aufgenommenen exekutionsfähigen Vergleiche;“
* **§ 33 Abs 1 lit c GBG:** „Zahlungsaufträge über gesetzliche Gebühren und Beiträge sowie Ausweise über rückständige Steuern und öffentliche Abgaben, insoweit sie nach den bestehenden Gesetzen vollziehbar sind;“
* **§ 33 Abs 1 lit d Satz 1 GBG:** „andere Urkunden, die die Eigenschaft eines gerichtlich vollziehbaren Ausspruches einer öffentlichen Behörde haben.“
* **§ 33 Abs 1 lit d Satz 2 GBG:** „Dahin gehören insbesondere rechtskräftige Erkenntnisse, Beschlüsse über bücherliche Einverleibungen und Löschungen zur Ausführung des Verteilungsbeschlusses (§ 237 EO), Amtsbestätigungen über die freiwillige Versteigerung einer Liegenschaft, die Einantwortungsbeschlüsse und Amtsbestätigungen der Verlassenschaftsgerichte (§§ 178 und 182 AußStrG) sowie Europäische Nachlasszeugnisse und Erbenbescheinigungen von Behörden, die nach der EuErbVO zu ihrer Ausstellung zuständig sind.“
* **§ 33 Abs 2 Satz 1 GBG:** „Das Bundesministerium für Justiz ist berechtigt zu erklären, ob und unter welchen Voraussetzungen Einverleibungen auf Grund ausländischer Urkunden stattfinden können, die am Ort ihrer Errichtung als öffentliche Urkunden gelten.“
* **§ 33 Abs 2 Satz 2 GBG:** „Die Erklärung ist für die Gerichte bindend.“
* **§ 34 Abs 1 Satz 1 GBG:** „In geringfügigen Grundbuchssachen wird das zum Zweck einer grundbücherlichen Einverleibung vorgeschriebene Erfordernis der gerichtlichen oder notariellen Beglaubigung der Unterschriften einer Privaturkunde durch die Mitfertigung von zwei glaubwürdigen Personen als Zeugen ersetzt, wenn die Einverleibung in dem einem Gerichtshof erster Instanz zugewiesenen Sprengel, in dem die Urkunde errichtet worden ist, vorgenommen werden soll.“
* **§ 34 Abs 1 Satz 2 GBG:** „Die Zeugen haben die Unterschrift ihres Vor- und Zunamens, die Angabe ihres Gewerbes oder ihrer Beschäftigung, ihres Wohnortes, Alters sowie die Erklärung eigenhändig beizusetzen, daß ihnen der, dessen Unterschrift sie als echt bestätigen, persönlich bekannt sei.“
* **§ 34 Abs 2 Satz 1 GBG:** „Die Bestimmungen des Abs. 1 finden keine Anwendung:“
* **§ 34 Abs 2 Z 1 GBG:** „auf landtäfliche Urkunden;“
* **§ 34 Abs 2 Z 2 GBG:** „auf Vollmachten;“
* **§ 34 Abs 2 Z 3 GBG:** „auf Urkunden, in denen der Betrag einer Forderung oder der Preis oder der Wert einer Liegenschaft oder eines Rechtes überhaupt nicht bestimmt ist oder in denen die angegebene Summe ohne Zinsen und Nebengebühren den Betrag von 600 Euro übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Übergangsrecht (§ 137 GBG, am RIS gelesen; die früheren Fassungen mit `--datum` geholt):**

| Norm | gilt ab | maßgebliches Ereignis | vorher |
|---|---|---|---|
| § 27 Abs 2, 3 (Firmenbuch- und Vereinsnummer; `NOR40099853`) | 1. 1. 2009 | Datum der Urkunde (auch wenn nur eine Erklärung vorher unterfertigt ist) | `NOR12025543` |
| § 27 Abs 1 Satz 2 (Lesbarkeit; `NOR40138273`) | 1. 5. 2012 | Datum der Urkunde (ebenso) | `NOR40099853` |
| § 31 Abs 6 (Vorsorgevollmacht; `NOR40099854`) | 1. 1. 2009 | Datum der Urkunde | `NOR12025547` |
| § 31 Abs 6 (gewählte Erwachsenenvertretung; `NOR40204928`) | 1. 8. 2018 | keine eigene Übergangsregel | `NOR40099854` |
| § 33 Abs 1 lit d (Europäisches Nachlasszeugnis; `NOR40173191`) | 17. 8. 2015 | Tod am oder nach diesem Tag | `NOR40099855` |
| § 34 (600 Euro statt 8 000 S; `NOR40021736`) | 1. 1. 2002 | keine Übergangsregel | `NOR12035043` |

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0117359** (`ECLI:AT:OGH0002:2003:RS0117359`): nicht modelliert: Bedenken gegen die Glaubwürdigkeit eines Zeugen (§ 34), Einzelfall.
* **RS0060687** (`ECLI:AT:OGH0002:1961:RS0060687`): Lesart zu § 34 Abs 2 Z 3 (`zeugenErsetzenBeglaubigung`, `betragCent`): Der Wert muss aus der Urkunde hervorgehen. »Die "Geringfügigkeit" der Grundbuchssache muß sich aus dem Urkundeninhalt ergeben, dh es muß in der Urkunde selbst durch die Parteien der Wert des einzutragenden Rechtes festgelegt sein. Die (nachträgliche) Beisetzung eines "Wertes für die Gebührenbemessung" durch eine Partei genügt nicht.«
* **RS0125508** (`ECLI:AT:OGH0002:2009:RS0125508`): Zu § 31 Abs 6 (`vollmachtGenuegt`), Lesart: keine Heilung durch eine spätere Vollmacht. »Wenn eine (allgemeine) Vollmacht bei Gesuchseinbringung ihre grundbuchsrechtliche Legitimation für die Unterfertigung eines Vertrags zum Zweck einer Einverleibung gegen den Machtgeber aufgrund ihres drei Jahre übersteigenden Alters bereits verloren hatte, dann vermag die Ausstellung einer weiteren Vollmacht, die den zeitlichen Anforderungen des § 31 Abs 6 GBG genügt, deshalb keine Sanierung zu bewirken, weil die spätere Vollmacht ja gerade nicht Grundlage für den seinerzeitigen Vertragsabschluss war und insoweit nicht zurückwirken kann. Eine nachträgliche Ratihabition (Genehmigung, Bestätigung) des Vertrags durch den (wieder) mit einer tauglichen Vollmacht ausgestatteten Machthaber oder durch den Machtgeber ist daher unumgänglich. Die Bewilligung (lediglich) der Vormerkung entspricht bei dieser Sachlage dem Gesetz (§ 35 GBG), der Rechtsprechung und Lehre.«
* **RS0060604** (`ECLI:AT:OGH0002:1982:RS0060604`): nicht modelliert: Bedenken gegen die Vertretungsmacht (§ 94 Abs 1 Z 2, Paket 2).
* **RS0060571** (`ECLI:AT:OGH0002:1961:RS0060571`): nicht modelliert: Zustellung bei Eintragung gegen den Machtgeber.

**VwGH und VfGH** (Rechtssätze, „GBG § n“, abgefragt am 22. Dezember 2026):

* VwGH (`ECLI:AT:VWGH:2012:2012070031.X02`): Zu § 33, nur zitiert: Behördliche Genehmigungen und Bescheide für die Eintragung brauchen die Bestätigung der Rechtskraft.
* Nicht modelliert (Gebühren-, Agrar-, Bau-, Wasser-, Straßen-, Verfahrensrecht oder ohne Aussage zu den gerechneten Fragen): VwGH `ECLI:AT:VWGH:2012:2009100188.X05`, VwGH `ECLI:AT:VWGH:2012:2012070031.X03`, VwGH `ECLI:AT:VWGH:2012:2012070031.X04`, VwGH `ECLI:AT:VWGH:1981:1979001986.X01`.

## Spannungen

Keine dokumentierte Abweichung zwischen Wortlaut und Rechtsprechung in den gerechneten Fragen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob eine vor 2009 datierte, mehr als drei Jahre alte Vorsorgevollmacht genügt: Abs 4 sagt, dass solche Urkunden
  ‚bloß‘ den alten Bestimmungen genügen müssen; ob das die neue Erleichterung ausschließt, ist nicht gesagt (offen).
* Der dritte Jahrestag vor einem Ansuchen am 29. Februar: offen.
* § 31 Abs 3 bis 5 sagen nicht, was bei anderen Beglaubigungen gilt.

## Befunde

* **Drei Jahre (`vollmacht_drei_jahre_grenze`):** Eine am dritten Jahrestag vor dem Ansuchen ausgestellte Vollmacht
  ist noch nicht ‚früher als drei Jahre‘.
* **Zeugen nur in geringfügigen Sachen (`zeugen_nur_geringfuegig`):** Nie bei Vollmachten und landtäflichen Urkunden,
  nie ohne bestimmte Summe.
* **Lesbarkeit erst ab 2012 (`lesbarkeit_erst_ab_2012`).**

## Annahmen

* Beträge sind in Cent; 600 Euro sind 60 000 Cent, ohne Zinsen und Nebengebühren.
* Ob eine Urkunde einen ‚gerichtlich vollziehbaren Ausspruch‘ enthält, ist eine `Wertung`.
* Die Vollmacht, die nach dem Ansuchen ausgestellt ist, wird nicht bewertet (offen).

## Nicht modelliert

Staatsverträge über die Beglaubigung (§ 31 Abs 3 Satz 1), die Erklärung des Justizministeriums über ausländische
Urkunden (§ 33 Abs 2), die Eigenschaften der Zeugen im Einzelnen (§ 34 Abs 1 Satz 2 ist eine Eingabe), die Anfechtung
nach §§ 63 ff (§ 28, Paket 2), der Betrag in Schilling vor 2002.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 31, 32, 33, 34 GBG, OGH RS0060687, RS0125508 | `vollmacht_drei_jahre_grenze`, `zeugen_nur_geringfuegig`, `lesbarkeit_erst_ab_2012`

/-! @nicht-modelliert 10001941/p28/t1: Verweis auf die Anfechtung nach den §§ 63 ff (Paket 2).
    @nicht-modelliert 10001941/p31/abs3/satz1: Verweis auf Staatsverträge.
    @nicht-modelliert 10001941/p33/abs2: Ermächtigung des Justizministeriums zu einer Erklärung. -/

namespace AustrianLawLean.GBG.Urkundennachweis

open AustrianLawLean.GBG.Eintragung (Urkunde Mangel maengel)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 27 Abs 1 Satz 2 mit § 137 Abs 5: Die Mängel nach dem Datum der ersten Unterfertigung: vor dem 1. Mai 2012 ist die Lesbarkeit für die Urkundendatenbank nicht verlangt. Die übrigen Mängel wie `maengel`.
    @key 10001941/p27/abs1/satz2 -/
def maengelNachDatum (u : Urkunde) (ersteUnterfertigung : Datum) : List Mangel :=
  if Datum.lt ersteUnterfertigung ⟨2012, 5, 1⟩ then (maengel u).filter (· != .nichtLesbar) else maengel u

/-- Wer eine ausländische Urkunde beglaubigt hat (§ 31 Abs 3 Satz 2). -/
inductive Auslandsbeglaubigung where
  /-- Österreichische Vertretungsbehörde, in deren Sprengel errichtet oder beglaubigt. -/
  | oesterreichischeVertretung
  /-- Inländische Vertretungsbehörde des Staates der Errichtung oder Beglaubigung. -/
  | vertretungDesAuslandsInOesterreich
  | andere
  deriving DecidableEq, Repr

/-- § 31 Abs 3 Satz 2: Braucht die Urkunde keine weitere Beglaubigung? Bei den beiden genannten ja; sonst sagt Satz 2 nichts.
    @key 10001941/p31/abs3/satz2 -/
def keineWeitereBeglaubigung : Auslandsbeglaubigung → Wertung
  | .oesterreichischeVertretung | .vertretungDesAuslandsInOesterreich => .ja
  | .andere => .offen

/-- § 31 Abs 4 und 5: Kann das Justizministerium Nachsicht von der diplomatischen Beglaubigung erteilen? Wenn es weder dort eine österreichische noch in Österreich eine Vertretung des Staates gibt, oder die Einholung unmöglich ist oder auf erhebliche Schwierigkeiten stößt (Wertung). Sonst sagen die Absätze nichts.
    @key 10001941/p31/abs4
    @key 10001941/p31/abs5 -/
def nachsichtMoeglich (keineVertretung : Bool) (unmoeglichOderErschwert : Wertung) : Wertung :=
  if Wertung.oder (Wertung.ofBool keineVertretung) unmoeglichOderErschwert = .ja then .ja else .offen

/-- Art der Vollmacht (§ 31 Abs 6). -/
inductive Vollmachtsart where
  /-- Allgemeine Vollmacht. -/
  | allgemein
  /-- Vollmacht auf das bestimmte Geschäft. -/
  | bestimmtesGeschaeft
  | vorsorgevollmacht
  | gewaehlteErwachsenenvertretung
  deriving DecidableEq, Repr

/-- § 31 Abs 6 in der heutigen und den früheren Fassungen: Genügt die Vollmacht für die Einverleibung gegen den Machtgeber (Datum der Vollmacht und des Ansuchens)? Auf das bestimmte Geschäft ja; sonst, wenn sie nicht früher als drei Jahre vor dem Ansuchen ausgestellt ist. Vorsorgevollmacht: ab Urkunden vom 1. 1. 2009 ja; vorher datierte nach dem Alter, ist sie älter, offen. Gewählte Erwachsenenvertretung: Ansuchen ab 1. 8. 2018 ja; vorher nach dem Alter. Ist die Eintragung nicht gegen den Machtgeber gerichtet, sagt Abs 6 nichts.
    @key 10001941/p31/abs6 -/
def vollmachtGenuegt (gegenMachtgeber : Bool) (art : Vollmachtsart) (ausgestellt ansuchen : Datum) : Wertung :=
  if !gegenMachtgeber then .offen
  else
    let grenze := monateZurueck ansuchen 36
    let nachAlter : Wertung :=
      if Datum.lt ansuchen ausgestellt then .offen
      else if Datum.lt ausgestellt grenze then .nein
      else if ausgestellt = grenze && ansuchen.monat = 2 && ansuchen.tag = 29 then .offen
      else .ja
    match art with
    | .bestimmtesGeschaeft => .ja
    | .allgemein => nachAlter
    | .vorsorgevollmacht =>
      if Datum.lt ansuchen ⟨2009, 1, 1⟩ then nachAlter
      else if Datum.lt ausgestellt ⟨2009, 1, 1⟩ then (if nachAlter = .ja then .ja else .offen)
      else .ja
    | .gewaehlteErwachsenenvertretung => if Datum.lt ansuchen ⟨2018, 8, 1⟩ then nachAlter else .ja

/-- Wo die Aufsandungserklärung steht (§ 32 Abs 2). -/
inductive Erklaerungsort where
  | inDerUrkunde
  | besondereUrkunde
  | grundbuchsgesuch
  deriving DecidableEq, Repr

/-- § 32 Abs 2: Zählt die Erklärung an diesem Ort? In der Urkunde selbst (Abs 1) ja; in einer besonderen Urkunde oder im Gesuch nur, wenn diese die Erfordernisse zur Einverleibung erfüllen.
    @key 10001941/p32/abs2 -/
def erklaerungZaehlt (ort : Erklaerungsort) (traegerErfuelltErfordernisse : Bool) : Bool :=
  ort = .inDerUrkunde || traegerErfuelltErfordernisse

/-- Die öffentlichen Urkunden des § 33 Abs 1. -/
inductive OeffentlicheUrkunde where
  /-- lit a: Rechtsgeschäft vor Behörde oder Notar. -/
  | rechtsgeschaeftsurkunde (mitErfordernissenDes32 : Bool)
  /-- lit b: exekutionsfähiger Vergleich. -/
  | vergleich
  /-- lit c: Zahlungsauftrag oder Rückstandsausweis, Angabe, ob vollziehbar. -/
  | zahlungsauftragOderRueckstandsausweis (vollziehbar : Wertung)
  /-- lit d: Europäisches Nachlasszeugnis oder Erbenbescheinigung; Tag des Todes. -/
  | europaeischesNachlasszeugnis (tod : Datum)
  /-- lit d: andere Urkunde; hat sie die Eigenschaft eines gerichtlich vollziehbaren Ausspruchs? -/
  | andere (gerichtlichVollziehbar : Wertung)
  deriving DecidableEq, Repr

/-- § 33 Abs 1: Kann auf Grund der öffentlichen Urkunde einverleibt werden? Nachlasszeugnisse erst bei Tod ab dem 17. 8. 2015 (§ 137 Abs 6 Z 1; vorher nannte lit d sie nicht, über die übrigen Urkunden nach lit d ist damit nichts gesagt: offen).
    @key 10001941/p33/abs1/lita
    @key 10001941/p33/abs1/litb
    @key 10001941/p33/abs1/litc
    @key 10001941/p33/abs1/litd -/
def oeffentlicheUrkundeGeeignet : OeffentlicheUrkunde → Wertung
  | .rechtsgeschaeftsurkunde e => Wertung.ofBool e
  | .vergleich => .ja
  | .zahlungsauftragOderRueckstandsausweis v => v
  | .europaeischesNachlasszeugnis tod => if Datum.lt tod ⟨2015, 8, 17⟩ then .offen else .ja
  | .andere v => v

/-- Was für die Zeugenregel des § 34 bekannt ist. -/
structure Zeugenfall where
  /-- Zwei glaubwürdige Zeugen haben mit den Angaben des Abs 1 Satz 2 mitgefertigt. -/
  zweiZeugenMitAngaben : Bool
  /-- Einverleibung im Sprengel des Gerichtshofs, in dem die Urkunde errichtet ist. -/
  imSprengel : Bool
  /-- Landtäfliche Urkunde (Abs 2 Z 1). -/
  landtaeflich : Bool
  /-- Vollmacht (Abs 2 Z 2). -/
  vollmacht : Bool
  /-- In der Urkunde angegebene Summe ohne Zinsen und Nebengebühren (Cent); `none`: nicht bestimmt. -/
  betragCent : Option Nat
  deriving DecidableEq, Repr

/-- § 34: Ersetzen die zwei Zeugen die gerichtliche oder notarielle Beglaubigung? Nur bei zwei Zeugen, Einverleibung im Sprengel, keiner landtäflichen Urkunde, keiner Vollmacht und bestimmter Summe bis 600 Euro (OGH RS0060687: der Wert muss aus der Urkunde hervorgehen). Für Urkunden vor 2002 (anderer Betrag in Schilling) offen.
    @key 10001941/p34/abs1/satz1
    @key 10001941/p34/abs1/satz2
    @key 10001941/p34/abs2 -/
def zeugenErsetzenBeglaubigung (f : Zeugenfall) (urkundenDatum : Datum) : Wertung :=
  if Datum.lt urkundenDatum ⟨2002, 1, 1⟩ then .offen
  else Wertung.ofBool (f.zweiZeugenMitAngaben && f.imSprengel && !f.landtaeflich && !f.vollmacht &&
    (match f.betragCent with | some b => decide (b ≤ 60000) | none => false))

private def musterZeugen : Zeugenfall := ⟨true, true, false, false, some 60000⟩

/-- § 34: An der Betragsgrenze, ohne Summe, bei Vollmacht, außerhalb des Sprengels. -/
theorem zeugen_nur_geringfuegig :
    zeugenErsetzenBeglaubigung musterZeugen ⟨2026, 1, 1⟩ = .ja ∧
      zeugenErsetzenBeglaubigung { musterZeugen with betragCent := some 60001 } ⟨2026, 1, 1⟩ = .nein ∧
      zeugenErsetzenBeglaubigung { musterZeugen with betragCent := none } ⟨2026, 1, 1⟩ = .nein ∧
      zeugenErsetzenBeglaubigung { musterZeugen with vollmacht := true } ⟨2026, 1, 1⟩ = .nein ∧
      zeugenErsetzenBeglaubigung { musterZeugen with landtaeflich := true } ⟨2026, 1, 1⟩ = .nein ∧
      zeugenErsetzenBeglaubigung { musterZeugen with imSprengel := false } ⟨2026, 1, 1⟩ = .nein ∧
      zeugenErsetzenBeglaubigung { musterZeugen with zweiZeugenMitAngaben := false } ⟨2026, 1, 1⟩ = .nein ∧
      zeugenErsetzenBeglaubigung musterZeugen ⟨2002, 1, 1⟩ = .ja ∧ zeugenErsetzenBeglaubigung musterZeugen ⟨2001, 12, 31⟩ = .offen := by
  decide

/-- § 31 Abs 6 an den Jahresgrenzen (auch 29. Februar) und am Ansuchen vom 29. Februar. -/
theorem vollmacht_drei_jahre_grenze :
    vollmachtGenuegt true .allgemein ⟨2023, 12, 22⟩ ⟨2026, 12, 22⟩ = .ja ∧
      vollmachtGenuegt true .allgemein ⟨2023, 12, 21⟩ ⟨2026, 12, 22⟩ = .nein ∧
      vollmachtGenuegt true .allgemein ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = .ja ∧
      vollmachtGenuegt true .allgemein ⟨2025, 2, 28⟩ ⟨2028, 2, 29⟩ = .offen ∧
      vollmachtGenuegt true .allgemein ⟨2025, 2, 27⟩ ⟨2028, 2, 29⟩ = .nein ∧
      vollmachtGenuegt true .allgemein ⟨2027, 1, 1⟩ ⟨2026, 12, 22⟩ = .offen ∧
      vollmachtGenuegt true .bestimmtesGeschaeft ⟨2000, 1, 1⟩ ⟨2026, 12, 22⟩ = .ja ∧
      vollmachtGenuegt false .allgemein ⟨2000, 1, 1⟩ ⟨2026, 12, 22⟩ = .offen := by
  decide

/-- § 31 Abs 6 an den Übergängen 2009 und 2018. -/
theorem vollmacht_uebergang :
    vollmachtGenuegt true .vorsorgevollmacht ⟨2009, 1, 1⟩ ⟨2026, 12, 22⟩ = .ja ∧
      vollmachtGenuegt true .vorsorgevollmacht ⟨2008, 12, 31⟩ ⟨2026, 12, 22⟩ = .offen ∧
      vollmachtGenuegt true .vorsorgevollmacht ⟨2008, 1, 1⟩ ⟨2008, 12, 31⟩ = .ja ∧
      vollmachtGenuegt true .vorsorgevollmacht ⟨2000, 1, 1⟩ ⟨2008, 12, 31⟩ = .nein ∧
      vollmachtGenuegt true .gewaehlteErwachsenenvertretung ⟨2010, 1, 1⟩ ⟨2018, 8, 1⟩ = .ja ∧
      vollmachtGenuegt true .gewaehlteErwachsenenvertretung ⟨2010, 1, 1⟩ ⟨2018, 7, 31⟩ = .nein := by
  decide

/-- § 31 Abs 6, Ränder: am Tag des Ansuchens ausgestellt; Ansuchen am 29. eines anderen Monats; Ansuchen am 1. 1. 2009 mit
    alter Vorsorgevollmacht; ältere Vorsorgevollmacht, die noch keine drei Jahre alt ist. -/
theorem vollmacht_raender :
    vollmachtGenuegt true .allgemein ⟨2026, 12, 22⟩ ⟨2026, 12, 22⟩ = .ja ∧
      vollmachtGenuegt true .allgemein ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = .ja ∧
      vollmachtGenuegt true .vorsorgevollmacht ⟨2000, 1, 1⟩ ⟨2009, 1, 1⟩ = .offen ∧
      vollmachtGenuegt true .vorsorgevollmacht ⟨2008, 1, 1⟩ ⟨2009, 6, 1⟩ = .ja := by
  decide

/-- § 27 Abs 1 Satz 2: Die Lesbarkeit zählt erst ab Urkunden vom 1. Mai 2012. -/
theorem lesbarkeit_erst_ab_2012 :
    maengelNachDatum { AustrianLawLean.GBG.Eintragung.musterUrkunde with lesbar := false } ⟨2012, 4, 30⟩ = [] ∧
      maengelNachDatum { AustrianLawLean.GBG.Eintragung.musterUrkunde with lesbar := false } ⟨2012, 5, 1⟩ = [.nichtLesbar] ∧
      maengelNachDatum { AustrianLawLean.GBG.Eintragung.musterUrkunde with formGueltig := false } ⟨2012, 4, 30⟩ = [.form] := by
  decide

/-- § 31 Abs 3 bis 5. -/
theorem auslandsurkunden_beispiele :
    keineWeitereBeglaubigung .oesterreichischeVertretung = .ja ∧ keineWeitereBeglaubigung .vertretungDesAuslandsInOesterreich = .ja ∧
      keineWeitereBeglaubigung .andere = .offen ∧ nachsichtMoeglich true .nein = .ja ∧ nachsichtMoeglich false .ja = .ja ∧
      nachsichtMoeglich false .nein = .offen ∧ nachsichtMoeglich false .offen = .offen := by decide

/-- § 32 Abs 2: Eine besondere Urkunde oder das Gesuch zählt nur mit den Einverleibungserfordernissen. -/
theorem erklaerungsort_beispiele :
    erklaerungZaehlt .inDerUrkunde false = true ∧ erklaerungZaehlt .besondereUrkunde false = false ∧
      erklaerungZaehlt .grundbuchsgesuch false = false ∧ erklaerungZaehlt .grundbuchsgesuch true = true := by decide

/-- § 33 Abs 1: Die Arten, am Todestag 17. 8. 2015 gemessen. -/
theorem oeffentliche_urkunden_beispiele :
    oeffentlicheUrkundeGeeignet (.rechtsgeschaeftsurkunde true) = .ja ∧ oeffentlicheUrkundeGeeignet (.rechtsgeschaeftsurkunde false) = .nein ∧
      oeffentlicheUrkundeGeeignet .vergleich = .ja ∧ oeffentlicheUrkundeGeeignet (.zahlungsauftragOderRueckstandsausweis .offen) = .offen ∧
      oeffentlicheUrkundeGeeignet (.europaeischesNachlasszeugnis ⟨2015, 8, 17⟩) = .ja ∧
      oeffentlicheUrkundeGeeignet (.europaeischesNachlasszeugnis ⟨2015, 8, 16⟩) = .offen ∧
      oeffentlicheUrkundeGeeignet (.andere .nein) = .nein := by decide

end AustrianLawLean.GBG.Urkundennachweis

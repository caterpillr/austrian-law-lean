import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Bestandvertrag, Miete und Pacht (§§ 1090 bis 1095 ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`), im Fünf u. zwanzigsten Hauptstück „Von Bestand- Erbpacht- und Erbzins-Verträgen“: § 1090 (`NOR12018819`, Überschrift „Bestandvertrag.“), § 1091 (`NOR12018820`, „I) Mieth- und Pachtvertrag.“), § 1092 (`NOR12018821`, „Erfordernisse.“), § 1093 (`NOR12018822`), § 1094 (`NOR12018823`, „Wirkung.“), § 1095 (`NOR12018824`). § 1096 und § 1109 (Erhaltungspflicht, Rückstellung) gehören nicht zu diesem Modul; zu ihnen siehe `MRG.Mietvertrag`. Zum Mietrechtsgesetz siehe `MRG.Anwendungsbereich`.

Zitate:
* **§ 1090 ABGB:** „Der Vertrag, wodurch jemand den Gebrauch einer unverbrauchbaren Sache auf eine gewisse Zeit und gegen einen bestimmten Preis erhält, heißt überhaupt Bestandvertrag.“
* **§ 1091 ABGB:** „Der Bestandvertrag wird, wenn sich die in Bestand gegebene Sache ohne weitere Bearbeitung gebrauchen läßt, ein Miethvertrag; wenn sie aber nur durch Fleiß und Mühe benützt werden kann, ein Pachtvertrag genannt. Werden durch einen Vertrag Sachen von der ersten und zweyten Art zugleich in Bestand gegeben; so ist der Vertrag nach der Beschaffenheit der Hauptsache zu beurtheilen.“
* **§ 1092 ABGB:** „Mieth- und Pachtverträge können über die nähmlichen Gegenstände und auf die nähmliche Art, als der Kaufvertrag geschlossen werden. Der Mieth- und Pachtzins wird, wenn keine andere Uebereinkunft getroffen worden ist, wie das Kaufgeld entrichtet.“
* **§ 1093 ABGB:** „Der Eigenthümer kann sowohl seine beweglichen und unbeweglichen Sachen, als seine Rechte in Bestand geben; er kann aber auch in den Fall kommen, den Gebrauch seiner eigenen Sache, wenn er einem Dritten gebührt, in Bestand zu nehmen.“
* **§ 1094 ABGB:** „Sind die vertragschließenden Theile über das Wesentliche des Bestandes, nähmlich über die Sache und den Preis, übereingekommen; so ist der Vertrag vollkommen abgeschlossen, und der Gebrauch der Sache für gekauft anzusehen.“
* **§ 1095 ABGB:** „Wenn ein Bestandvertrag in die öffentlichen Bücher eingetragen ist; so ist das Recht des Bestandnehmers als ein dingliches Recht zu betrachten, welches sich auch der nachfolgende Besitzer auf die noch übrige Zeit gefallen lassen muß.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz und mit Text: `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`, je Norm die ersten zehn Treffer gelesen. Trefferzahlen: § 1090: 587, § 1091: 159, § 1092: 15, § 1093: 10, § 1094: 7, § 1095: 27. Nicht abgefragt: alle übrigen Treffer (bei § 1090 und § 1091 die große Mehrheit), VwGH und VfGH. Die ersten zehn Treffer zu § 1090 betreffen überwiegend das Leasing und die Miteigentümer; sie sind nicht modelliert.
* **§ 1090, OGH RS0020697** (`ECLI:AT:OGH0002:1957:RS0020697`, 13 Entscheidungen, zuletzt 2018, bei § 1100 gelesen): »Nach § 1090 ABGB ist es nicht erforderlich, daß das vom Bestandnehmer dem Bestandgeber zu leistende Entgelt schon im Vertrag ziffernmäßig festgelegt wird. Es genügt, daß der Vertrag alle jene Elemente enthält, die die Bestimmung des Zinses ermöglichen.« **RS0020664** (`ECLI:AT:OGH0002:1957:RS0020664`, 7 Entscheidungen, zuletzt 2016): ebenso, das Entgelt müsse nur bestimmbar sein. **RS0020682** (`ECLI:AT:OGH0002:1957:RS0020682`, 16 Entscheidungen, zuletzt 2025): Der »Preis« sei der Bestandzins; es sei nicht erforderlich, dass er in wiederkehrenden Leistungen bestehe, es könne auch eine einmalige Leistung bedungen werden. **RS0020589** (`ECLI:AT:OGH0002:1957:RS0020589`, 12 Entscheidungen, zuletzt 2016): Als Entgelt könne auch ein einmaliger Betrag in Frage kommen, »wenn nur feststeht, für welche Zeit dieser Betrag oder diese Leistung die Überlassung der Benützung der Wohnung abgelten soll«. **RS0020409** (`ECLI:AT:OGH0002:1958:RS0020409`, 8 Entscheidungen, zuletzt 2010, bei § 1092 gelesen): Der Bestandzins könne auch in anderen geldwerten Leistungen bestehen, die Vereinbarung müsse der Höhe nach zumindest bestimmbar sein.
* **§ 1091, OGH RS0020451** (`ECLI:AT:OGH0002:1959:RS0020451`, 83 Entscheidungen, zuletzt 2024): »Das wesentliche Unterscheidungsmerkmal zwischen Miete und Pacht ist die Betriebspflicht. Wurde eine solche vereinbart, dann liegt ein Pachtvertrag vor.« **RS0020361** (`ECLI:AT:OGH0002:1959:RS0020361`, 25 Entscheidungen, zuletzt 2024): Von einer Betriebspflicht könne nur die Rede sein, wenn tatsächlich ein wirtschaftliches Interesse an der Weiterführung des Unternehmens besteht, nicht schon, wenn sie als Leerformel vereinbart wird. **RS0020514** (`ECLI:AT:OGH0002:1959:RS0020514`, 36 Entscheidungen, zuletzt 2026): Für die Frage, ob Miete oder Pacht anzunehmen ist, sei es »belanglos, was für eine rechtliche Unterstellung die Parteien im Bestandvertrag in dieser Richtung vorgenommen haben«. **RS0020261** (`ECLI:AT:OGH0002:1959:RS0020261`, 17 Entscheidungen, zuletzt 2026): Bei der Abgrenzung komme es auf die Zweckbestimmung der Bestandsache bei Vertragsabschluss beziehungsweise auf die dem Bestandnehmer im Vertrag eingeräumten Befugnisse an. **RS0020398** (`ECLI:AT:OGH0002:1959:RS0020398`, 85 Entscheidungen, zuletzt 2023): Eine Unternehmenspacht liege im Allgemeinen vor, wenn ein lebendes Unternehmen Gegenstand des Bestandvertrages ist. **RS0020521** und **RS0031183**: Bei Fehlen einzelner Merkmale komme es auf die Gesamtheit der Umstände des Einzelfalles an. Die Abgrenzung im Einzelnen ist nicht modelliert.
* **§ 1092, OGH RS0020394** (`ECLI:AT:OGH0002:1957:RS0020394`, 16 Entscheidungen, zuletzt 2022, auch bei § 1100): »Der Bestandvertrag kommt als Konsensualvertrag durch die Willenseinigung über den Bestandgegenstand und den Bestandzins zustande.« **RS0031487** (`ECLI:AT:OGH0002:1990:RS0031487`, 10 Entscheidungen, zuletzt 2019): Bei einem Konsensualvertrag wie einem Mietvertrag sei im Zweifelsfall kein Vorvertrag anzunehmen. **RS0135359** (`ECLI:AT:OGH0002:2025:RS0135359`, 1 Entscheidung, 2025): Im Bereich freier Mietzinsbildung sei eine Einmalzahlung eine zulässige Form der Mietzinsleistung. **RS0102816**: Der Rechtssatz verweist auf § 1100. **RS0020405** (Einheit mehrerer Bestandsachen nach dem Parteiwillen), **RS0110552**, **RS0107267**, **RS0109749**, **RS0020411**: nicht modelliert.
* **§ 1093, OGH RS0020419** (`ECLI:AT:OGH0002:2010:RS0020419`, 2 Entscheidungen, zuletzt 2010): Mieter der eigenen Sache könne ein Alleineigentümer nur sein, wenn der Gebrauch der Sache einem Dritten etwa als Fruchtnießer gebührt. **RS0020417** (`ECLI:AT:OGH0002:1984:RS0020417`, 1 Entscheidung, 1984): Einen Mietvertrag könne auch der Nichteigentümer (hier: der Nutzungsberechtigte) schließen. **RS0024818** (`ECLI:AT:OGH0002:1961:RS0024818`, 1 Entscheidung, 1961): Es sei unmöglich, dem Bestandnehmer dessen eigenes Unternehmen zu verpachten. Die übrigen Treffer betreffen Sonderfälle und sind nicht modelliert.
* **§ 1094, OGH RS0020426** (`ECLI:AT:OGH0002:1957:RS0020426`, 7 Entscheidungen, zuletzt 2026): »Dem Bestimmtheitserfordernis entspricht eine Mietzinsvereinbarung jedenfalls dann, wenn der zukünftige Mietzins objektiv bestimmbar ist.« **RS0020422** (`ECLI:AT:OGH0002:1993:RS0020422`, 7 Entscheidungen, zuletzt 2023): Finanzierungsbeiträge des Mieters im Sinn des § 13 WGG seien Teil des Bestandzinses im Sinn des § 1094. **RS0103006**: Verweis auf § 1100.
* **§ 1095, OGH RS0020428** (`ECLI:AT:OGH0002:1957:RS0020428`, 20 Entscheidungen, zuletzt 2023): »Die Wirkungen der grundbücherlichen Einverleibung eines Bestandvertrages erschöpfen sich darin, dass nicht nur der derzeitige Eigentümer der Liegenschaft, sondern auch jeder spätere Erwerber entgegen der sonst geltenden Regel des § 1120 ABGB an den einverleibten Bestandvertrag gebunden bleibt. Eine allgemein dingliche Wirkung gegenüber anderen Personen kommt der Einverleibung des Bestandrechtes aber nicht zu.« **RS0122463** (`ECLI:AT:OGH0002:2007:RS0122463`, 7 Entscheidungen, zuletzt 2023): Die „Eintragung“ des Bestandrechts ähnle nach ihrer Rechtswirkung eher einer Anmerkung denn einer Einverleibung; eine allgemein dingliche Wirkung gegenüber dritten Personen komme ihr nicht zu. **RS0020445** (`ECLI:AT:OGH0002:1950:RS0020445`, 8 Entscheidungen, zuletzt 2022): »1) Ein Bestandvertrag auf unbestimmte Zeit kann nicht Gegenstand einer grundbücherlichen Eintragung sein. 2) Die Einverleibung eines Bestandrechtes auf einem ideellen Liegenschaftsanteil ist unzulässig.« **RS0108658** (`ECLI:AT:OGH0002:1997:RS0108658`, 8 Entscheidungen, zuletzt 2022): Die Judikatur akzeptiere die Vertragsklausel, innerhalb einer bestimmten Frist nicht zu kündigen, als ausreichende zeitliche Bindung für die Verbücherungsfähigkeit. **RS0124631** (`ECLI:AT:OGH0002:2009:RS0124631`, 3 Entscheidungen, zuletzt 2026): Löschung vor Ablauf der Bestandzeit nur bei Nachweis der Auflösung durch ein Räumungsurteil; der Tod des Bestandnehmers genüge nicht. Das Grundbuchsverfahren ist nicht modelliert.

## Spannungen

### § 1090: „bestimmten Preis“ und Bestimmbarkeit
**Art:** Ergänzung

**Wortlaut:** § 1090 „Der Vertrag, wodurch jemand den Gebrauch einer unverbrauchbaren Sache auf eine gewisse Zeit und gegen einen bestimmten Preis erhält, heißt überhaupt Bestandvertrag.“ (`NOR12018819`)

**Rechtsprechung:** OGH RS0020697: Es sei nicht erforderlich, dass das Entgelt im Vertrag ziffernmäßig festgelegt wird; es genüge, dass der Vertrag alle Elemente enthält, die die Bestimmung des Zinses ermöglichen. OGH RS0020664: Das Entgelt müsse nicht unmittelbar festgesetzt sein, nur bestimmbar. OGH RS0020589: Auch ein einmaliger Betrag genüge, wenn feststeht, für welche Zeit er die Überlassung abgelten soll.

**Modell:** Zwei Lesarten (`LesartPreis`): „bestimmt“ als ziffernmäßig festgelegt oder auch bestimmbar genügt. Der Begriff des Bestandvertrags (`bestandvertrag1090`) weicht nur ab, wenn der Preis bestimmbar, aber nicht ziffernmäßig festgelegt ist (`lesarten_preis_weichen_nur_ab`).

### § 1091: Miete und Pacht nach „Bearbeitung“ oder nach Betriebspflicht
**Art:** Ergänzung

**Wortlaut:** § 1091 „… wenn sich die in Bestand gegebene Sache ohne weitere Bearbeitung gebrauchen läßt, ein Miethvertrag; wenn sie aber nur durch Fleiß und Mühe benützt werden kann, ein Pachtvertrag …“ (`NOR12018820`)

**Rechtsprechung:** OGH RS0020451: »Das wesentliche Unterscheidungsmerkmal zwischen Miete und Pacht ist die Betriebspflicht. Wurde eine solche vereinbart, dann liegt ein Pachtvertrag vor.« OGH RS0020361: Eine Betriebspflicht liege nur bei tatsächlichem wirtschaftlichem Interesse an der Weiterführung des Unternehmens vor. OGH RS0020514: Die rechtliche Bezeichnung durch die Parteien sei belanglos.

**Modell:** Zwei Lesarten (`LesartAbgrenzung`): Nach dem Wortlaut entscheidet, ob die Sache ohne weitere Bearbeitung zu gebrauchen ist; nach der Rechtsprechung ist bei vereinbarter, tatsächlich gewollter Betriebspflicht Pacht anzunehmen (`art1091`). Sie weichen nur ab, wenn der Wortlaut Miete oder offen ergibt und die Betriebspflicht feststeht oder offen ist (`lesarten_abgrenzung_weichen_nur_ab`). Die Gesamtschau der Umstände (RS0020521, RS0031183) ist nicht modelliert.

### § 1095: „dingliches Recht“ und seine Reichweite
**Art:** Einschränkung

**Wortlaut:** § 1095 „… so ist das Recht des Bestandnehmers als ein dingliches Recht zu betrachten, welches sich auch der nachfolgende Besitzer auf die noch übrige Zeit gefallen lassen muß.“ (`NOR12018824`)

**Rechtsprechung:** OGH RS0020428: Die Wirkungen der Einverleibung erschöpften sich darin, dass jeder spätere Erwerber an den einverleibten Bestandvertrag gebunden bleibt; »eine allgemein dingliche Wirkung gegenüber anderen Personen kommt der Einverleibung des Bestandrechtes aber nicht zu«. OGH RS0122463: Die Eintragung ähnle eher einer Anmerkung als einer Einverleibung.

**Modell:** Das Modell bildet nur ab, was beide Quellen übereinstimmend nennen: die Bindung des späteren Erwerbers für die übrige Bestandzeit (`bindet1095`). Eine darüber hinausgehende dingliche Wirkung gegenüber anderen Personen modelliert es nicht; deshalb gibt es keinen Lean-Satz, der den Unterschied an einem Beispiel zeigt.

**Wortlautfragen** (nicht als Spannung geführt, weil Wortlaut und Rechtsprechung nicht belegt auseinandergehen):
* § 1090 verlangt den Gebrauch „auf eine gewisse Zeit“. Ob eine unbestimmte Dauer genügt, sagt der Wortlaut nicht; der Zeitpunkt wird im Modell als Wertung geführt (Eingabe zeitGewiss). Für die Eintragung im Grundbuch verlangt RS0020445 eine bestimmte Dauer (`eintragbar1095`).
* § 1091 Satz 2 knüpft den gemischten Vertrag an die „Hauptsache“. Was die Hauptsache ist, sagt der Wortlaut nicht; das Modell nimmt die Art der Hauptsache als Eingabe (`artGemischt1091`).
* § 1092 Satz 2 lässt den Zins „wie das Kaufgeld“ entrichten, wenn keine andere Übereinkunft getroffen wurde; § 1100 trifft eine eigene Regel über die Zahlung des Zinses (siehe `ABGB.BestandZins`). Wie sich beide verhalten, sagt der Wortlaut nicht, und der gelesene Rechtssatz RS0102816 verweist nur auf § 1100. § 1092 Satz 2 ist daher nicht modelliert.
* § 1094 sagt, „der Gebrauch der Sache für gekauft anzusehen“. Was das bedeuten soll, sagt der Wortlaut nicht, und keiner der gelesenen Rechtssätze erklärt es. Nicht modelliert.
* § 1095 spricht vom „nachfolgenden Besitzer“; das Modell nimmt den Erwerb des Nachfolgers (Tag) als Eingabe.

## Befunde

* **§ 1090: Ein Bestandvertrag setzt Gebrauchsüberlassung einer unverbrauchbaren Sache, eine gewisse Zeit und einen bestimmten Preis voraus; fehlt eines feststehend, liegt keiner vor (`bestandvertrag_alle_merkmale`, `bestandvertrag_ein_merkmal_fehlt`, `bestandvertrag_offen`).**
* **§ 1091: Ohne weitere Bearbeitung gebrauchbar ist Miete, nur durch Fleiß und Mühe benützbar Pacht; bei gemischten Verträgen entscheidet die Hauptsache (`miete_nach_wortlaut`, `pacht_nach_wortlaut`, `gemischt_nach_hauptsache`, `betriebspflicht_pacht`).**
* **§ 1094: Der Bestandvertrag ist abgeschlossen, wenn Einigung über Sache und Preis besteht (`abgeschlossen_gdw`, `abgeschlossen_ohne_einigung`).**
* **§ 1095: Ein eingetragener Bestandvertrag bindet den späteren Erwerber für die übrige Zeit, am letzten Tag der Bestandzeit noch, danach nicht mehr (`bindet_am_letzten_tag`, `bindet_nach_ende_nicht`, `bindet_ohne_eintragung_nicht`, `eintragbar_beispiele`).**
* **Spannungen:** `lesarten_preis_weichen_nur_ab`, `lesarten_abgrenzung_weichen_nur_ab`.

**Annahmen:** (1) Ob die Sache unverbrauchbar ist, ob der Gebrauch überlassen wird, ob die Zeit gewiss ist und ob sich die Sache ohne Bearbeitung gebrauchen lässt oder eine Betriebspflicht mit wirtschaftlichem Interesse besteht, sind Wertungen (`ja`, `nein`, `offen`) und Eingaben. (2) Ob der Preis ziffernmäßig festgelegt oder bestimmbar ist und ob eine Einigung über Sache und Preis besteht, sind Eingaben. (3) Der Bestandvertrag ist im Grundbuch eingetragen oder nicht (Tatsache); die Bestandzeit hat ein bestimmtes Ende (Eingabe), der Tag des Erwerbs und das Ende sind gültige Kalendertage; der letzte Tag der Bestandzeit gehört noch zur Bestandzeit. (4) `nein` bei `bindet1095` heißt nur, dass § 1095 den Erwerber nicht bindet; die allgemeine Regel für Erwerber (§ 1120) ist nicht modelliert. (5) Die Verbücherungsfähigkeit folgt RS0020445 und RS0108658.

## Nicht modelliert

* § 1090: Leasing, der Bestandvertrag über Miteigentum (RS0016625, RS0020007, RS0013418, RS0013785), Erbpacht und Erbzins.
* § 1091: Die Abgrenzung von Miete und Pacht im Einzelnen, die Unternehmenspacht (RS0020398, RS0020521, RS0031183, RS0029483).
* § 1092: Die Zahlung des Zinses wie das Kaufgeld, die Einheit der Bestandsache (RS0020405), Vorvertrag (RS0031487), Zinsformen (RS0020409, RS0135359, RS0109749).
* § 1093: Der Eigentümer als Bestandnehmer der eigenen Sache (RS0020419), Bestandgeber ohne Eigentum (RS0020417), die Verpachtung des eigenen Unternehmens (RS0024818).
* § 1094: Die Bedeutung von „für gekauft anzusehen“, die Bestimmbarkeit des Mietzinses im Einzelnen (RS0020426, RS0020424), Finanzierungsbeiträge nach dem WGG (RS0020422).
* § 1095: Das Grundbuchsverfahren (Eintragung, Löschung: RS0124631, RS0020435, RS0024825), die Bestandrechte bei Fruchtgenuss (RS0131737).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1090 bis 1095 ABGB, OGH RS0020445, RS0108658, RS0020361 | `bestandvertrag_alle_merkmale`, `bestandvertrag_ein_merkmal_fehlt`, `bestandvertrag_offen`, `lesarten_preis_weichen_nur_ab`, `miete_nach_wortlaut`

namespace AustrianLawLean.ABGB.Bestandvertrag

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-! ## Begriff (§ 1090) -/

/-- Lesart zu „bestimmten Preis“ (§ 1090): ziffernmäßig festgelegt (Wortlaut) oder bestimmbar (RS0020697, RS0020664). -/
inductive LesartPreis where
  /-- Der Preis ist im Vertrag ziffernmäßig festgelegt. -/
  | festgelegt
  /-- Der Preis ist bestimmbar, der Vertrag enthält alle Elemente zu seiner Bestimmung. -/
  | bestimmbar
  deriving DecidableEq, Repr

/-- Ist der Preis im Sinn des § 1090 „bestimmt“? Eingaben: ziffernmäßig festgelegt, bestimmbar. -/
def preisBestimmt1090 (l : LesartPreis) (festgelegt bestimmbar : Bool) : Bool :=
  match l with
  | .festgelegt => festgelegt
  | .bestimmbar => festgelegt || bestimmbar

/-- § 1090: Bestandvertrag ist der Vertrag, wodurch jemand den Gebrauch einer unverbrauchbaren Sache auf eine gewisse Zeit und gegen einen bestimmten Preis erhält. Alle vier Merkmale müssen vorliegen; `ja` heißt, alle liegen feststehend vor, `nein`, mindestens eines fehlt feststehend, `offen`, sonst. -/
def bestandvertrag1090 (l : LesartPreis) (unverbrauchbar gebrauchUeberlassen zeitGewiss : Wertung)
    (festgelegt bestimmbar : Bool) : Wertung :=
  ((unverbrauchbar.und gebrauchUeberlassen).und zeitGewiss).und (Wertung.ofBool (preisBestimmt1090 l festgelegt bestimmbar))

/-- **Befund (§ 1090):** Liegen alle vier Merkmale feststehend vor, ist es ein Bestandvertrag. -/
theorem bestandvertrag_alle_merkmale (l : LesartPreis) :
    bestandvertrag1090 l .ja .ja .ja true false = .ja := by
  cases l <;> decide

/-- **Befund (§ 1090):** Fehlt eines der Merkmale feststehend, liegt kein Bestandvertrag vor: unverbrauchbar, Gebrauch, Zeit oder (bei festgelegtem Preis nach Lesart) Preis. -/
theorem bestandvertrag_ein_merkmal_fehlt (l : LesartPreis) :
    bestandvertrag1090 l .nein .ja .ja true true = .nein ∧ bestandvertrag1090 l .ja .nein .ja true true = .nein ∧
    bestandvertrag1090 l .ja .ja .nein true true = .nein ∧ bestandvertrag1090 l .ja .ja .ja false false = .nein := by
  cases l <;> decide

/-- **Befund (§ 1090):** Ist ein Merkmal offen und keines feststehend verneint, bleibt es offen. -/
theorem bestandvertrag_offen (l : LesartPreis) :
    bestandvertrag1090 l .offen .ja .ja true false = .offen ∧ bestandvertrag1090 l .ja .ja .offen true false = .offen := by
  cases l <;> decide

/-- **Befund (Spannung zu § 1090):** Die Lesarten weichen nur ab, wenn der Preis bestimmbar, aber nicht ziffernmäßig festgelegt ist; nur die Lesart „bestimmbar“ sieht den Preis dann als bestimmt an. -/
theorem lesarten_preis_weichen_nur_ab (u g z : Wertung) (f b : Bool)
    (h : bestandvertrag1090 .festgelegt u g z f b ≠ bestandvertrag1090 .bestimmbar u g z f b) :
    f = false ∧ b = true := by
  cases u <;> cases g <;> cases z <;> cases f <;> cases b <;> simp_all [bestandvertrag1090, preisBestimmt1090, Wertung.und, Wertung.ofBool]

/-- Beispiel (Nicht-Leerheit): Bestimmbarer, aber nicht festgelegter Preis (etwa ortsüblicher Zins): ein Bestandvertrag nur in der Lesart „bestimmbar“. -/
theorem bestimmbarer_preis_beispiel :
    bestandvertrag1090 .festgelegt .ja .ja .ja false true = .nein ∧ bestandvertrag1090 .bestimmbar .ja .ja .ja false true = .ja := by
  decide

/-! ## Miete und Pacht (§ 1091) -/

/-- Art des Bestandvertrags. -/
inductive Bestandart where
  /-- Mietvertrag: Die Sache lässt sich ohne weitere Bearbeitung gebrauchen. -/
  | miete
  /-- Pachtvertrag: Die Sache kann nur durch Fleiß und Mühe benützt werden. -/
  | pacht
  deriving DecidableEq, Repr

/-- Lesart zu § 1091: nach dem Wortlaut (Bearbeitung) oder mit der Betriebspflicht (RS0020451, RS0020361). -/
inductive LesartAbgrenzung where
  /-- Entscheidend ist, ob die Sache ohne weitere Bearbeitung gebrauchbar ist. -/
  | wortlaut
  /-- Bei Betriebspflicht (mit wirtschaftlichem Interesse) ist es Pacht. -/
  | betriebspflicht
  deriving DecidableEq, Repr

/-- § 1091 Satz 1 nach dem Wortlaut: ohne weitere Bearbeitung gebrauchbar: Miete; nur durch Fleiß und Mühe: Pacht; offen: keine Aussage. -/
def artWortlaut (ohneBearbeitung : Wertung) : Option Bestandart :=
  match ohneBearbeitung with
  | .ja => some .miete
  | .nein => some .pacht
  | .offen => none

/-- § 1091: Art des Bestandvertrags. Eingaben: ohne weitere Bearbeitung gebrauchbar; vereinbarte Betriebspflicht mit wirtschaftlichem Interesse (RS0020361). `none`: offen. -/
def art1091 (l : LesartAbgrenzung) (ohneBearbeitung betriebspflicht : Wertung) : Option Bestandart :=
  match l with
  | .wortlaut => artWortlaut ohneBearbeitung
  | .betriebspflicht =>
    match betriebspflicht with
    | .ja => some .pacht
    | .nein => artWortlaut ohneBearbeitung
    | .offen => if artWortlaut ohneBearbeitung = some .pacht then some .pacht else none

/-- § 1091 Satz 2: Werden Sachen beider Arten zugleich in Bestand gegeben, ist der Vertrag nach der Beschaffenheit der Hauptsache zu beurteilen; die Nebensache (zweites Argument) bleibt außer Betracht. -/
def artGemischt1091 (hauptsacheOhneBearbeitung : Wertung) (_nebensacheOhneBearbeitung : Wertung) : Option Bestandart :=
  artWortlaut hauptsacheOhneBearbeitung

/-- **Befund (§ 1091 Satz 1):** Lässt sich die Sache ohne weitere Bearbeitung gebrauchen, ist es Miete. -/
theorem miete_nach_wortlaut : art1091 .wortlaut .ja .nein = some .miete := by decide

/-- **Befund (§ 1091 Satz 1):** Lässt sie sich nur durch Fleiß und Mühe benützen, ist es Pacht. -/
theorem pacht_nach_wortlaut (b : Wertung) : art1091 .wortlaut .nein b = some .pacht := by
  cases b <;> decide

/-- **Befund (§ 1091 Satz 2):** Bei gemischten Verträgen entscheidet allein die Hauptsache, gleich wie die Nebensache beschaffen ist. -/
theorem gemischt_nach_hauptsache (h n n' : Wertung) : artGemischt1091 h n = artGemischt1091 h n' := rfl

/-- **Befund (Spannung zu § 1091):** Bei feststehender Betriebspflicht ist es Pacht, auch wenn sich die Sache ohne Bearbeitung gebrauchen lässt. -/
theorem betriebspflicht_pacht (o : Wertung) : art1091 .betriebspflicht o .ja = some .pacht := by
  cases o <;> decide

/-- **Befund (Spannung zu § 1091):** Die Lesarten weichen nur ab, wenn der Wortlaut nicht Pacht ergibt und die Betriebspflicht nicht feststehend verneint ist. -/
theorem lesarten_abgrenzung_weichen_nur_ab (o b : Wertung) (h : art1091 .wortlaut o b ≠ art1091 .betriebspflicht o b) :
    o ≠ .nein ∧ b ≠ .nein := by
  cases o <;> cases b <;> simp_all [art1091, artWortlaut]

/-- Beispiel (Nicht-Leerheit): Ein Lokal ist ohne Bearbeitung gebrauchbar: Miete nach dem Wortlaut; mit vereinbarter Betriebspflicht Pacht nach der Rechtsprechung; ohne Betriebspflicht wieder Miete. -/
theorem abgrenzung_beispiel :
    art1091 .wortlaut .ja .ja = some .miete ∧ art1091 .betriebspflicht .ja .ja = some .pacht ∧
    art1091 .betriebspflicht .ja .nein = some .miete ∧ art1091 .betriebspflicht .ja .offen = none := by
  decide

/-! ## Abschluss (§ 1094) -/

/-- § 1094: Haben sich die Vertragsteile über das Wesentliche des Bestandes, nämlich über die Sache und den Preis, geeinigt, ist der Vertrag vollkommen abgeschlossen. -/
def abgeschlossen1094 (einigSache einigPreis : Wertung) : Wertung := einigSache.und einigPreis

/-- **Befund (§ 1094):** Der Vertrag ist genau dann feststehend abgeschlossen, wenn Einigung über die Sache und über den Preis feststeht. -/
theorem abgeschlossen_gdw (a b : Wertung) : abgeschlossen1094 a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

/-- **Befund (§ 1094):** Fehlt die Einigung über die Sache oder über den Preis feststehend, ist der Vertrag nicht abgeschlossen. -/
theorem abgeschlossen_ohne_einigung (a : Wertung) : abgeschlossen1094 .nein a = .nein ∧ abgeschlossen1094 a .nein = .nein := by
  cases a <;> decide

/-! ## Eintragung im Grundbuch und Bindung des Erwerbers (§ 1095) -/

/-- § 1095: Ist der Bestandvertrag in die öffentlichen Bücher eingetragen, muss sich der nachfolgende Besitzer (Erwerber am Tag `erwerbAm`) den Bestand auf die noch übrige Zeit (bis zum letzten Tag `bestandEnde`) gefallen lassen. `false` heißt nur: § 1095 bindet ihn nicht. -/
def bindet1095 (eingetragen : Bool) (erwerbAm bestandEnde : Datum) : Bool :=
  eingetragen && Datum.le erwerbAm bestandEnde

/-- **Befund (§ 1095):** Erwirbt der Nachfolger am letzten Tag der Bestandzeit, ist er noch gebunden. -/
theorem bindet_am_letzten_tag (e : Datum) : bindet1095 true e e = true := by
  simp [bindet1095, Datum.le]

/-- **Befund (§ 1095):** Erwirbt der Nachfolger nach dem Ende der Bestandzeit, bindet ihn § 1095 nicht. -/
theorem bindet_nach_ende_nicht (a e : Datum) (h : Datum.lt e a = true) : bindet1095 true a e = false := by
  have h' : Datum.le a e = false := Datum.le_eq_false_of_lt a _ h
  simp [bindet1095, h']

/-- **Befund (§ 1095):** Ist der Bestandvertrag nicht eingetragen, bindet § 1095 den Nachfolger nicht. -/
theorem bindet_ohne_eintragung_nicht (a e : Datum) : bindet1095 false a e = false := by
  simp [bindet1095]

/-- RS0020445 und RS0108658 zur Eintragung: Ein Bestandvertrag ist nur eintragbar, wenn seine Dauer bestimmt ist oder ein Kündigungsverzicht für eine bestimmte Zeit besteht, und nicht, wenn der Bestand an einem ideellen Liegenschaftsanteil eingetragen werden soll. -/
def eintragbar1095 (bestimmteDauer kuendigungsverzichtBestimmteZeit ideellerAnteil : Bool) : Bool :=
  (bestimmteDauer || kuendigungsverzichtBestimmteZeit) && !ideellerAnteil

/-- **Befund (RS0020445, RS0108658, Rechtsprechungssatz):** Unbestimmte Dauer ohne Kündigungsverzicht ist nicht eintragbar; ein Kündigungsverzicht für bestimmte Zeit genügt; ein ideeller Anteil ist nie eintragbar. -/
theorem eintragbar_beispiele :
    eintragbar1095 false false false = false ∧ eintragbar1095 true false false = true ∧
    eintragbar1095 false true false = true ∧ eintragbar1095 true true true = false := by
  decide

/-- Beispiel (Nicht-Leerheit, Grenzen): Ein eingetragener Mietvertrag läuft bis 31. 12. 2030; wer die Liegenschaft am 31. 12. 2030 erwirbt, ist noch gebunden, wer am 1. 1. 2031 erwirbt, nicht mehr. -/
theorem erwerb_grenzen :
    bindet1095 true ⟨2030, 12, 31⟩ ⟨2030, 12, 31⟩ = true ∧ bindet1095 true ⟨2031, 1, 1⟩ ⟨2030, 12, 31⟩ = false := by
  decide +kernel

end AustrianLawLean.ABGB.Bestandvertrag

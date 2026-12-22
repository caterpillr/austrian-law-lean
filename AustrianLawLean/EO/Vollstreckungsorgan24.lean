import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.ZPO.Fristberechnung125
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.EO.Bewilligung7
import AustrianLawLean.EO.Vollzug16
import AustrianLawLean.ABGB.ZahlungPerson
import AustrianLawLean.ABGB.HinterlegungQuittung

/-!
# Vollstreckungsorgane, ihre Tätigkeit und die Aufforderung zur Leistung (§§ 24, 25, 25a EO)

Das Modul erfasst, wer als Vollstreckungsorgan einschreitet, die Gerichtsvollzieher und in besonderen Fällen andere geeignete Gerichtsbedienstete, und die Aufteilung der Geschäfte nach Gebieten bei mindestens zwei Gerichtsvollziehern (§ 24); die Bindung an Wirkungskreis und Aufträge, die Reihenfolge der Aufträge, die Fortsetzung bis zur Erfüllung oder bis feststeht, dass der Auftrag nicht erfüllt werden kann, den Vollzugsauftrag erst nach Erlag einer Sicherheit oder sofort, die Frist von vier oder sechs Wochen für die erste Vollzugshandlung und das Verbot, den Verpflichteten vorher zu benachrichtigen (§ 25); die Aufforderung zur Leistung, den Empfang und die Quittung durch das Vollstreckungsorgan, die Übergabe der Schuldurkunden, die Gegenleistung des Gläubigers, die bargeldlose Zahlung und die Kosten der Geräte (§ 25a). Den Vollstrecker im Auftrag des Gerichts rechnet `Vollzug16.imAuftragDesGerichts16`, die Wochenfrist `ZPO.Fristberechnung125.wochenfristEnde`, die offene Verschiebung des Endes `Bewilligung7.rahmen7`, die befreiende Zahlung `ABGB.ZahlungPerson.Empfang.befreiend`, die Rückgabe des Schuldscheins `ABGB.HinterlegungQuittung.pflicht1428`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 24 (`NOR12038076`), § 25 (`NOR40234028`), § 25a (`NOR40256418`).

Zitate:
* **§ 24 EO:**
  * § 24 Abs 1 Satz 1: „Als Vollstreckungsorgane schreiten die Gerichtsvollzieher ein.“
  * § 24 Abs 1 Satz 2: „In besonderen Fällen können auch andere dafür geeignete Gerichtsbedienstete herangezogen werden.“
  * § 24 Abs 2: „Sind bei einem Gericht zumindest zwei Gerichtsvollzieher tätig, so sind die Geschäfte nach Gebieten aufzuteilen.“
* **§ 25 EO:**
  * § 25 Abs 1 Satz 1: „Die Vollstreckungsorgane haben sich bei Ausübung ihrer Tätigkeit innerhalb des ihnen durch das Gesetz zugewiesenen Wirkungskreises und der erteilten Aufträge zu halten.“
  * § 25 Abs 1 Satz 2: „Die Vollstreckungsorgane haben die ihnen zugeteilten Aufträge ohne Verzug und unter Bedachtnahme auf eine Minimierung der Wegstrecken möglichst nach der Reihenfolge ihrer Zuteilung zu vollziehen.“
  * § 25 Abs 2 Satz 1: „Die Übergabe des Exekutionsakts an das Vollstreckungsorgan enthält den Auftrag, Exekutionshandlungen so lange vorzunehmen, bis der Auftrag erfüllt ist oder feststeht, dass er nicht erfüllt werden kann.“
  * § 25 Abs 2 Satz 2: „Hat das Vollstreckungsorgan Vollzugshandlungen erst nach Erlag einer Sicherheit zu setzen, so ist der Vollzugsauftrag erst nach Erlag der Sicherheit zu erteilen.“
  * § 25 Abs 2 Satz 3: „Sonst ist der Vollzugsauftrag sofort zu erteilen, auch bei Bewilligung im vereinfachten Bewilligungsverfahren.“
  * § 25 Abs 3 Satz 1: „Das Vollstreckungsorgan hat die erste Vollzugshandlung innerhalb von vier Wochen ab Erhalt des Vollzugsauftrags durchzuführen.“
  * § 25 Abs 3 Satz 2: „Die Frist beträgt sechs Wochen, wenn das Vollzugsgebiet zum überwiegenden Teil in einem dünn und verstreut besiedelten ländlichen Gebiet liegt.“
  * § 25 Abs 3 Satz 3: „Das Vollstreckungsorgan darf, soweit nichts anderes im Gesetz vorgesehen ist, den Verpflichteten von einer bevorstehenden Vollzugshandlung nicht benachrichtigen.“
* **§ 25a EO:**
  * § 25a Abs 1: „Das Vollstreckungsorgan hat am Vollzugsort unmittelbar vor dem Vollzug den Verpflichteten zur Leistung der hereinzubringenden Forderung aufzufordern.“
  * § 25a Abs 2 Satz 1: „Die Vollstreckungsorgane sind berechtigt, die durch die Exekution zu erzwingenden Zahlungen oder sonstigen Leistungen in Empfang zu nehmen, diese wirksam zu quittieren und dem Verpflichteten, wenn er durch die Leistung seine Verbindlichkeit erfüllt hat, auf Verlangen die ihnen zu diesem Zweck vom Gericht oder vom betreibenden Gläubiger ausgehändigten Schuldurkunden zu übergeben.“
  * § 25a Abs 2 Satz 2: „Das Recht des Verpflichteten, nachträglich noch eine Quittung des Gläubigers zu fordern, wird hiedurch nicht berührt.“
  * § 25a Abs 2 Satz 3: „Der Gläubiger kann während des Exekutionsverfahrens die ihm als Gegenleistung obliegende Übergabe einer Urkunde, einer Geldsumme oder sonstiger Sachen an den Verpflichteten rechtswirksam durch die Vollstreckungsorgane bewerkstelligen lassen.“
  * § 25a Abs 3 Satz 1: „Die Vollstreckungsorgane sind auch berechtigt, bargeldlose Zahlungen entgegenzunehmen.“
  * § 25a Abs 3 Satz 2: „Die Kosten für die Nutzung der den Vollstreckungsorganen zu diesem Zweck zur Verfügung gestellten technischen Geräten trägt der Bund.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 24 (0 Treffer), § 25 (6 Treffer, alle gelesen), § 25a (0 Treffer). 0 Treffer heißt nur, dass unter dieser Norm nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 25, LG Krems/Donau **RKR0000154** (`ECLI:AT:LG00129:1998:RKR0000154`, 1R191/97m; 1998-09-02; Gericht zweiter Instanz, nicht bindend; Text im RIS abgeschnitten): »Die Bestimmung des Versteigerungsortes ist ein Vorgang des Exekutionsvollzuges. Die Parteien können auf diesen Vorgang nur durch Vollzugsbeschwerde Einfluß nehmen. Von dieser Möglichkeit abgesehen, steht den Parteien kein eigener Antrag a« Einordnung: Vollzugsbeschwerde (§ 68 EO); nicht modelliert.
* § 25, OGH **RS0000671** (`ECLI:AT:OGH0002:1985:RS0000671`, 3Ob168/84; 1985-02-13): »Der Fall einer vom Exekutionsgericht getroffenen Maßnahme, um vorläufig die Vollzugshandlung aufzuhalten, bis über die Frage entschieden werden kann, ob eine Aufschiebung der Exekution bewilligt werden kann oder nicht, wofür die Ausdrücke eines "Absetzens einer Vollzugshandlung", einer "Verschiebung einer Vollzugshandlung auf kurze Zeit" oder "Absetzung der Exekution" üblich sind, ist in der EO an sich nicht vorgesehen. Ein derartiger Beschluss kann daher nur eine Weisung des Exekutionsrichters an das Vollstreckungsorgan im Sinne des § 25 Abs 1 EO darstellen, einem schon erteilten Vollzugsauftrag vorläufig bis auf weiteres nicht nachzukommen. Gegen einen solchen Beschluss ist aber gemäß § 66 EO ein abgesondertes Rechtsmittel nicht gestattet.« Einordnung: Die Weisung gehört zu den Aufträgen des Abs 1 (`taetigkeit25`); den Rechtsmittelausschluss nach § 66 rechnet `rechtsmittelGegenWeisung25`.
* § 25, OGH **RS0000670** (`ECLI:AT:OGH0002:1964:RS0000670`, 3Ob23/64; 1964-03-04): »Der Charakter einer im Sinne des § 25 Abs 1 EO an das Vollstreckungsorgan erteilten Weisung wird dadurch nicht verändert, daß der entsprechende schriftliche Vermerk von der Geschäftsabteilung irrtümlich in die Ausfertigung des Beschlusses über die Anordnung des Räumungstermines aufgenommen wurde. Ein abgesondertes Rechtsmittel dagegen ist demnach gemäß $ 66 EO unzulässig.« Einordnung: Ebenso (`rechtsmittelGegenWeisung25`; die Form der Ausfertigung ist keine Eingabe).
* § 25, OGH **RS0000668** (`ECLI:AT:OGH0002:1952:RS0000668`, 3Ob50/52; 1952-02-20): »Nach der Zahlung des Verpflichteten zu Handen des Vollstreckers ist eine Aufschiebung der Exekution nicht mehr möglich, auch wenn der Geldbetrag noch nicht an den betreibenden Gläubiger ausgefolgt wurde.« Einordnung: Zum Empfang durch das Vollstreckungsorgan (heute § 25a Abs 2 Satz 1; ob der Rechtssatz zu derselben Fassung ergangen ist, ist nicht geprüft); gerechnet in `aufschiebungNachZahlung25a`.
* § 25, OGH **RS0000669** (`ECLI:AT:OGH0002:1950:RS0000669`, 3Ob379/50; 1950-08-16): »Die Zahlung des Verpflichteten an den Vollstrecker steht der Zahlung an einen Machthaber der betreibenden Partei gleich und hat daher schuldbefreiende Wirkung. Das gleiche gilt von einer unmittelbar an das Exekutionsgericht geleisteten Zahlung. Ohne Zustimmung der betreibenden Partei kann ein solcher beim Exekutionsgericht erlegter Betrag nicht mehr an den Verpflichteten rücküberwiesen werden.« Einordnung: Bestätigt den Empfang nach § 25a Abs 2 Satz 1 und verknüpft ihn mit § 1424 ABGB (`zahlungAnOrgan25a`, `zahlungAnOrgan25a_befreit`); die Zahlung an das Gericht und die Rücküberweisung sind nicht modelliert.
* § 25, OGH **RS0000666** (`ECLI:AT:OGH0002:1937:RS0000666`, 1Ob792/37; 1937-08-24): »1) Die Pfändung von Verwertungsrechten an Filmwerken ist nicht nur gegen den ersten Hersteller, sondern auch gegen den Erwerber der Verwertungsrechte zulässig. 2) Der Auftrag an das Vollstreckungsorgan zum fortgesetzten mehrfachen Vollzug der Exekution in allmählich rücklangende Filmkopien ist mit Rücksicht auf die Vorschrift des § 25 EO, des § 616 Geo und des Punktes 7 des Dienstbuches für Vollstrecker zulässig.« Einordnung: Teil 2 bestätigt die Fortsetzung bis zur Erfüllung (`fortsetzen25`); Teil 1 betrifft die Pfändung von Verwertungsrechten, nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ende der vier oder sechs Wochen an einem freien Tag (§ 25 Abs 3):** Die Frist ist eine Frist des Vollstreckungsorgans; ob ihr Ende an einem Samstag, Sonntag oder Feiertag nach § 126 Abs 2 ZPO (über § 78 EO) verschoben wird, sagt der Text nicht: offener Rahmen zwischen keiner Verschiebung und § 126 ZPO (`vollzugsfrist25`). Ob das Vollzugsgebiet überwiegend dünn und verstreut besiedelt ist, ist eine Wertung; ist sie offen, reicht der Rahmen vom frühesten Ende der vier bis zum spätesten Ende der sechs Wochen.
* **‚möglichst nach der Reihenfolge‘ (§ 25 Abs 1 Satz 2):** Wann die Minimierung der Wegstrecken eine andere Reihenfolge rechtfertigt, ist eine Wertung (`reihenfolge25`).
* **Erfüllung und Schuldurkunden (§ 25a Abs 2 Satz 1):** ‚wenn er durch die Leistung seine Verbindlichkeit erfüllt hat‘ liest das Modell als: das Geleistete erreicht die hereinzubringende Forderung (`schuldurkunde25a`). Bei einer Teilleistung sagt der Text nichts.
* **Andere Aufforderung (§ 25a Abs 1):** Der Text ordnet die Aufforderung am Vollzugsort unmittelbar vor dem Vollzug an den Verpflichteten an; ob eine Aufforderung an einem anderen Ort, zu anderer Zeit oder an einen anderen die Pflicht erfüllt, sagt er nicht (kein ‚nur‘): ‚nicht geregelt‘ (`aufforderung25a`).
* **Andere Kosten (§ 25a Abs 3 Satz 2):** Wer andere Kosten der bargeldlosen Zahlung trägt (etwa Bankspesen), sagt der Text nicht (`kostenBund25a`).

## Befunde

Das Modul `Vollstreckungsorgan24` bildet §§ 24, 25 und 25a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Vollstreckungsorgane für andere Module (`Organ24`, `einschreiten24_gdw`):** Die Aufzählung `Organ24` (Gerichtsvollzieher, anderer Gerichtsbediensteter) rechnet über `einschreiten24` mit § 24 Abs 1: Für alle Wertungen schreitet ein Gerichtsvollzieher ein, ein anderer Gerichtsbediensteter sicher genau dann, wenn der besondere Fall vorliegt und er geeignet ist.
* **Gerichtsvollzieher im Auftrag des Gerichts (`organ24_wie_16`):** Für alle Bediensteten und Wertungen: Wer als Vollstreckungsorgan einschreitet, handelt nach `Vollzug16.imAuftragDesGerichts16` im Auftrag und unter Leitung des Gerichts.
* **Aufteilung nach Gebieten (`aufteilung24_grenze`):** Ein Gerichtsvollzieher: ‚nicht geregelt‘; zwei: aufzuteilen.
* **Vier Wochen mit Feiertag (`vollzugsfrist25_feiertag`):** Vollzugsauftrag am Dienstag, 10. 11. 2026 erhalten: Die vier Wochen enden rechnerisch am Feiertag 8. 12. 2026, mit Verschiebung nach § 126 ZPO am 9. 12.; die erste Vollzugshandlung am 8. 12. ist rechtzeitig, am 9. 12. `offen`, am 10. 12. nicht mehr; am Tag des Erhalts rechtzeitig, vor dem Erhalt unmögliche Eingabe (`none`). Im dünn besiedelten Gebiet enden die sechs Wochen am Dienstag, 22. 12. 2026.
* **Abgleich mit `ZPO.Fristberechnung125` (`vollzugsfrist25_wie_125`):** Für alle Tage und Kalender ist das früheste Ende der vier oder sechs Wochen das Wochenfristende nach § 125 Abs 2 ZPO.
* **Abgleich mit dem ABGB (`zahlungAnOrgan25a_befreit`, `schuldurkunde25a_wie_1428`):** Die Zahlung an das Vollstreckungsorgan befreit wie die Zahlung an einen Machthaber (§ 1424 ABGB); die Schuldurkunden sind (auf Verlangen) genau dann zu übergeben, wenn § 1428 ABGB die Rückgabe statt der Abschreibung vorsieht.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht. § 25a Abs 3 gilt in dieser Fassung erst seit 1. Jänner 2024 (§ 505 Abs 2 EO).
* Kodierung: Pflicht oder Befugnis = `besteht`; ‚erst nach‘, ‚darf nicht‘ und ‚innerhalb‘ nicht eingehalten = `ausgeschlossen`; ‚so lange … bis‘ begrenzt die Pflicht, danach ‚nicht geregelt‘; der Text schweigt = ‚nicht geregelt‘, auch für eine Aufforderung, die nicht den Merkmalen des § 25a Abs 1 entspricht (kein Umkehrschluss).
* Die Wochen rechnen ab dem Tag des Erhalts wie § 125 Abs 2 ZPO; rechtzeitig ist eine Vollzugshandlung bis zum letzten Tag der Frist einschließlich. Beträge in Cent.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 59 Mutanten, 49 gültig, 46 getötet, 3 überlebt, 10 ungültig. Zwei Überlebende setzten in `zahlungAnOrgan25a` zusätzlich ‚Gläubiger‘ oder ‚gerichtlich erkannt‘; getötet mit den Teilsätzen zu den Feldern in `zahlungAnOrgan25a_befreit`. Nachlauf `-j 1 --def zahlungAnOrgan25a`: 3 Mutanten, 3 gültig, 3 getötet. Gleichwertig überlebt: `zahlungsweg25a` mit `empfang25a .sonstige` statt `empfang25a .zahlung` (beide `besteht`).

Handmutanten für `rechtsmittelGegenWeisung25`, `benachrichtigung25`, `empfang25a` und `kostenBund25a`, die keinen gültigen Werkzeug-Mutanten haben (Kopien unter `~/scratch/eo/tmp-Vollstreckungsorgan24/hm/`): 9, alle getötet (je ein Zweig auf einen anderen Ausgang, Wertung nicht verneint, Folge statt Ausschluss; `taetigkeit25_beispiele`, `benachrichtigung25_beispiele`, `leistung25a_beispiele`, `gegenleistung25a_beispiele`).

Nachlauf nach dem Review (`-j 1 --def aufforderung25a --def einschreiten24 --def Organ24.bediensteter --def quittungen25a`): 11 Mutanten, 10 gültig, 9 getötet, 1 überlebt, 1 ungültig. Gleichwertig überlebt: `einschreiten24` mit vertauschten Wertungen (über `vollstreckungsorgan24` geht beides in das kommutative Kleene-‚und‘).

## Nicht modelliert

Nicht abgebildet sind die Vollzugsbeschwerde (§ 68 EO, RKR0000154), der Rechtsmittelausschluss des § 66 EO selbst (nur über die Rechtssätze), die Zahlung an das Exekutionsgericht und die Rücküberweisung (RS0000669, zweiter und dritter Satz), die Dienstvorschriften für Gerichtsvollzieher und die Geräte für bargeldlose Zahlungen.

Alle Stellen der §§ 24, 25 und 25a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25, 25a EO, OGH RS0000671, RS0000668, RS0000669 | `einschreiten24_gdw`, `organ24_wie_16`, `vollzugsfrist25_feiertag`, `vollzugsfrist25_wie_125`, `zahlungAnOrgan25a_befreit`, `schuldurkunde25a_wie_1428`

namespace AustrianLawLean.EO.Vollstreckungsorgan24

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Vollstreckungsorgane (§ 24) -/

/-- Wer als Vollstreckungsorgan in Frage kommt (§ 24 Abs 1). -/
inductive Bediensteter24 where
  /-- Ein Gerichtsvollzieher. -/
  | gerichtsvollzieher
  /-- Ein anderer Gerichtsbediensteter. -/
  | andererGerichtsbediensteter
  /-- Eine Person, die kein Gerichtsbediensteter ist. -/
  | keinGerichtsbediensteter
  deriving DecidableEq, Repr

/-- **§ 24 Abs 1:** Schreitet die Person als Vollstreckungsorgan ein? Gerichtsvollzieher: `besteht` (Satz 1). Ein anderer Gerichtsbediensteter, wenn ein besonderer Fall vorliegt und er dafür geeignet ist (beides Wertungen): `besteht` (Satz 2, ‚können … herangezogen werden‘). Sonst sagt § 24 nichts.
    * @key p24/abs1/satz1
    * @key p24/abs1/satz2 -/
def vollstreckungsorgan24 (b : Bediensteter24) (besondererFall geeignet : Wertung) : Ausgang :=
  match b with
  | .gerichtsvollzieher => .besteht
  | .andererGerichtsbediensteter => folgeWenn (besondererFall.und geeignet)
  | .keinGerichtsbediensteter => .nichtGeregelt

/-- Die Vollstreckungsorgane des § 24 Abs 1, wie andere Module sie verwenden (§§ 25 bis 34 sprechen vom ‚Vollstreckungsorgan‘): ein Gerichtsvollzieher (Satz 1) oder ein anderer Gerichtsbediensteter, der in einem besonderen Fall herangezogen wird (Satz 2). Ob er wirklich einschreiten darf, rechnet `einschreiten24`. -/
inductive Organ24 where
  /-- Ein Gerichtsvollzieher (§ 24 Abs 1 Satz 1). -/
  | gerichtsvollzieher
  /-- Ein anderer Gerichtsbediensteter, in einem besonderen Fall herangezogen (§ 24 Abs 1 Satz 2). -/
  | andererGerichtsbediensteter
  deriving DecidableEq, Repr

/-- Das Organ als Bediensteter im Sinn von `Bediensteter24`.
    * Keine Stelle des Gesetzes; Baustein. -/
def Organ24.bediensteter : Organ24 → Bediensteter24
  | .gerichtsvollzieher => .gerichtsvollzieher
  | .andererGerichtsbediensteter => .andererGerichtsbediensteter

/-- **§ 24 Abs 1 (für andere Module):** Darf das Organ als Vollstreckungsorgan einschreiten? Rechnet über `vollstreckungsorgan24`: ein Gerichtsvollzieher immer (`besteht`), ein anderer Gerichtsbediensteter im besonderen Fall und wenn er geeignet ist (Wertungen).
    * Keine Stelle des Gesetzes; Baustein zu § 24 Abs 1 (`vollstreckungsorgan24`). -/
def einschreiten24 (o : Organ24) (besondererFall geeignet : Wertung) : Ausgang :=
  vollstreckungsorgan24 o.bediensteter besondererFall geeignet

/-- **§ 24 Abs 2:** Sind die Geschäfte nach Gebieten aufzuteilen? Bei mindestens zwei Gerichtsvollziehern an einem Gericht `besteht`; sonst sagt der Text nichts.
    * @key p24/abs2 -/
def aufteilung24 (gerichtsvollzieher : Nat) : Ausgang :=
  if 2 ≤ gerichtsvollzieher then .besteht else .nichtGeregelt

/-! ## Tätigkeit der Vollstreckungsorgane (§ 25) -/

/-- **§ 25 Abs 1 Satz 1:** Ist eine Tätigkeit des Vollstreckungsorgans zulässig? Sie muss innerhalb des gesetzlichen Wirkungskreises und der erteilten Aufträge (auch einer Weisung des Exekutionsrichters, RS0000671) liegen (Wertungen; notwendige Bedingung). Liegt sie innerhalb, sagt Satz 1 nichts weiter.
    * @key p25/abs1/satz1 -/
def taetigkeit25 (imWirkungskreis imAuftrag : Wertung) : Ausgang :=
  notwendigeBedingung (imWirkungskreis.und imAuftrag)

/-- Was das Exekutionsgericht dem Vollstreckungsorgan gegenüber beschließt. -/
inductive Beschluss25 where
  /-- Eine Weisung im Sinn des § 25 Abs 1 (etwa das Absetzen einer Vollzugshandlung). -/
  | weisung
  /-- Ein anderer Beschluss. -/
  | anderer
  deriving DecidableEq, Repr

/-- **OGH RS0000671 und RS0000670 (zu § 25 Abs 1):** Ist gegen den Beschluss ein abgesondertes Rechtsmittel zulässig? Gegen eine Weisung an das Vollstreckungsorgan nicht (§ 66 EO): `ausgeschlossen`; über andere Beschlüsse sagen die Rechtssätze nichts.
    * Keine Stelle des Gesetzes; Rechtssätze zu § 25 Abs 1. -/
def rechtsmittelGegenWeisung25 : Beschluss25 → Ausgang
  | .weisung => .ausgeschlossen
  | .anderer => .nichtGeregelt

/-- **§ 25 Abs 1 Satz 2:** Ist der früher zugeteilte Auftrag vor dem später zugeteilten zu vollziehen? `besteht` (‚möglichst nach der Reihenfolge ihrer Zuteilung‘), außer die Minimierung der Wegstrecken spricht dagegen (Wertung). Für den später zugeteilten sagt der Text nichts. ‚ohne Verzug‘ konkretisiert Abs 3 (`vollzugsfrist25`).
    * @key p25/abs1/satz2 -/
def reihenfolge25 (frueherZugeteilt : Bool) (wegstreckeSprichtDagegen : Wertung) : Ausgang :=
  if frueherZugeteilt then folgeWenn wegstreckeSprichtDagegen.nicht else .nichtGeregelt

/-- **§ 25 Abs 2 Satz 1:** Hat das Vollstreckungsorgan weiter Exekutionshandlungen vorzunehmen? `besteht`, bis der Auftrag erfüllt ist oder feststeht, dass er nicht erfüllt werden kann (Wertungen); danach sagt Satz 1 nichts (‚so lange … bis‘). Das trägt auch den mehrfachen Vollzug (RS0000666).
    * @key p25/abs2/satz1 -/
def fortsetzen25 (erfuellt unerfuellbar : Wertung) : Ausgang :=
  folgeWenn (erfuellt.oder unerfuellbar).nicht

/-- **§ 25 Abs 2 Satz 2 und 3:** Ist der Vollzugsauftrag zu erteilen? Setzt das Vollstreckungsorgan Vollzugshandlungen erst nach Erlag einer Sicherheit, vor dem Erlag `ausgeschlossen`, danach `besteht`. Sonst sofort: `besteht`, auch bei Bewilligung im vereinfachten Bewilligungsverfahren (die Art der Bewilligung ist daher keine Eingabe).
    * @key p25/abs2/satz2
    * @key p25/abs2/satz3 -/
def vollzugsauftrag25 (sicherheitVorausgesetzt erlegt : Bool) : Ausgang :=
  if sicherheitVorausgesetzt && !erlegt then .ausgeschlossen else .besteht

/-- Das Ende einer Frist von `wochen` Wochen ab Erhalt des Vollzugsauftrags: rechnerisch wie § 125 Abs 2 ZPO, Verschiebung an freien Tagen offen zwischen keiner und § 126 ZPO.
    * Keine Stelle des Gesetzes; Baustein zu § 25 Abs 3. -/
def wochenende25 (k : Fristkalender) (wochen : Nat) (erhalt : KalenderTag) : Ende :=
  Bewilligung7.rahmen7 .keine .zpo126 k (erhalt.val.toTag + 7 * wochen)

/-- **§ 25 Abs 3 Satz 1 und 2:** Das Ende der Frist für die erste Vollzugshandlung: vier Wochen ab Erhalt des Vollzugsauftrags, sechs Wochen, wenn das Vollzugsgebiet überwiegend dünn und verstreut besiedelt ist (Wertung). Ist das offen, reicht der Rahmen vom frühesten Ende der vier bis zum spätesten Ende der sechs Wochen.
    * @key p25/abs3/satz1
    * @key p25/abs3/satz2 -/
def vollzugsfrist25 (k : Fristkalender) (duennBesiedelt : Wertung) (erhalt : KalenderTag) : Ende :=
  match duennBesiedelt with
  | .ja => wochenende25 k 6 erhalt
  | .nein => wochenende25 k 4 erhalt
  | .offen => Ende.aus (wochenende25 k 4 erhalt).frueh (wochenende25 k 6 erhalt).spaet

/-- **§ 25 Abs 3 Satz 1 und 2:** Ist die erste Vollzugshandlung am Tag `tag` rechtzeitig? `ja` bis zum Ende der Frist (`vollzugsfrist25`) einschließlich; eine Handlung vor Erhalt des Vollzugsauftrags ist unmögliche Eingabe (`none`).
    * @key p25/abs3/satz1
    * @key p25/abs3/satz2 -/
def rechtzeitig25 (k : Fristkalender) (duennBesiedelt : Wertung) (erhalt tag : KalenderTag) : Option Wertung :=
  if tag.val.toTag < erhalt.val.toTag then none
  else some ((vollzugsfrist25 k duennBesiedelt erhalt).rechtzeitig tag.val.toTag)

/-- **§ 25 Abs 3 Satz 3:** Darf das Vollstreckungsorgan den Verpflichteten von einer bevorstehenden Vollzugshandlung benachrichtigen? `ausgeschlossen`, soweit nicht das Gesetz anderes vorsieht (Wertung); sieht es anderes vor, sagt Satz 3 nichts.
    * @key p25/abs3/satz3 -/
def benachrichtigung25 (gesetzSiehtAnderesVor : Wertung) : Ausgang :=
  ausschlussWenn gesetzSiehtAnderesVor.nicht

/-! ## Aufforderung zur Leistung, Empfang, Quittung (§ 25a) -/

/-- **§ 25a Abs 1:** Genügt die Aufforderung der Pflicht des Vollstreckungsorgans? Am Vollzugsort, unmittelbar vor dem Vollzug, an den Verpflichteten zur Leistung der hereinzubringenden Forderung: `besteht`. Fehlt eines davon, sagt Abs 1 nichts (‚nicht geregelt‘): Der Text normiert die Pflicht, nicht die Unzulänglichkeit einer anderen Aufforderung (kein ‚nur‘).
    * @key p25a/abs1 -/
def aufforderung25a (amVollzugsort unmittelbarVorVollzug anVerpflichteten : Bool) : Ausgang :=
  if amVollzugsort && unmittelbarVorVollzug && anVerpflichteten then .besteht else .nichtGeregelt

/-- Was dem Vollstreckungsorgan geleistet wird (§ 25a Abs 2 Satz 1). -/
inductive Leistung25a where
  /-- Eine durch die Exekution zu erzwingende Zahlung. -/
  | zahlung
  /-- Eine durch die Exekution zu erzwingende sonstige Leistung. -/
  | sonstige
  /-- Etwas, das nicht durch die Exekution zu erzwingen ist. -/
  | nichtZuErzwingen
  deriving DecidableEq, Repr

/-- **§ 25a Abs 2 Satz 1:** Ist das Vollstreckungsorgan berechtigt, die Leistung in Empfang zu nehmen und wirksam zu quittieren? Für durch die Exekution zu erzwingende Zahlungen und sonstige Leistungen `besteht`; sonst sagt der Text nichts.
    * @key p25a/abs2/satz1 -/
def empfang25a : Leistung25a → Ausgang
  | .zahlung => .besteht
  | .sonstige => .besteht
  | .nichtZuErzwingen => .nichtGeregelt

/-- **§ 25a Abs 2 Satz 1, Schuldurkunden:** Ist das Vollstreckungsorgan berechtigt, dem Verpflichteten die ihm ausgehändigten Schuldurkunden zu übergeben? `besteht`, wenn das Geleistete die hereinzubringende Forderung erreicht (die Verbindlichkeit erfüllt ist), der Verpflichtete es verlangt und die Urkunden dem Organ dazu ausgehändigt sind; sonst sagt der Text nichts. Forderung null: `none`.
    * @key p25a/abs2/satz1 -/
def schuldurkunde25a (geleistet forderung : Nat) (verlangt ausgehaendigt : Bool) : Option Ausgang :=
  if forderung = 0 then none
  else some (if decide (forderung ≤ geleistet) && verlangt && ausgehaendigt then .besteht else .nichtGeregelt)

/-- **OGH RS0000669 (zu § 25, heute § 25a Abs 2 Satz 1):** Der Empfang durch das Vollstreckungsorgan im Sinn des § 1424 ABGB: Das Organ ist nicht der Gläubiger und nicht gerichtlich als Eigentümer der Forderung erkannt, es steht einem Machthaber des betreibenden Gläubigers gleich.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 25. -/
def zahlungAnOrgan25a : ABGB.ZahlungPerson.Empfang := ⟨false, true, false⟩

/-- **OGH RS0000668 (zu § 25, heute § 25a Abs 2 Satz 1):** Ist eine Aufschiebung der Exekution noch möglich? Nach Zahlung zu Handen des Vollstreckers `ausgeschlossen`, auch wenn der Betrag noch nicht an den Gläubiger ausgefolgt ist (daher keine Eingabe); sonst sagt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtssatz zu § 25. -/
def aufschiebungNachZahlung25a (anOrganGezahlt : Bool) : Ausgang :=
  if anOrganGezahlt then .ausgeschlossen else .nichtGeregelt

/-- Die Quittungen nach einer Leistung (§ 25a Abs 2 Satz 1 und 2). -/
structure Quittungen25a where
  /-- Quittung durch das Vollstreckungsorgan. -/
  organ : Ausgang
  /-- Recht des Verpflichteten, nachträglich eine Quittung des Gläubigers zu fordern. -/
  glaeubiger : Ausgang
  deriving DecidableEq, Repr

/-- **§ 25a Abs 2 Satz 1 und 2:** Wer quittiert? Hat der Verpflichtete an das Vollstreckungsorgan geleistet, quittiert dieses wirksam (`besteht`); sonst sagt § 25a nichts. Das Recht, eine Quittung des Gläubigers zu fordern (nach allgemeinem Recht, § 1426 ABGB, als Eingabe), wird nicht berührt: in beiden Fällen gleich.
    * @key p25a/abs2/satz1
    * @key p25a/abs2/satz2 -/
def quittungen25a (anOrganGeleistet : Bool) (rechtNachAbgb : Ausgang) : Quittungen25a :=
  ⟨if anOrganGeleistet then .besteht else .nichtGeregelt, rechtNachAbgb⟩

/-- Was der Gläubiger als Gegenleistung zu übergeben hat (§ 25a Abs 2 Satz 3). -/
inductive Gegenleistung25a where
  | urkunde
  | geldsumme
  | sonstigeSache
  /-- Eine Gegenleistung, die keine Übergabe ist (etwa eine Arbeit). -/
  | keineUebergabe
  deriving DecidableEq, Repr

/-- **§ 25a Abs 2 Satz 3:** Kann der Gläubiger die Übergabe seiner Gegenleistung rechtswirksam durch das Vollstreckungsorgan bewerkstelligen lassen? Während des Exekutionsverfahrens für Urkunden, Geldsummen und sonstige Sachen `besteht`; sonst sagt der Text nichts.
    * @key p25a/abs2/satz3 -/
def gegenleistung25a (waehrendDesVerfahrens : Bool) (g : Gegenleistung25a) : Ausgang :=
  if waehrendDesVerfahrens && decide (g ≠ .keineUebergabe) then .besteht else .nichtGeregelt

/-- Wie gezahlt wird (§ 25a Abs 3). -/
inductive Zahlungsweg25a where
  | bar
  | bargeldlos
  deriving DecidableEq, Repr

/-- **§ 25a Abs 2 Satz 1 und Abs 3 Satz 1:** Ist das Vollstreckungsorgan berechtigt, die Zahlung entgegenzunehmen? Bar (Abs 2) und bargeldlos (Abs 3, ‚auch‘): `besteht`.
    * @key p25a/abs3/satz1 -/
def zahlungsweg25a : Zahlungsweg25a → Ausgang
  | .bar => empfang25a .zahlung
  | .bargeldlos => .besteht

/-- Welche Kosten (§ 25a Abs 3 Satz 2). -/
inductive Kosten25a where
  /-- Kosten der Nutzung der für bargeldlose Zahlungen zur Verfügung gestellten technischen Geräte. -/
  | geraete
  /-- Andere Kosten (etwa Bankspesen). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 25a Abs 3 Satz 2:** Trägt der Bund die Kosten? Für die Geräte `besteht`; für andere Kosten sagt der Text nichts.
    * @key p25a/abs3/satz2 -/
def kostenBund25a : Kosten25a → Ausgang
  | .geraete => .besteht
  | .andere => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 24 Abs 1:** Gerichtsvollzieher immer; andere Gerichtsbedienstete nur im besonderen Fall und wenn geeignet; offen bleibt offen. -/
theorem organ24_beispiele :
    vollstreckungsorgan24 .gerichtsvollzieher .nein .nein = .besteht ∧
    vollstreckungsorgan24 .andererGerichtsbediensteter .ja .ja = .besteht ∧
    vollstreckungsorgan24 .andererGerichtsbediensteter .ja .nein = .nichtGeregelt ∧
    vollstreckungsorgan24 .andererGerichtsbediensteter .nein .ja = .nichtGeregelt ∧
    vollstreckungsorgan24 .andererGerichtsbediensteter .offen .ja = .offen ∧
    vollstreckungsorgan24 .keinGerichtsbediensteter .ja .ja = .nichtGeregelt := by decide

/-- **Abgleich mit `EO.Vollzug16` (§ 24 und § 16 Abs 2, für alle Bediensteten und Wertungen):** Schreitet jemand als Vollstreckungsorgan ein, handelt er im Auftrag und unter Leitung des Gerichts. -/
theorem organ24_wie_16 (b : Bediensteter24) (f g : Wertung) (h : vollstreckungsorgan24 b f g = .besteht) :
    Vollzug16.imAuftragDesGerichts16 .vollstreckungsorgan = .besteht ∧ b ≠ .keinGerichtsbediensteter := by
  refine ⟨rfl, ?_⟩
  rintro rfl
  simp [vollstreckungsorgan24] at h

/-- **§ 24 Abs 1, Organe für andere Module (für alle Wertungen):** Ein Gerichtsvollzieher schreitet immer ein; ein anderer Gerichtsbediensteter genau dann sicher, wenn der besondere Fall vorliegt und er geeignet ist. -/
theorem einschreiten24_gdw (f g : Wertung) :
    einschreiten24 .gerichtsvollzieher f g = .besteht ∧
    (einschreiten24 .andererGerichtsbediensteter f g = .besteht ↔ f = .ja ∧ g = .ja) := by
  cases f <;> cases g <;> decide

/-- **§ 24 Abs 2, Grenze:** Ein Gerichtsvollzieher: ‚nicht geregelt‘; zwei: nach Gebieten aufzuteilen. -/
theorem aufteilung24_grenze :
    aufteilung24 1 = .nichtGeregelt ∧ aufteilung24 2 = .besteht ∧ aufteilung24 0 = .nichtGeregelt := by decide

/-- **§ 25 Abs 1 und 2:** Tätigkeit außerhalb des Auftrags `ausgeschlossen`; Rechtsmittel gegen eine Weisung `ausgeschlossen`; Reihenfolge; Fortsetzung bis zur Erfüllung; Vollzugsauftrag erst nach Erlag der Sicherheit, sonst sofort. -/
theorem taetigkeit25_beispiele :
    taetigkeit25 .ja .ja = .nichtGeregelt ∧ taetigkeit25 .ja .nein = .ausgeschlossen ∧
    taetigkeit25 .nein .ja = .ausgeschlossen ∧ taetigkeit25 .offen .ja = .offen ∧
    rechtsmittelGegenWeisung25 .weisung = .ausgeschlossen ∧ rechtsmittelGegenWeisung25 .anderer = .nichtGeregelt ∧
    reihenfolge25 true .nein = .besteht ∧ reihenfolge25 true .ja = .nichtGeregelt ∧
    reihenfolge25 true .offen = .offen ∧ reihenfolge25 false .nein = .nichtGeregelt ∧
    fortsetzen25 .nein .nein = .besteht ∧ fortsetzen25 .ja .nein = .nichtGeregelt ∧
    fortsetzen25 .nein .ja = .nichtGeregelt ∧ fortsetzen25 .offen .nein = .offen ∧
    vollzugsauftrag25 true false = .ausgeschlossen ∧ vollzugsauftrag25 true true = .besteht ∧
    vollzugsauftrag25 false false = .besteht ∧ vollzugsauftrag25 false true = .besteht := by decide

/-- **§ 25 Abs 3, Feiertag:** Vollzugsauftrag am Dienstag, 10. 11. 2026 erhalten. Die vier Wochen enden rechnerisch am Feiertag 8. 12. 2026, mit Verschiebung nach § 126 ZPO am 9. 12.: am Tag des Erhalts und am 8. 12. rechtzeitig, am 9. 12. `offen`, am 10. 12. nicht mehr; vor dem Erhalt `none`. Sechs Wochen (dünn besiedelt) enden am Dienstag, 22. 12. 2026; ist das offen, reicht der Rahmen vom 8. bis zum 22. 12. -/
theorem vollzugsfrist25_feiertag :
    vollzugsfrist25 (argKalender .offen) .nein (kt 2026 11 10) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 11 9) = none ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 11 10) = some .ja ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 8) = some .ja ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 9) = some .offen ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 10) (kt 2026 12 10) = some .nein ∧
    vollzugsfrist25 (argKalender .offen) .ja (kt 2026 11 10) = .am (tagNr 2026 12 22) ∧
    rechtzeitig25 (argKalender .offen) .ja (kt 2026 11 10) (kt 2026 12 22) = some .ja ∧
    rechtzeitig25 (argKalender .offen) .ja (kt 2026 11 10) (kt 2026 12 23) = some .nein ∧
    vollzugsfrist25 (argKalender .offen) .offen (kt 2026 11 10) = .offen (tagNr 2026 12 8) (tagNr 2026 12 22) ∧
    rechtzeitig25 (argKalender .offen) .offen (kt 2026 11 10) (kt 2026 12 15) = some .offen := by
  decide +kernel

/-- **§ 25 Abs 3, Samstag:** Vollzugsauftrag am Samstag, 7. 11. 2026 erhalten; die vier Wochen enden rechnerisch am Samstag, 5. 12. 2026, mit Verschiebung nach § 126 ZPO am Montag, 7. 12. (der 8. 12. ist Feiertag, die Verschiebung endet am Montag). -/
theorem vollzugsfrist25_samstag :
    vollzugsfrist25 (argKalender .offen) .nein (kt 2026 11 7) = .offen (tagNr 2026 12 5) (tagNr 2026 12 7) ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 7) (kt 2026 12 6) = some .offen ∧
    rechtzeitig25 (argKalender .offen) .nein (kt 2026 11 7) (kt 2026 12 8) = some .nein := by
  decide +kernel

/-- Das früheste Ende eines offenen Rahmens ist sein erster Tag.
    * Keine Stelle des Gesetzes; Hilfssatz. -/
theorem aus_frueh25 (f s : Tag) : (Ende.aus f s).frueh = f := by
  unfold Ende.aus; split <;> rfl

/-- Das früheste Ende der Wochenfrist ist das rechnerische Ende (keine Verschiebung).
    * Keine Stelle des Gesetzes; Hilfssatz. -/
theorem frueh_wochenende25 (k : Fristkalender) (w : Nat) (e : KalenderTag) :
    (wochenende25 k w e).frueh = e.val.toTag + 7 * w := by
  unfold wochenende25 Bewilligung7.rahmen7
  generalize e.val.toTag + 7 * w = t
  have hp : ∀ n, Grundlagen.Fristende.verschiebeP (fun _ => false) n t = t := by
    intro n; cases n <;> simp [Grundlagen.Fristende.verschiebeP]
  have hk : ∀ b, Regel.keine.verschiebe k b t = t := by
    intro b
    have : Regel.keine.frei k b = fun _ => false := by funext x; rfl
    simp only [Regel.verschiebe, this, hp]
  have hkeine : (Regel.keine.ende k t).frueh = t := by
    unfold Regel.ende; split <;> (try simp only [aus_frueh25]) <;> simp [Ende.frueh, hk]
  have hz : t ≤ (Regel.zpo126.ende k t).frueh := by
    unfold Regel.ende
    split <;> (try simp only [aus_frueh25]) <;>
      first
      | exact Grundlagen.Fristende.verschiebe_nie_frueher _ _ _ _
      | (simp only [Ende.frueh]; exact Grundlagen.Fristende.verschiebe_nie_frueher _ _ _ _)
  rw [aus_frueh25, hkeine]
  exact Nat.min_eq_left hz

/-- **Abgleich mit `ZPO.Fristberechnung125` (§ 25 Abs 3 und § 125 Abs 2 ZPO, für alle Kalender und Tage):** Das früheste Ende der vier oder sechs Wochen ist das Wochenfristende nach § 125 Abs 2 ZPO; bei offener Besiedlung beginnt der Rahmen dort und endet nicht vor dem Ende der sechs Wochen. -/
theorem vollzugsfrist25_wie_125 (k : Fristkalender) (e : KalenderTag) :
    some (vollzugsfrist25 k .nein e).frueh = ZPO.Fristberechnung125.wochenfristEnde e.val.toTag 4 ∧
    some (vollzugsfrist25 k .ja e).frueh = ZPO.Fristberechnung125.wochenfristEnde e.val.toTag 6 ∧
    some (vollzugsfrist25 k .offen e).frueh = ZPO.Fristberechnung125.wochenfristEnde e.val.toTag 4 := by
  simp [vollzugsfrist25, frueh_wochenende25, aus_frueh25, ZPO.Fristberechnung125.wochenfristEnde]

/-- **§ 25 Abs 3 Satz 3:** Benachrichtigung ausgeschlossen, außer das Gesetz sieht anderes vor. -/
theorem benachrichtigung25_beispiele :
    benachrichtigung25 .nein = .ausgeschlossen ∧ benachrichtigung25 .ja = .nichtGeregelt ∧
    benachrichtigung25 .offen = .offen := by decide

/-- **§ 25a Abs 1 und 2:** Aufforderung am Vollzugsort unmittelbar vor dem Vollzug (eine andere Aufforderung regelt Abs 1 nicht); Empfang; Quittung durch das Organ nach einer Leistung an das Organ; Schuldurkunden nur bei voller Leistung, auf Verlangen und wenn ausgehändigt; Grenze 1 Cent. -/
theorem leistung25a_beispiele :
    aufforderung25a true true true = .besteht ∧ aufforderung25a false true true = .nichtGeregelt ∧
    aufforderung25a true false true = .nichtGeregelt ∧ aufforderung25a true true false = .nichtGeregelt ∧
    empfang25a .zahlung = .besteht ∧ empfang25a .sonstige = .besteht ∧ empfang25a .nichtZuErzwingen = .nichtGeregelt ∧
    schuldurkunde25a 100000 100000 true true = some .besteht ∧
    schuldurkunde25a 99999 100000 true true = some .nichtGeregelt ∧
    schuldurkunde25a 100000 100000 false true = some .nichtGeregelt ∧
    schuldurkunde25a 100000 100000 true false = some .nichtGeregelt ∧
    schuldurkunde25a 0 0 true true = none ∧
    (quittungen25a true .nichtGeregelt).organ = .besteht ∧ (quittungen25a false .besteht).organ = .nichtGeregelt := by decide

/-- **Abgleich mit `ABGB.ZahlungPerson` (RS0000669 und § 1424 ABGB):** Die Zahlung an das Vollstreckungsorgan befreit, und zwar allein als Zahlung an einen Machthaber (das Organ ist weder Gläubiger noch gerichtlich erkannter Eigentümer der Forderung); nach ihr ist eine Aufschiebung ausgeschlossen (RS0000668). -/
theorem zahlungAnOrgan25a_befreit :
    zahlungAnOrgan25a.befreiend = true ∧ zahlungAnOrgan25a.machthaber = true ∧
    zahlungAnOrgan25a.istGlaeubiger = false ∧ zahlungAnOrgan25a.gerichtlichErkannt = false ∧ aufschiebungNachZahlung25a true = .ausgeschlossen ∧
    aufschiebungNachZahlung25a false = .nichtGeregelt := by decide

/-- **Abgleich mit `ABGB.HinterlegungQuittung` (§ 25a Abs 2 Satz 1 und § 1428 ABGB, für alle Beträge):** Verlangt der Verpflichtete die ausgehändigten Schuldurkunden, darf das Vollstreckungsorgan sie genau dann übergeben, wenn § 1428 ABGB die Rückgabe (Volltilgung) statt der Abschreibung vorsieht. -/
theorem schuldurkunde25a_wie_1428 (g f : Nat) (hf : f ≠ 0) :
    schuldurkunde25a g f true true = some .besteht ↔
      ABGB.HinterlegungQuittung.pflicht1428 (decide (f ≤ g)) = .rueckgabe := by
  by_cases h : f ≤ g <;> simp [schuldurkunde25a, ABGB.HinterlegungQuittung.pflicht1428, hf, h]

/-- **§ 25a Abs 2 Satz 3 und Abs 3:** Gegenleistung durch das Organ während des Verfahrens; bar und bargeldlos gleich; Kosten der Geräte trägt der Bund. -/
theorem gegenleistung25a_beispiele :
    gegenleistung25a true .urkunde = .besteht ∧ gegenleistung25a true .geldsumme = .besteht ∧
    gegenleistung25a true .sonstigeSache = .besteht ∧ gegenleistung25a true .keineUebergabe = .nichtGeregelt ∧
    gegenleistung25a false .geldsumme = .nichtGeregelt ∧
    zahlungsweg25a .bar = .besteht ∧ zahlungsweg25a .bargeldlos = .besteht ∧
    kostenBund25a .geraete = .besteht ∧ kostenBund25a .andere = .nichtGeregelt := by decide

end AustrianLawLean.EO.Vollstreckungsorgan24

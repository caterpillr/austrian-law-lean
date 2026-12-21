import AustrianLawLean.StPO.BeweiswuerdigungFreispruch
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.Verfahrensstellen

/-!
# Geschworenengericht: Fragestellung an die Geschworenen (§§ 310, 311 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 310 (`NOR12036952`), § 311 (`NOR12036953`).

Das Modul rechnet, **wer die Fragen an die Geschworenen feststellt und wie sie festgestellt werden** (§ 310 Abs 1: nach Schluss des Beweisverfahrens und vorläufiger Beratung; schriftlich, unterfertigt, bei sonstiger Nichtigkeit vorgelesen; Niederschrift an Ankläger und Verteidiger), **was danach nicht mehr möglich ist** (Abs 2: kein Rücktritt des Anklägers), **welche Anträge die Parteien stellen können und wer darüber entscheidet** (Abs 3), **wie viele Ausfertigungen die Geschworenen erhalten** (Abs 4: mindestens zwei) und **wann die Fragestellung ganz entfällt** (§ 311: Freispruch aus den Gründen des § 259 Z 1 und 2 oder aus anderen Gründen des Prozessrechts, aber nicht, wenn die Entscheidung dem Wahrspruch vorgreifen würde). Brücken: `StPO.BeweiswuerdigungFreispruch` (die Gründe des Freispruchs nach § 259 Z 1 und 2 werden über `freispruchNachZ1`, `freispruchNachZ2` und `freispruchDurchUrteil` gerechnet).

* **§ 310 StPO:**
  * § 310 Abs 1 Satz 1: „Nach Schluß des Beweisverfahrens stellt der Vorsitzende nach vorläufiger Beratung des Schwurgerichtshofes die an die Geschworenen zu richtenden Fragen fest.“
  * § 310 Abs 1 Satz 2: „Sie sind schriftlich abzufassen, vom Vorsitzenden zu unterfertigen und bei sonstiger Nichtigkeit vorzulesen.“
  * § 310 Abs 1 Satz 3: „Sowohl dem Ankläger als auch dem Verteidiger ist eine Niederschrift der Fragen zu übergeben.“
  * § 310 Abs 2: „Nach Verlesung der Fragen ist ein Rücktritt des Anklägers von der Anklage nicht mehr zulässig.“
  * § 310 Abs 3 Satz 1: „Die Parteien sind berechtigt, eine Änderung oder Ergänzung der Fragen zu beantragen.“
  * § 310 Abs 3 Satz 2: „Über einen solchen Antrag entscheidet der Schwurgerichtshof; gibt er ihm statt, so müssen die Fragen von neuem schriftlich abgefaßt, vom Vorsitzenden unterfertigt und bei sonstiger Nichtigkeit nochmals vorgelesen werden.“
  * § 310 Abs 4: „Der Vorsitzende übergibt sodann mindestens zwei Ausfertigungen der Fragen den Geschworenen.“
* **§ 311 StPO:**
  * § 311 Abs 1: „Die Fragestellung an die Geschworenen entfällt, wenn der Schwurgerichtshof nach Anhörung der Parteien erkennt, daß der Angeklagte freizusprechen sei, weil einer der im § 259 Z. 1 und 2 erwähnten Fälle vorliegt oder die Verfolgung aus anderen Gründen des Prozeßrechtes ausgeschlossen ist.“
  * § 311 Abs 2: „Kann jedoch über diese Frage nicht entschieden werden, ohne einer den Geschworenen vorbehaltenen Feststellung entscheidender Tatsachen oder der rechtlichen Beurteilung der Tat durch die Geschworenen vorzugreifen, so ist vorerst der Wahrspruch der Geschworenen abzuwarten (§ 337).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 310: 17 Treffer, davon 10 gespeichert und gelesen (mehr als zehn, die übrigen sieben nicht gelesen); § 311: 6 Treffer, alle gelesen. Nicht abgefragt: VwGH und VfGH.
* **OGH RS0133673** (`ECLI:AT:OGH0002:2021:RS0133673`, 13Os68/21f; 14Os51/23s; 2023-06-27; zu § 310): »§ 310 Abs 1 erster Satz StPO ist dahin zu verstehen, dass der Schwurgerichtshof (§ 32 Abs 1 zweiter Satz StPO) über die an die Geschworenen zu richtenden Fragen Beschluss zu fassen hat.« Gerechnet in `feststellungDerFragen` (Lesart-Eingabe: Wortlaut oder Beschluss des Schwurgerichtshofs).
* **OGH RS0134386** (`ECLI:AT:OGH0002:2023:RS0134386`, 13Os14/23t; 2023-05-31; zu § 310): »Der von der Judikatur bei erheblichen rechtlichen Abweichungen des Urteils von der Anklage im schöffengerichtlichen Verfahren als vom Regelungsbereich des § 281 Abs 1 Z 8 StPO erfasst angesehene Schutzzweck einer § 262 StPO entsprechenden Information wird im geschworenengerichtlichen Verfahren durch die – in der Bedeutung des § 345 Abs 1 Z 4 StPO nichtigkeitsbewehrten – Bestimmungen über die Offenlegung der Fragen an die Geschworenen (§ 310 Abs 1 und 3 StPO) erreicht.« Gerechnet in `nichtigkeitWegenUnterbliebenerUebergabe` (die Offenlegung der Fragen an die Geschworenen nach Abs 1 und 3 ist nichtigkeitsbewehrt).
* **OGH RS0133694** (`ECLI:AT:OGH0002:2021:RS0133694`, 13Os48/21i; 15Os37/22p; 2022-07-27; zu § 310): »Daraus, dass sowohl eine Verletzung des § 340 Abs 2 StPO als auch eine solche des § 310 Abs 1 dritter Satz StPO mit Nichtigkeit bedroht ist, folgt, dass die Einhaltung einer dieser Normen nicht geeignet sein kann, die Verletzung der anderen auszugleichen. Vielmehr dienen beide Bestimmungen in Kombination dazu, den gesamten Entscheidungsvorgang von der Fragestellung an die Geschworenen bis zu deren Wahrspruch im Rahmen der Öffentlichkeit transparent und kontrollierbar zu gestalten.« Gerechnet in `nichtigkeitWegenUnterbliebenerUebergabe`: Die Einhaltung des § 340 Abs 2 gleicht eine unterbliebene Übergabe nicht aus, deshalb hat die Funktion keine Eingabe dafür.
* **OGH RS0100422** (`ECLI:AT:OGH0002:1976:RS0100422`, 13Os120/76; 12Os71/89; 15Os1/94; 15Os37/22p; 2022-07-27; zu § 310): »Die Verletzung der nach § 310 Abs 3 StPO vorgeschriebenen Verlesung ist nach § 345 Abs 3 StPO unbeachtlich, wenn den Geschwornen der gesamte Inhalt des Fragenschemas auch ohne nochmalige Verlesung im wesentlichen bekannt war (hier: die beantragten Ergänzungsfragen wurden nach Verlesung der Hauptfragen in der Hauptverhandlung präzisiert, besprochen und schließlich mit verkündetem Beschluß zugelassen).« Gerechnet in `nichtigkeitWegenUnterbliebenerNochmaligerVerlesung` (die Verletzung der Verlesung nach Abs 3 ist unbeachtlich, wenn der Inhalt des Fragenschemas im Wesentlichen bekannt war).
* **OGH RS0100417** (`ECLI:AT:OGH0002:1973:RS0100417`, 13Os115/73; 10Os3/87; 15Os80/03; 14Os103/06p; 14Os148/21b; 2022-03-29; zu § 310): »Erachtet der Staatsanwalt eine Frage für verfehlt, steht es ihm frei, deren Änderung (§ 310 StPO) zu beantragen und sich im Ablehnungsfalle die Nichtigkeitsbeschwerde vorzubehalten (§ 345 Abs 4 StPO). Hat er dies versäumt, so kann er die Fragestellung weder mit dem Nichtigkeitsgrund des § 345 Abs 1 Z 6 StPO noch indirekt, unter Umgehung des Nichtigkeitsausschlusses des § 345 Abs 4 StPO, mit dem Nichtigkeitsgrund des § 345 Abs 1 Z 9 StPO anfechten.« Gerechnet in `anfechtungDerFragestellung` (Staatsanwalt).
* **OGH RS0100406** (`ECLI:AT:OGH0002:1951:RS0100406`, 5Os324/51; 7Os81/60; 12Os127/63; 10Os124/64; 10Os10/67; 10Os143/68; 12Os19/70; 11Os143/70; 12Os59/73; 10Os28/77; 9Os179/81; 10Os38/84; 9Os118/84; 11Os109/19t; 12Os90/26s; 2026-09-15; zu § 310): »Die Fragestellung an die Geschwornen kann im Rahmen des Nichtigkeitsgrundes der Z 6 des § 345 StPO auch dann gerügt und bekämpft werden, wenn der Nichtigkeitswerber eine Abänderung oder Ergänzung der Fragen zu beantragen unterlassen hat. Voraussetzungen für die Stellung von Zusatzfragen (Notwehr - Notstand). Zum Begriff der Notwehr - Notstand.« Gerechnet in `anfechtungDerFragestellung` (erster Satz; der zweite Satz zu den Voraussetzungen von Zusatzfragen bei Notwehr und Notstand ist nicht übernommen, er gehört zu § 313).
* **OGH RS0089955** (`ECLI:AT:OGH0002:1975:RS0089955`, 12Os79/75; 11Os115/87; 14Os88/16x; 11Os78/22p; 2022-11-15; zu § 310): »Nach der Vorschrift des § 432 StPO hat im geschwornengerichtlichen Verfahren über die Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher gemäß dem § 21 Abs 1 StGB der Schwurgerichtshof gemeinsam mit den Geschworenen zu entscheiden, sodaß insoweit eine Fragestellung im Sinne der §§ 310 ff StPO nicht in Betracht kommt. Die vorbeugende Maßnahme gemäß dem Abs 2 des § 21 StGB bildet einen Teil des Ausspruchs über die Strafe und unterliegt daher gleichfalls der gemeinsamen - keine besondere Fragestellung an die Geschworenen voraussetzenden - Entscheidung des Schwurgerichtshofes und der Geschworenen.« Gerechnet in `besondereFragestellungErforderlich`.
* **OGH RS0133817** (`ECLI:AT:OGH0002:2021:RS0133817`, 11Os98/21b; 14Os11/22g; 14Os77/23i; 2023-09-06; zu § 310): »Werden bildliche Äußerungen in Fragestellung, Wahrspruch und Urteil nicht verschriftlicht, wird insoweit keine Feststellungsgrundlage geschaffen. Ihre Wiedergabe ausschließlich in Bildform scheidet als Subsumtionsbasis aus.« Gerechnet in `feststellungsgrundlageDurchBild`.
* **OGH RS0100398** (`ECLI:AT:OGH0002:1978:RS0100398`, 13Os131/78; 14Os118/21s; 2022-01-18; zu § 310): »Kein für den Beschwerdeführer nachteiliger Einfluß, wenn eine Frage nicht verlesen wurde, die ihn nicht betroffen hat.« Gerechnet in `nachteiligerEinflussDurchUnterlasseneVerlesung`.
* **OGH RS0135527** (`ECLI:AT:OGH0002:2025:RS0135527`, 13Os111/25k; 2025-10-15; zu § 310): »Gemäß § 312 Abs 1 StPO ist die Hauptfrage darauf gerichtet, ob der Angeklagte schuldig ist, die der Anklage zugrunde liegende strafbare Handlung begangen zu haben. Der Schwurgerichtshof (§ 310 Abs 1 erster Satz StPO) muss daher den in Rede stehenden Lebenssachverhalt so umschreiben, dass er allen Tatbestandselementen einer bestimmten strafbaren Handlung entspricht.« Gerechnet in `StPO.FragenArtenGeschworene` (Hauptfrage nach § 312 Abs 1).
* **OGH RS0100442** (`ECLI:AT:OGH0002:1970:RS0100442`, 9Os28/69; 15Os100/24f; 2024-11-13; zu § 311): »Ob ein prozeßrechtliches Verfolgungshindernis - hier: Verzicht auf Strafverfolgung - vorliegt, hat im geschwornengerichtlichen Verfahren der Schwurgerichtshof mit begründetem Erkenntnis zu entscheiden.« Gerechnet in `zustaendigFuerVerfolgungshindernis` (Verzicht auf Strafverfolgung).
* **OGH RS0100437** (`ECLI:AT:OGH0002:1987:RS0100437`, 13Os161/86; 1987-01-22; zu § 311): »Ob das Tatopfer eine (allenfalls erforderliche) Ermächtigung zur Strafverfolgung erteilt hat, ist keine von den Geschwornen zu lösende Tatfrage, sondern eine der Aktenlage zu entnehmende Notorietät betreffend einen "anderen Grund des Prozeßrechts" (siehe § 2 Abs 3 und 5 StPO) in der Bedeutung des § 311 Abs 1 StPO.« Gerechnet in `zustaendigFuerVerfolgungshindernis` (Ermächtigung zur Strafverfolgung).
* **OGH RS0100459** (`ECLI:AT:OGH0002:1953:RS0100459`, 5Os529/53; 1953-07-03; zu § 311): »Über die Frage der Anwendbarkeit von Amnestien hat immer nur der Schwurgerichtshof, niemals die Geschwornenbank zu entscheiden.« Gerechnet in `zustaendigFuerVerfolgungshindernis` (Amnestie).
* **OGH RS0132763** (`ECLI:AT:OGH0002:2019:RS0132763`, 11Os41/19t; 11Os45/20g; 11Os49/20w; 11Os111/21i; 15Os147/21p; 12Os82/23k; 15Os96/24t (15Os97/24i); 13Os82/25w; 11Os24/26b; 13Os14/26x; 14Os48/26d; 14Os55/26h; 12Os18/26b; 2026-08-05; zu § 311): »Das Vorliegen der - von Unrecht und Schuld unabhängigen - inländischen Gerichtsbarkeit ist eine objektive Bedingung der ‑ durch deren allfälliges Fehlen eingeschränkten - Strafbarkeit. Feststellungen zur inländischen Gerichtsbarkeit sind nur dann im (Schöffen-)Urteil zu treffen oder im Verfahren vor den Geschworenen nach § 313 StPO zu erfragen, wenn sich in der Hauptverhandlung Indizien für deren Fehlen ergeben haben. Die Anfechtung erfolgt im Schöffenverfahren über § 281 Abs 1 Z 9 lit a StPO, im Geschworenenverfahren allerdings über § 345 Abs 1 Z 6 StPO.« Gerechnet in `feststellungZurInlaendischenGerichtsbarkeit` (‚nur dann‘, wenn Indizien für das Fehlen vorliegen; der Rechtssatz verweist auf § 313).

Gelesen und nicht übernommen:
* RS0101423 (OGH, zu § 311): ‚Verletzung des Grundsatzes der Spezialität der Auslieferung.‘; der Rechtssatz nennt nur ein Stichwort und keine Voraussetzung oder Rechtsfolge.
* RS0121148 (OGH, zu § 311): Ob die Geschworenen aus einem Rechtsirrtum oder infolge tatsächlicher Annahmen den Strafausschließungsgrund im weiteren Sinn bejaht haben, ist nicht Gegenstand des Rechtsmittelverfahrens; das betrifft die Überprüfungskompetenz des Obersten Gerichtshofs im Rechtsmittelverfahren (§ 345, nicht in diesem Paket), eine Rechenregel ohne Eingabe wäre eine Konstante.

## Spannungen

### Fragen feststellen: der Vorsitzende nach dem Wortlaut, der Schwurgerichtshof durch Beschluss nach der Rechtsprechung
**Art:** Einschränkung

**Wortlaut:** § 310 Abs 1 Satz 1: „Nach Schluß des Beweisverfahrens stellt der Vorsitzende nach vorläufiger Beratung des Schwurgerichtshofes die an die Geschworenen zu richtenden Fragen fest.“ (NOR12036952)

**Rechtsprechung:** OGH RS0133673 (`ECLI:AT:OGH0002:2021:RS0133673`), zuletzt 2023-06-27: »§ 310 Abs 1 erster Satz StPO ist dahin zu verstehen, dass der Schwurgerichtshof (§ 32 Abs 1 zweiter Satz StPO) über die an die Geschworenen zu richtenden Fragen Beschluss zu fassen hat.«

**Modell:** Der Wortlaut nennt den Vorsitzenden, der Rechtssatz den Schwurgerichtshof. Das Modell nimmt die Lesart als Eingabe (`Lesart310`): `feststellungDerFragen .wortlaut true true .vorsitzender` besteht, `feststellungDerFragen .beschlussDesSchwurgerichtshofs true true .vorsitzender` ist ausgeschlossen.

### Nichtigkeit bei unterbliebener Verlesung nach § 310 Abs 3: Wortlaut gegen RS0100422
**Art:** Einschränkung

**Wortlaut:** § 310 Abs 3 Satz 2: „gibt er ihm statt, so müssen die Fragen von neuem schriftlich abgefaßt, vom Vorsitzenden unterfertigt und bei sonstiger Nichtigkeit nochmals vorgelesen werden.“ (NOR12036952)

**Rechtsprechung:** OGH RS0100422 (`ECLI:AT:OGH0002:1976:RS0100422`), zuletzt 2022-07-27: »Die Verletzung der nach § 310 Abs 3 StPO vorgeschriebenen Verlesung ist nach § 345 Abs 3 StPO unbeachtlich, wenn den Geschwornen der gesamte Inhalt des Fragenschemas auch ohne nochmalige Verlesung im wesentlichen bekannt war […].«

**Modell:** Der Wortlaut droht Nichtigkeit an, der Rechtssatz nimmt sie bei bekanntem Inhalt. Das Modell rechnet `nichtigkeitWegenUnterbliebenerNochmaligerVerlesung`: Ohne nochmalige Verlesung besteht die Nichtigkeit, außer der Inhalt war im Wesentlichen bekannt (`antraege_310_beispiele`).

### Nichtigkeit bei unterbliebener Übergabe der Niederschrift der Fragen
**Art:** Ergänzung

**Wortlaut:** § 310 Abs 1 Satz 3: „Sowohl dem Ankläger als auch dem Verteidiger ist eine Niederschrift der Fragen zu übergeben.“ (NOR12036952)

**Rechtsprechung:** OGH RS0134386 (`ECLI:AT:OGH0002:2023:RS0134386`), 2023-05-31: »[…] durch die – in der Bedeutung des § 345 Abs 1 Z 4 StPO nichtigkeitsbewehrten – Bestimmungen über die Offenlegung der Fragen an die Geschworenen (§ 310 Abs 1 und 3 StPO) erreicht.« Dazu OGH RS0133694 (`ECLI:AT:OGH0002:2021:RS0133694`), zuletzt 2022-07-27: »Daraus, dass sowohl eine Verletzung des § 340 Abs 2 StPO als auch eine solche des § 310 Abs 1 dritter Satz StPO mit Nichtigkeit bedroht ist, folgt, dass die Einhaltung einer dieser Normen nicht geeignet sein kann, die Verletzung der anderen auszugleichen.«

**Modell:** Der Satz selbst nennt keine Rechtsfolge; nach den Rechtssätzen ist die unterbliebene Übergabe nichtigkeitsbewehrt, unabhängig von der Einhaltung des § 340 Abs 2. Das Modell rechnet `nichtigkeitWegenUnterbliebenerUebergabe` ohne Eingabe für § 340 Abs 2 (`fragen_310_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nichtigkeitswerber‘ (RS0100406) und der Staatsanwalt (RS0100417):** RS0100406 sagt allgemein, die Fragestellung könne auch gerügt werden, wenn der Nichtigkeitswerber keine Änderung oder Ergänzung beantragt hat. RS0100417 verneint das für den Staatsanwalt, der den Antrag und den Vorbehalt der Nichtigkeitsbeschwerde (§ 345 Abs 4) versäumt hat. Das Modell trennt nach dem Anfechtenden; ob RS0100406 auch für den Staatsanwalt gilt, ist nicht geprüft (das Rechtsmittelverfahren steht nicht in diesem Paket).
* **‚Parteien‘ (§ 310 Abs 3 Satz 1):** Wer Partei im Sinn des Satzes ist, nennt der Text nicht; das Modell rechnet die Staatsanwaltschaft und den Angeklagten (RS0100417 für den Staatsanwalt); für andere Beteiligte ist die Parteieigenschaft eine Eingabe.
* **‚mindestens zwei Ausfertigungen‘ (§ 310 Abs 4):** Weniger als zwei Ausfertigungen verletzen die Vorschrift; das Modell gibt dann an, dass die Pflicht nicht erfüllt ist. Eine Rechtsfolge der Verletzung nennt der Text nicht.

## Befunde

* **Feststellung der Fragen (`fragen_310_beispiele`):** Je nach Lesart stellt der Vorsitzende (Wortlaut) oder der Schwurgerichtshof durch Beschluss (RS0133673) die Fragen fest; ohne Verlesung und ohne Übergabe der Niederschrift tritt Nichtigkeit ein; die nochmalige Verlesung bleibt unbeachtlich, wenn der Inhalt bekannt war.
* **Rücktritt, Anträge, Ausfertigungen (`antraege_310_beispiele`):** Nach der Verlesung ist der Rücktritt des Anklägers ausgeschlossen; der Schwurgerichtshof entscheidet über Anträge; mindestens zwei Ausfertigungen.
* **Entfall der Fragestellung (`entfall_311_beispiele`):** Der Freispruch aus einem Grund des § 259 Z 1 oder 2 oder aus anderen prozessrechtlichen Gründen lässt die Fragestellung nach Anhörung der Parteien entfallen, außer die Entscheidung würde dem Wahrspruch vorgreifen; über das Verfolgungshindernis entscheidet nie die Geschworenenbank.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Der Rücktrittszeitpunkt des § 259 Z 2 wird unverändert aus dem Modul zu § 259 übernommen; ob der Zeitpunkt ‚ehe das Schöffengericht sich zur Schöpfung des Urteiles zurückzieht‘ im Geschworenenverfahren dem Rückzug des Schwurgerichtshofs entspricht, ist nicht geprüft.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 38 Mutanten, 34 gültig, 33 getötet, 1 überlebt, 4 ungültig. Der Überlebende vertauscht in `freispruchGrundOhneFragen` die ersten beiden Argumente von `StPO.BeweiswuerdigungFreispruch.freispruchDurchUrteil`, das in den drei Gründen symmetrisch ist (gleichwertig); `freispruchGrundOhneFragen` hat damit keinen Killer des Werkzeugs, die Verdrahtung von Z 1, Z 2 und dem anderen Grund ist durch die Beispiele in `entfall_311_beispiele` belegt (jeder Grund einzeln, Z 2 mit zwei Zeitpunkten). Definitionen ohne gültigen Mutanten: `niederschriftZuUebergeben`, `antragsrecht`, `besondereFragestellungErforderlich`, `wahrspruchAbzuwarten`, `zustaendigFuerVerfolgungshindernis`, `feststellungZurInlaendischenGerichtsbarkeit`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 310, 311 StPO, OGH RS0133673, RS0134386, RS0133694, RS0100422, RS0100417, RS0100406, RS0089955, RS0133817, RS0100398, RS0100442, RS0100437, RS0100459, RS0132763 | `fragen_310_beispiele`, `antraege_310_beispiele`, `entfall_311_beispiele`

namespace AustrianLawLean.StPO.FragenFestsetzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StPO.BeweiswuerdigungFreispruch (freispruchNachZ1 freispruchNachZ2 freispruchDurchUrteil Ruecktrittszeitpunkt)

/-! ## § 310: Feststellung, Form und Übergabe der Fragen -/

/-- Wie § 310 Abs 1 Satz 1 gelesen wird: nach dem Wortlaut (der Vorsitzende stellt die Fragen fest) oder nach RS0133673 (der Schwurgerichtshof fasst darüber Beschluss). -/
inductive Lesart310 where
  | wortlaut
  | beschlussDesSchwurgerichtshofs
  deriving DecidableEq, Repr

/-- Das Organ, das über die Fragen oder einen Antrag entscheidet. -/
inductive FragenOrgan where
  | vorsitzender
  | schwurgerichtshof
  | geschworenenbank
  deriving DecidableEq, Repr

/-- § 310 Abs 1 Satz 1: Nach Schluss des Beweisverfahrens stellt der Vorsitzende nach vorläufiger Beratung des Schwurgerichtshofs die an die Geschworenen zu richtenden Fragen fest. Nach dem Wortlaut besteht die Befugnis für den Vorsitzenden; ob der Schwurgerichtshof allein oder die Geschworenenbank sie ausüben könnte, sagt der Text nicht (`nichtGeregelt`). Nach RS0133673 hat der Schwurgerichtshof darüber Beschluss zu fassen (`besteht`); der Vorsitzende allein genügt dann nicht (`ausgeschlossen`), über die Geschworenenbank sagt der Rechtssatz nichts (`nichtGeregelt`). Die Voraussetzung ‚nach Schluss des Beweisverfahrens und nach vorläufiger Beratung‘ ist Eingabe: Ist sie nicht erfüllt, sagt der Satz nichts (`nichtGeregelt`).
    * @key p310/abs1/satz1 -/
def feststellungDerFragen (l : Lesart310) (beweisverfahrenGeschlossen vorlaeufigeBeratungErfolgt : Bool) (o : FragenOrgan) : Ausgang :=
  if beweisverfahrenGeschlossen && vorlaeufigeBeratungErfolgt then
    match l, o with
    | .wortlaut, .vorsitzender => .besteht
    | .beschlussDesSchwurgerichtshofs, .schwurgerichtshof => .besteht
    | .beschlussDesSchwurgerichtshofs, .vorsitzender => .ausgeschlossen
    | _, _ => .nichtGeregelt
  else .nichtGeregelt

/-- § 310 Abs 1 Satz 2, Formvorschriften: Die Fragen sind schriftlich abzufassen, vom Vorsitzenden zu unterfertigen und vorzulesen: Sind alle drei Pflichten erfüllt, ist die Vorschrift erfüllt (`besteht`), sonst nicht (`ausgeschlossen`); die angedrohte Nichtigkeit knüpft nur an die Verlesung an (`nichtigkeitWegenUnterbliebenerVerlesung`).
    * @key p310/abs1/satz2 -/
def fragenFormErfuellt (schriftlichAbgefasst vomVorsitzendenUnterfertigt vorgelesen : Bool) : Ausgang :=
  if schriftlichAbgefasst && vomVorsitzendenUnterfertigt && vorgelesen then .besteht else .ausgeschlossen

/-- § 310 Abs 1 Satz 2, ‚bei sonstiger Nichtigkeit vorzulesen‘: Wurden die Fragen nicht vorgelesen, tritt die angedrohte Nichtigkeit ein (`besteht`); wurden sie vorgelesen, sagt der Text nichts (`nichtGeregelt`, kein Umkehrschluss).
    * @key p310/abs1/satz2 -/
def nichtigkeitWegenUnterbliebenerVerlesung (fragenVorgelesen : Bool) : Ausgang :=
  if fragenVorgelesen then .nichtGeregelt else .besteht

/-- § 310 Abs 1 Satz 3 (mit RS0134386): Sowohl dem Ankläger als auch dem Verteidiger ist eine Niederschrift der Fragen zu übergeben. Die Übergabe ist an den Staatsanwalt, den Privatankläger, den Subsidiarankläger (Ankläger) und den Verteidiger vorgeschrieben (`besteht`); für andere Rollen sagt der Satz nichts (`nichtGeregelt`).
    * @key p310/abs1/satz3 -/
def niederschriftZuUebergeben (r : Rolle) : Ausgang :=
  match r with
  | .staatsanwaltschaft | .privatanklaeger | .subsidiaranklaeger | .verteidiger => .besteht
  | _ => .nichtGeregelt

/-- Rechtsprechung (RS0134386, RS0133694) zu § 310 Abs 1 Satz 3: Die Offenlegung der Fragen an die Geschworenen nach Abs 1 und 3 ist nichtigkeitsbewehrt (§ 345 Abs 1 Z 4); die Einhaltung des § 340 Abs 2 kann die Verletzung des § 310 Abs 1 Satz 3 nicht ausgleichen, beide Bestimmungen dienen in Kombination der Transparenz und Kontrollierbarkeit des Entscheidungsvorgangs. Ist die Niederschrift nicht übergeben worden, tritt die Nichtigkeit ein (`besteht`), unabhängig davon, ob § 340 Abs 2 eingehalten wurde; wurde sie übergeben, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 310. -/
def nichtigkeitWegenUnterbliebenerUebergabe (niederschriftUebergeben : Bool) : Ausgang :=
  if niederschriftUebergeben then .nichtGeregelt else .besteht

/-- § 310 Abs 2: Nach Verlesung der Fragen ist ein Rücktritt des Anklägers von der Anklage nicht mehr zulässig: Nach der Verlesung ist der Rücktritt ausgeschlossen (`ausgeschlossen`); vor der Verlesung sagt der Satz nichts (`nichtGeregelt`; dann gilt § 259 Z 2).
    * @key p310/abs2 -/
def ruecktrittVonDerAnklage (fragenVorgelesen : Bool) : Ausgang :=
  if fragenVorgelesen then .ausgeschlossen else .nichtGeregelt

/-- § 310 Abs 3 Satz 1: Die Parteien sind berechtigt, eine Änderung oder Ergänzung der Fragen zu beantragen. Das Recht besteht für die Staatsanwaltschaft und den Angeklagten (`besteht`); für andere Beteiligte hängt es davon ab, ob sie Partei im Sinn des Satzes sind (Eingabe; ‚nein‘ sagt nichts, `nichtGeregelt`).
    * @key p310/abs3/satz1 -/
def antragsrecht (r : Rolle) (parteiImSinnDesParagraph310 : Wertung) : Ausgang :=
  match r with
  | .staatsanwaltschaft | .angeklagter => .besteht
  | _ => vonWertungHinreichend parteiImSinnDesParagraph310

/-- § 310 Abs 3 Satz 2, erster Teil: Über einen solchen Antrag entscheidet der Schwurgerichtshof (`besteht`); ob der Vorsitzende allein oder die Geschworenenbank entscheiden könnten, sagt der Text nicht (`nichtGeregelt`).
    * @key p310/abs3/satz2 -/
def entscheidungUeberAntrag (o : FragenOrgan) : Ausgang :=
  if o = .schwurgerichtshof then .besteht else .nichtGeregelt

/-- § 310 Abs 3 Satz 2, zweiter Teil: Gibt der Schwurgerichtshof dem Antrag statt, so müssen die Fragen von neuem schriftlich abgefasst, vom Vorsitzenden unterfertigt und bei sonstiger Nichtigkeit nochmals vorgelesen werden: Bei Stattgabe besteht die Pflicht zur Neufassung (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p310/abs3/satz2 -/
def neufassungBeiStattgabe (antragStattgegeben : Bool) : Ausgang :=
  if antragStattgegeben then .besteht else .nichtGeregelt

/-- § 310 Abs 3 Satz 2, ‚bei sonstiger Nichtigkeit nochmals vorgelesen‘, mit RS0100422: Die Verletzung der nach Abs 3 vorgeschriebenen Verlesung ist nach § 345 Abs 3 unbeachtlich, wenn den Geschworenen der gesamte Inhalt des Fragenschemas auch ohne nochmalige Verlesung im Wesentlichen bekannt war. Bei Stattgabe und unterbliebener nochmaliger Verlesung tritt die Nichtigkeit ein (`besteht`), außer der Inhalt war im Wesentlichen bekannt (`ausgeschlossen`); bei offener Kenntnis `offen`; ohne Stattgabe oder bei erfolgter Verlesung sagt der Satz nichts (`nichtGeregelt`).
    * @key p310/abs3/satz2
    * Rechtsprechung zu § 310. -/
def nichtigkeitWegenUnterbliebenerNochmaligerVerlesung (antragStattgegeben nochmalsVorgelesen : Bool) (inhaltImWesentlichenBekannt : Wertung) : Ausgang :=
  if antragStattgegeben && !nochmalsVorgelesen then
    match inhaltImWesentlichenBekannt with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen
  else .nichtGeregelt

/-- § 310 Abs 4: Der Vorsitzende übergibt sodann mindestens zwei Ausfertigungen der Fragen den Geschworenen: Bei mindestens zwei Ausfertigungen ist die Vorschrift erfüllt (`besteht`), bei weniger ist die Pflicht nicht erfüllt (`ausgeschlossen`).
    * @key p310/abs4 -/
def ausfertigungenFuerGeschworene (anzahl : Nat) : Ausgang :=
  if 2 ≤ anzahl then .besteht else .ausgeschlossen

/-- Wer die Fragestellung anficht (RS0100406, RS0100417). -/
inductive FragenAnfechtender where
  | staatsanwalt
  | angeklagter
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100406, RS0100417) zu § 310: Die Fragestellung kann im Rahmen des Nichtigkeitsgrundes der Z 6 des § 345 auch dann gerügt werden, wenn der Nichtigkeitswerber eine Änderung oder Ergänzung der Fragen zu beantragen unterlassen hat (RS0100406, hier für den Angeklagten); der Staatsanwalt, der die Änderung zu beantragen und sich im Ablehnungsfall die Nichtigkeitsbeschwerde vorzubehalten (§ 345 Abs 4) versäumt hat, kann die Fragestellung weder mit der Z 6 noch mit der Z 9 anfechten (RS0100417). Der Angeklagte kann rügen (`besteht`); der Staatsanwalt, der Antrag oder Vorbehalt versäumt hat, kann nicht anfechten (`ausgeschlossen`); hat er beides getan, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 310. -/
def anfechtungDerFragestellung (a : FragenAnfechtender) (antragOderVorbehaltVersaeumt : Bool) : Ausgang :=
  match a with
  | .angeklagter => .besteht
  | .staatsanwalt => if antragOderVorbehaltVersaeumt then .ausgeschlossen else .nichtGeregelt

/-- Wofür die Geschworenen eine Maßnahme betrifft (RS0089955). -/
inductive MassnahmeGegenstand where
  | unterbringungParagraph21Abs1
  | vorbeugendeMassnahmeParagraph21Abs2
  | sonstiges
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0089955) zu § 310: Über die Unterbringung in einer Anstalt für geistig abnorme Rechtsbrecher nach § 21 Abs 1 StGB entscheidet im geschworenengerichtlichen Verfahren der Schwurgerichtshof gemeinsam mit den Geschworenen (§ 432), sodass eine Fragestellung nach §§ 310 ff nicht in Betracht kommt; die vorbeugende Maßnahme nach § 21 Abs 2 StGB ist Teil des Ausspruchs über die Strafe und unterliegt der gemeinsamen Entscheidung ohne besondere Fragestellung. Für beide ist eine besondere Fragestellung nicht erforderlich (`ausgeschlossen`); für anderes sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 310. -/
def besondereFragestellungErforderlich : MassnahmeGegenstand → Ausgang
  | .unterbringungParagraph21Abs1 | .vorbeugendeMassnahmeParagraph21Abs2 => .ausgeschlossen
  | .sonstiges => .nichtGeregelt

/-- Rechtsprechung (RS0133817) zu § 310: Werden bildliche Äußerungen in Fragestellung, Wahrspruch und Urteil nicht verschriftlicht, wird insoweit keine Feststellungsgrundlage geschaffen; die Wiedergabe ausschließlich in Bildform scheidet als Subsumtionsbasis aus. Bei Wiedergabe nur in Bildform ist keine Feststellungsgrundlage geschaffen (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 310. -/
def feststellungsgrundlageDurchBild (nurInBildformWiedergegeben : Bool) : Ausgang :=
  if nurInBildformWiedergegeben then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0100398) zu § 310: Kein für den Beschwerdeführer nachteiliger Einfluss, wenn eine Frage nicht verlesen wurde, die ihn nicht betroffen hat: Betraf die nicht verlesene Frage den Beschwerdeführer nicht, besteht kein nachteiliger Einfluss (`ausgeschlossen`); betraf sie ihn, sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 310. -/
def nachteiligerEinflussDurchUnterlasseneVerlesung (frageBetrafBeschwerdefuehrer : Bool) : Ausgang :=
  if frageBetrafBeschwerdefuehrer then .nichtGeregelt else .ausgeschlossen

/-- Beispiele zu § 310 Abs 1: Lesarten, Nichtigkeit bei unterbliebener Verlesung und Übergabe, Rechtssätze zur Bildform, zur Unterbringung und zur nicht verlesenen Frage. -/
theorem fragen_310_beispiele :
    feststellungDerFragen .wortlaut true true .vorsitzender = .besteht ∧
    feststellungDerFragen .wortlaut true true .schwurgerichtshof = .nichtGeregelt ∧
    feststellungDerFragen .beschlussDesSchwurgerichtshofs true true .schwurgerichtshof = .besteht ∧
    feststellungDerFragen .beschlussDesSchwurgerichtshofs true true .vorsitzender = .ausgeschlossen ∧
    feststellungDerFragen .beschlussDesSchwurgerichtshofs true true .geschworenenbank = .nichtGeregelt ∧
    feststellungDerFragen .wortlaut false true .vorsitzender = .nichtGeregelt ∧
    feststellungDerFragen .wortlaut true false .vorsitzender = .nichtGeregelt ∧
    fragenFormErfuellt true true true = .besteht ∧ fragenFormErfuellt false true true = .ausgeschlossen ∧
    fragenFormErfuellt true false true = .ausgeschlossen ∧ fragenFormErfuellt true true false = .ausgeschlossen ∧
    nichtigkeitWegenUnterbliebenerVerlesung false = .besteht ∧ nichtigkeitWegenUnterbliebenerVerlesung true = .nichtGeregelt ∧
    niederschriftZuUebergeben .staatsanwaltschaft = .besteht ∧ niederschriftZuUebergeben .verteidiger = .besteht ∧
    niederschriftZuUebergeben .privatanklaeger = .besteht ∧ niederschriftZuUebergeben .subsidiaranklaeger = .besteht ∧
    niederschriftZuUebergeben .zeuge = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerUebergabe false = .besteht ∧ nichtigkeitWegenUnterbliebenerUebergabe true = .nichtGeregelt ∧
    anfechtungDerFragestellung .angeklagter true = .besteht ∧ anfechtungDerFragestellung .angeklagter false = .besteht ∧
    anfechtungDerFragestellung .staatsanwalt true = .ausgeschlossen ∧ anfechtungDerFragestellung .staatsanwalt false = .nichtGeregelt ∧
    besondereFragestellungErforderlich .unterbringungParagraph21Abs1 = .ausgeschlossen ∧
    besondereFragestellungErforderlich .vorbeugendeMassnahmeParagraph21Abs2 = .ausgeschlossen ∧
    besondereFragestellungErforderlich .sonstiges = .nichtGeregelt ∧
    feststellungsgrundlageDurchBild true = .ausgeschlossen ∧ feststellungsgrundlageDurchBild false = .nichtGeregelt ∧
    nachteiligerEinflussDurchUnterlasseneVerlesung false = .ausgeschlossen ∧ nachteiligerEinflussDurchUnterlasseneVerlesung true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 310 Abs 2 bis 4: Kein Rücktritt nach der Verlesung, Antragsrecht, Entscheidung durch den Schwurgerichtshof, Neufassung bei Stattgabe samt Nichtigkeit (mit der Ausnahme bekannten Inhalts), Zahl der Ausfertigungen (Grenzfall 1 und 2). -/
theorem antraege_310_beispiele :
    ruecktrittVonDerAnklage true = .ausgeschlossen ∧ ruecktrittVonDerAnklage false = .nichtGeregelt ∧
    antragsrecht .staatsanwaltschaft .nein = .besteht ∧ antragsrecht .angeklagter .nein = .besteht ∧
    antragsrecht .privatbeteiligter .ja = .besteht ∧ antragsrecht .privatbeteiligter .nein = .nichtGeregelt ∧
    antragsrecht .privatbeteiligter .offen = .offen ∧
    entscheidungUeberAntrag .schwurgerichtshof = .besteht ∧ entscheidungUeberAntrag .vorsitzender = .nichtGeregelt ∧
    entscheidungUeberAntrag .geschworenenbank = .nichtGeregelt ∧
    neufassungBeiStattgabe true = .besteht ∧ neufassungBeiStattgabe false = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerNochmaligerVerlesung true false .nein = .besteht ∧
    nichtigkeitWegenUnterbliebenerNochmaligerVerlesung true false .ja = .ausgeschlossen ∧
    nichtigkeitWegenUnterbliebenerNochmaligerVerlesung true false .offen = .offen ∧
    nichtigkeitWegenUnterbliebenerNochmaligerVerlesung true true .nein = .nichtGeregelt ∧
    nichtigkeitWegenUnterbliebenerNochmaligerVerlesung false false .nein = .nichtGeregelt ∧
    ausfertigungenFuerGeschworene 0 = .ausgeschlossen ∧ ausfertigungenFuerGeschworene 1 = .ausgeschlossen ∧
    ausfertigungenFuerGeschworene 2 = .besteht ∧ ausfertigungenFuerGeschworene 3 = .besteht := by
  decide

/-! ## § 311: Entfall der Fragestellung -/

/-- § 311 Abs 1, Grund des Freispruchs (Brücke zu § 259 Z 1 und 2, `StPO.BeweiswuerdigungFreispruch`): Der Freispruch ist geboten, weil einer der im § 259 Z 1 und 2 erwähnten Fälle vorliegt oder die Verfolgung aus anderen Gründen des Prozessrechts ausgeschlossen ist. Die drei Gründe werden wie in § 259 verknüpft (jeder genügt): Z 1 über `freispruchNachZ1`, Z 2 über `freispruchNachZ2` mit dem Zeitpunkt des Rücktritts, der andere Grund als hinreichende Bedingung (‚ausgeschlossen aus anderen Gründen des Prozessrechts‘).
    * @key p311/abs1 -/
def freispruchGrundOhneFragen (ohneAntragEingeleitet gegenDenWillenFortgesetzt : Wertung) (zeitpunkt : Ruecktrittszeitpunkt) (ruecktritt : Ausgang)
    (verfolgungAusAnderenProzessrechtsgruendenAusgeschlossen : Wertung) : Ausgang :=
  freispruchDurchUrteil (freispruchNachZ1 ohneAntragEingeleitet gegenDenWillenFortgesetzt) (freispruchNachZ2 zeitpunkt ruecktritt)
    (vonWertungHinreichend verfolgungAusAnderenProzessrechtsgruendenAusgeschlossen)

/-- § 311 Abs 2: Kann jedoch über diese Frage nicht entschieden werden, ohne einer den Geschworenen vorbehaltenen Feststellung entscheidender Tatsachen oder der rechtlichen Beurteilung der Tat durch die Geschworenen vorzugreifen, so ist vorerst der Wahrspruch der Geschworenen abzuwarten (§ 337): Greift die Entscheidung vor, ist der Wahrspruch abzuwarten (`besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p311/abs2 -/
def wahrspruchAbzuwarten (entscheidungGriffeVor : Wertung) : Ausgang :=
  vonWertungHinreichend entscheidungGriffeVor

/-- § 311 Abs 1 mit Abs 2: Die Fragestellung entfällt, wenn der Schwurgerichtshof nach Anhörung der Parteien erkennt, dass der Angeklagte aus einem dieser Gründe freizusprechen ist (hinreichende Bedingung: `besteht`); das gilt nicht, wenn die Entscheidung dem Wahrspruch vorgreifen würde (Abs 2: vorerst ist der Wahrspruch abzuwarten, `ausgeschlossen`), bei offenem Vorgriff `offen`. Ohne Anhörung der Parteien oder ohne solchen Grund sagt der Text nichts (`nichtGeregelt`).
    * @key p311/abs1
    * @key p311/abs2 -/
def fragestellungEntfaellt (parteienAngehoert : Bool) (grund : Ausgang) (entscheidungGriffeVor : Wertung) : Ausgang :=
  if parteienAngehoert then
    match grund, wahrspruchAbzuwarten entscheidungGriffeVor with
    | .besteht, .besteht => .ausgeschlossen
    | .besteht, .offen => .offen
    | .besteht, _ => .besteht
    | .offen, _ => .offen
    | _, _ => .nichtGeregelt
  else .nichtGeregelt

/-- Rechtsprechung (RS0100442, RS0100437, RS0100459) zu § 311: Ob ein prozessrechtliches Verfolgungshindernis (Verzicht auf Strafverfolgung) vorliegt, hat im geschworenengerichtlichen Verfahren der Schwurgerichtshof mit begründetem Erkenntnis zu entscheiden; ob das Tatopfer eine erforderliche Ermächtigung zur Strafverfolgung erteilt hat, ist keine von den Geschworenen zu lösende Tatfrage, sondern ein anderer Grund des Prozessrechts im Sinn des § 311 Abs 1; über die Anwendbarkeit von Amnestien hat immer nur der Schwurgerichtshof, niemals die Geschworenenbank zu entscheiden. Der Schwurgerichtshof entscheidet (`besteht`), die Geschworenenbank nicht (`ausgeschlossen`); der Vorsitzende allein sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 311. -/
def zustaendigFuerVerfolgungshindernis : FragenOrgan → Ausgang
  | .schwurgerichtshof => .besteht
  | .geschworenenbank => .ausgeschlossen
  | .vorsitzender => .nichtGeregelt

/-- Rechtsprechung (RS0132763) zu § 311: Feststellungen zur inländischen Gerichtsbarkeit (objektive Bedingung der Strafbarkeit) sind nur dann im (Schöffen-)Urteil zu treffen oder im Verfahren vor den Geschworenen nach § 313 zu erfragen, wenn sich in der Hauptverhandlung Indizien für deren Fehlen ergeben haben (notwendige Bedingung, ‚nur dann‘): Ohne Indizien sind sie nicht zu erfragen (`ausgeschlossen`); mit Indizien folgt daraus allein nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 311. -/
def feststellungZurInlaendischenGerichtsbarkeit (indizienFuerFehlenDerGerichtsbarkeit : Wertung) : Ausgang :=
  vonWertungNotwendig indizienFuerFehlenDerGerichtsbarkeit

/-- Beispiele zu § 311: Die Fragestellung entfällt bei einem Freispruchsgrund nach Anhörung, nicht bei Vorgriff auf den Wahrspruch; die Grenzfälle der Verknüpfung; die Zuständigkeit für Verfolgungshindernisse; die Gerichtsbarkeit. -/
theorem entfall_311_beispiele :
    freispruchGrundOhneFragen .ja .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .nein = .besteht ∧
    freispruchGrundOhneFragen .nein .nein .nachEroeffnungVorRueckzugZurBeratung .besteht .nein = .besteht ∧
    freispruchGrundOhneFragen .nein .nein .nachRueckzugZurBeratung .besteht .nein = .nichtGeregelt ∧
    freispruchGrundOhneFragen .nein .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .ja = .besteht ∧
    freispruchGrundOhneFragen .nein .nein .vorEroeffnungDerHauptverhandlung .nichtGeregelt .offen = .offen ∧
    wahrspruchAbzuwarten .ja = .besteht ∧ wahrspruchAbzuwarten .nein = .nichtGeregelt ∧ wahrspruchAbzuwarten .offen = .offen ∧
    fragestellungEntfaellt true .besteht .nein = .besteht ∧ fragestellungEntfaellt true .besteht .ja = .ausgeschlossen ∧
    fragestellungEntfaellt true .besteht .offen = .offen ∧ fragestellungEntfaellt true .offen .nein = .offen ∧
    fragestellungEntfaellt true .nichtGeregelt .nein = .nichtGeregelt ∧ fragestellungEntfaellt false .besteht .nein = .nichtGeregelt ∧
    zustaendigFuerVerfolgungshindernis .schwurgerichtshof = .besteht ∧
    zustaendigFuerVerfolgungshindernis .geschworenenbank = .ausgeschlossen ∧
    zustaendigFuerVerfolgungshindernis .vorsitzender = .nichtGeregelt ∧
    feststellungZurInlaendischenGerichtsbarkeit .nein = .ausgeschlossen ∧ feststellungZurInlaendischenGerichtsbarkeit .ja = .nichtGeregelt ∧
    feststellungZurInlaendischenGerichtsbarkeit .offen = .offen := by
  decide

end AustrianLawLean.StPO.FragenFestsetzung

import AustrianLawLean.StPO.Beendigung
import AustrianLawLean.StPO.Beschluesse
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Nichtigkeitsgruende
import AustrianLawLean.StPO.RechtsmittelBerechtigte
import AustrianLawLean.StPO.Rechtsmittelgerichte

/-!
# Ausführung und Zurückweisung der Nichtigkeitsbeschwerde (§§ 285, 285a, 285b, 285j StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 285 (`NOR40124606`), § 285a (`NOR40093276`), § 285b (`NOR40093277`), § 285j (`NOR40166312`).

Das Modul rechnet **die Fristen und Voraussetzungen der Ausführung der Nichtigkeitsbeschwerde** (§ 285: vier Wochen, Verlängerung bei extremem Umfang des Verfahrens samt Hemmung, Gegenausführung), **die Zurückweisung durch das Landesgericht** (§ 285a: zu spät oder von Nichtberechtigtem oder Verzichtendem, Nichtigkeitsgrund nicht deutlich und bestimmt bezeichnet, Form), **den Beschluss und die Beschwerde dagegen** (§ 285b) und **die Verständigung des Verfassungsgerichtshofes** (§ 285j). Brücken (gerechnete Ergebnisse fremder Module): die Ausführungsfrist ist durch einen Satz mit `Beendigung.ausfuehrungsfristEnde` verbunden (`ausfuehrung_nie_frueher_als_beendigung`), die Anmeldefrist rechnet über `Beendigung.anmeldefristTage` (drei Tage) und `Fristberechnung84.tagesfristRechtzeitig`, die Beschwerdefrist des § 285b Abs 2 über `Beschluesse.beschwerdefristEnde`, der Katalog der Gründe über `Nichtigkeitsgruende.grundImKatalog` und das Recht zur Beschwerde über `RechtsmittelBerechtigte.zumNachteilBerechtigt`.

Zitate:
* **§ 285 StPO:**
  * § 285 Abs 1 Satz 1: „Der Beschwerdeführer hat das Recht, binnen vier Wochen nach der Anmeldung der Nichtigkeitsbeschwerde, wenn ihm eine Urteilsabschrift aber erst nach der Anmeldung des Rechtsmittels zugestellt wurde, binnen vier Wochen nach der Zustellung eine Ausführung seiner Beschwerdegründe beim Gericht in zweifacher Ausfertigung zu überreichen.“
  * § 285 Abs 1 Satz 2: „Er muss entweder in dieser Schrift oder bei Anmeldung seiner Beschwerde die Nichtigkeitsgründe einzeln und bestimmt bezeichnen, widrigens auf seine Beschwerde vom Obersten Gerichtshofe keine Rücksicht zu nehmen ist.“
  * § 285 Abs 2: „Im Falle extremen Umfangs des Verfahrens hat das Landesgericht die in Abs. 1 genannte Frist auf Antrag des Beschwerdeführers um den Zeitraum zu verlängern, der – insbesondere im Hinblick auf eine ganz außergewöhnliche Dauer der Hauptverhandlung, einen solchen Umfang des Hauptverhandlungsprotokolls, des übrigen Akteninhalts und der Urteilsausfertigung – erforderlich ist, um eine ausreichende Vorbereitung der Verteidigung (Art. 6 Abs. 3 lit. b der Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, und Art. 2 des 7. Zusatzprotokolls, BGBl. Nr. 628/1988) oder der Verfolgung der Anklage zu gewährleisten.“
  * § 285 Abs 3 Satz 1: „Ein Antrag nach Abs. 2 ist beim Landesgericht innerhalb der zur Ausführung der Beschwerde ansonsten zur Verfügung stehenden Frist schriftlich einzubringen.“
  * § 285 Abs 3 Satz 2: „Über den Antrag entscheidet der Vorsitzende nach Maßgabe der in Abs. 2 genannten Kriterien und unter Bedachtnahme auf das Erfordernis einer angemessenen Dauer des Verfahrens (Art. 6 Abs. 1 der Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958); gegen seinen Beschluss steht eine Beschwerde nicht zu.“
  * § 285 Abs 3 Satz 3: „Die Zeit von der Antragstellung bis zur Bekanntmachung des Beschlusses wird in die Frist zur Ausführung der Gründe der Nichtigkeitsbeschwerde nicht eingerechnet; diese beginnt jedenfalls nicht zu laufen, ehe der Beschluss über den Antrag bekannt gemacht ist.“
  * § 285 Abs 4 Satz 1: „Hat der Beschwerdeführer eine Beschwerdeschrift eingebracht, so ist sie seinem Gegner mit der Belehrung zuzustellen, dass er binnen vier Wochen seine Gegenausführung überreichen könne.“
  * § 285 Abs 4 Satz 2: „Diese Frist kann unter sinngemäßer Anwendung der Abs. 2 und 3 verlängert werden.“
  * § 285 Abs 5 Satz 1: „Die Gegenausführung ist dem Beschwerdeführer zuzustellen.“
  * § 285 Abs 5 Satz 2: „Danach sind alle Akten an den Obersten Gerichtshof zu senden, der darüber zu entscheiden hat.“

* **§ 285a StPO:**
  * § 285a Satz 1: „Das Landesgericht, bei dem eine gegen ein Endurteil gerichtete Nichtigkeitsbeschwerde angemeldet wird, hat diese zurückzuweisen:“
  * § 285a Z 1: „wenn sie zu spät angemeldet oder wenn sie von einer Person eingebracht wurde, der die Nichtigkeitsbeschwerde nicht zukommt oder die auf sie verzichtet hat;“
  * § 285a Z 2: „wenn nicht bei der Anmeldung der Nichtigkeitsbeschwerde oder in ihrer Ausführung einer der im § 281 Abs. 1 Z 1 bis 11 oder im § 281a angegebenen Nichtigkeitsgründe deutlich und bestimmt bezeichnet, insbesondere wenn der Tatumstand, der den Nichtigkeitsgrund bilden soll, nicht ausdrücklich oder doch durch deutliche Hinweisung angeführt ist;“
  * § 285a Z 3 Satz 1: „wenn die unter Z 2 geforderte Angabe, soweit es sich nicht um eine von der Staatsanwaltschaft erhobene Nichtigkeitsbeschwerde handelt, nicht entweder zu Protokoll oder in einer Eingabe gemacht wird, die von einem Verteidiger (§ 48 Abs. 1 Z 4) unterschrieben ist.“
  * § 285a Z 3 Satz 2: „Besteht der Mangel lediglich im Fehlen der Unterschrift eines berechtigten Verteidigers, so ist die Eingabe vorerst zur Behebung dieses Mangels und Wiedervorlage binnen vierzehn Tagen zurückzustellen.“
* **§ 285b StPO:**
  * § 285b Abs 1: „Der im § 285a erwähnte Beschluß ist vom Vorsitzenden zu fassen, und zwar in den im § 285a unter Z. 2 und 3 erwähnten Fällen nicht früher, als die Ausführung der Nichtigkeitsbeschwerde überreicht oder die hiezu bestimmte Frist abgelaufen ist.“
  * § 285b Abs 2: „Gegen den Beschluß steht die Beschwerde an den Obersten Gerichtshof offen; sie ist binnen vierzehn Tagen nach Bekanntmachung des Beschlusses beim Landesgericht einzubringen und von diesem binnen weiteren drei Tagen an den Obersten Gerichtshof einzusenden.“
  * § 285b Abs 3: „Diese Beschwerde hat keine aufschiebende Wirkung.“
  * § 285b Abs 4: „Der Oberste Gerichtshof entscheidet über die Beschwerde in nichtöffentlicher Sitzung nach Anhörung des Generalprokurators.“
  * § 285b Abs 5 Satz 1: „Gibt der Oberste Gerichtshof der Beschwerde Folge, so läuft im Falle des § 285a Z. 1 die Frist zur Ausführung der Nichtigkeitsbeschwerde, sofern diese nicht schon erstattet ist, vom Tage der Bekanntmachung der Entscheidung des Obersten Gerichtshofes; dem Beschwerdeführer ist gleichzeitig mit dieser Bekanntmachung, wenn es nicht bereits geschehen ist, eine Ausfertigung des Urteiles zuzustellen; im übrigen ist nach § 285 vorzugehen.“
* **§ 285j StPO:**
  * § 285j: „Im Fall einer Verständigung des Verfassungsgerichtshofes gemäß §§ 57a Abs. 5 erster Satz oder 62a Abs. 5 erster Satz VfGG hat das Landesgericht nach § 285a vorzugehen und eine Ausfertigung seines Beschlusses oder eines nach § 285b gefassten Beschlusses dem Verfassungsgerichtshof zu übermitteln und im Fall einer verbundenen Berufung die Verständigung des Verfassungsgerichtshofes dem Oberlandesgericht vorzulegen oder mitzuteilen, dass kein Grund für ein Vorgehen nach § 285a vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 285: 112 Treffer, § 285a: 143, § 285b: 33, § 285j: 0; **die übrigen nicht abgefragt**). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0100170** (`ECLI:AT:OGH0002:1989:RS0100170`): »Es gibt nur eine Rechtsmittelausführung. Beachtlich ist die früher bei Gericht (Erstgericht) eingelangte.« Gerechnet in `beachtlicheAusfuehrung` (es gibt nur eine Rechtsmittelausführung; beachtlich ist die früher eingelangte).
* **OGH RS0106655** (`ECLI:AT:OGH0002:1997:RS0106655`): »Eine Verweisung auf die Ausführungen in einer anderen Nichtigkeitsbeschwerde (der Staatsanwaltschaft) ist als Verstoß gegen die Vorschriften der §§ 285 Abs 1, 285a Z 2 StPO unzulässig.« Gerechnet in `zurueckweisungZ2` (die Verweisung auf die Ausführungen in einer anderen Nichtigkeitsbeschwerde ist unzulässig), ebenso RS0100063 (Verweisung auf die Beschwerden der Mitangeklagten, auch mit beigelegten Abschriften).
* **OGH RS0100183** (`ECLI:AT:OGH0002:1991:RS0100183`): »Werden die angeführten Nichtigkeitsgründe (hier: Z 5 und Z 5a des § 281 Abs 1 StPO) nicht getrennt dargestellt; so gehen Unklarheiten, die durch diese Art der Rechtsmittelausführung bedingt sein könnten, zu Lasten des Beschwerdeführers, denn es obliegt ihm, die einzelnen Nichtigkeitsgründe deutlich und bestimmt zu bezeichnen und insbesondere jene Tatumstände, die einen Nichtigkeitsgrund bilden sollen, ausdrücklich oder doch durch deutliche Hinweisungen anzuführen (§ 285a Z 2 StPO).« Gerechnet in `zurueckweisungZ2` (nicht getrennt dargestellte Gründe: Unklarheiten gehen zu Lasten des Beschwerdeführers; Eingabe über die deutliche und bestimmte Bezeichnung).
* **OGH RS0116751** (`ECLI:AT:OGH0002:2002:RS0116751`): »Ein nach Urteilsverkündung in Anwesenheit seines Verteidigers von einem prozessfähigen Angeklagten ausdrücklich erklärter Rechtsmittelverzicht ist unwiderruflich - dessen Motiv ohne Bedeutung. Selbst wenn dem Angeklagten eine Rechtsmittelerklärung abgefordert wird, bevor er sich mit seinem Verteidiger beraten konnte oder der Verzicht infolge verfehlter Rechtsmittelbelehrung oder vor dieser spontan erfolgt, gilt Gegenteiliges nur, wenn die Anmeldung unmittelbar, nachdem der anwesende Verteidiger den Angeklagten über die Rechtslage ins Bild setzen konnte, geschieht.« Gerechnet in `zurueckweisungZ1` (ein ausdrücklich erklärter Rechtsmittelverzicht des prozessfähigen Angeklagten nach Urteilsverkündung in Anwesenheit des Verteidigers ist unwiderruflich, dessen Motiv ohne Bedeutung: Eingabe über den rechtswirksam abgegebenen Verzicht).
* **OGH RS0132571** (`ECLI:AT:OGH0002:2019:RS0132571`): »Die in § 84 Abs 2 StPO idF BGBl I 2004/19 vorgesehene generelle Möglichkeit protokollarischen Anbringens in Strafsachen wurde mit dem Budgetbegleitgesetz 2011 (BGBl I 2010/111) beseitigt (vgl § 84 Abs 2 StPO idgF). Die Nichtigkeitsbeschwerde (und auch die Berufung) kann weiterhin mündlich, wenngleich nur unmittelbar nach Urteilsverkündung gegenüber dem Verhandlungsrichter angemeldet werden. Mündliche Rechtsmittelanmeldung zu einem späteren Zeitpunkt innerhalb der dreitägigen Frist außerhalb der zum Urteil führenden Gerichtssitzung entfaltet keine Wirkung.« Gerechnet in `anmeldungWirksam` (mündliche Anmeldung nur unmittelbar nach der Urteilsverkündung; eine spätere mündliche Anmeldung innerhalb der dreitägigen Frist entfaltet keine Wirkung).
* **OGH RS0135501** (`ECLI:AT:OGH0002:2025:RS0135501`): »Wird die Nichtigkeitsbeschwerde zurückgezogen, bevor der Oberste Gerichtshof über die Beschwerde gegen die Zurückweisung dieser Nichtigkeitsbeschwerde durch das Erstgericht entschieden hat, entfällt der Bezugspunkt der Zulässigkeitsentscheidung, weshalb die Beschwerde mangels Beschwerdeinteresses zurückzuweisen ist.« Gerechnet in `beschwerdeNach285bZurueckzuweisen` (wird die Nichtigkeitsbeschwerde vor der Entscheidung des Obersten Gerichtshofs zurückgezogen, ist die Beschwerde mangels Beschwerdeinteresses zurückzuweisen).
* **OGH RS0100049** (`ECLI:AT:OGH0002:1985:RS0100049`): »Im Zusammenhang mit einer gegen die Zurückweisung einer Nichtigkeitsbeschwerde durch den Gerichtshof erster Instanz erhobenen Beschwerde nach § 285 b StPO kommt eine Maßnahme nach § 290 Abs 1 StPO nicht in Betracht. Eine solche kann vielmehr nur "aus Anlaß einer Nichtigkeitsbeschwerde" getroffen werden.« Gerechnet in `massnahmeNach290ImBeschwerdeverfahren` (im Beschwerdeverfahren nach § 285b keine Maßnahme nach § 290 Abs 1).
* **OGH RS0130473** (`ECLI:AT:OGH0002:2015:RS0130473`): »Der Oberste Gerichtshof kann auch im Beschwerdeverfahren nach § 285b Abs 2 – 5 StPO vom Erstgericht weitere Aufklärungen verlangen.« Gerechnet in `aufklaerungImBeschwerdeverfahren` (der Oberste Gerichtshof kann auch im Beschwerdeverfahren nach § 285b Abs 2 bis 5 weitere Aufklärungen verlangen).

Gelesen und nicht übernommen: RS0111311 (Instruktionsrüge bei Eventualfrage: Geschworenenverfahren, nicht § 285 Abs 1 für das Schöffengericht), RS0119220 (Z 11 und Berufung: § 290, Modul `EntscheidungOgh`), RS0109958, RS0118429, RS0130729 und RS0099911 (Darstellung einzelner Rügen: Einzelfälle der deutlichen und bestimmten Bezeichnung, keine Bedingung des Gesetzes), RS0043962 (Art 6 MRK und Anfechtbarkeit: Allgemeinsatz ohne Bedingung), RS0126057 (Anfechtung des Beschlusses nach § 271 Abs 7: Protokoll, Modul `ProtokollHauptverhandlungUrteil`), RS0106464 (Grundrechtsbeschwerde: andere Rechtsgrundlage), RS0116961 (Geschworenenverfahren: Fragenrüge), RS0099945 (Rechtsmittelverzicht: gerechnet in `RechtsmittelBerechtigte.verzichtWiderruflich`), RS0098783 und RS0108489 (Protokoll und Gerichtstag: Einzelfälle), RS0100142 (nur der Schuldspruch bekämpft: Modul `NichtoeffentlicheBeratungOgh`, § 285d Abs 1 Z 1), RS0100095, RS0100101, RS0097250 und RS0100008 (Zurückziehung der Nichtigkeitsbeschwerde und Zuständigkeit für die Berufung: Modul `BerufungOberlandesgericht`, Rechtssätze zu § 285b Abs 6 aF), RS0100243 (nur Nichtigkeitsbeschwerde angemeldet, aber Berufung ausgeführt: Modul `BerufungOberlandesgericht`).

## Spannungen

* **Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.** RS0132571 beschränkt die mündliche Anmeldung der Nichtigkeitsbeschwerde auf die Zeit unmittelbar nach der Urteilsverkündung; das ist eine Auslegung der Form und als Eingabe (unmittelbar nach der Verkündung) gerechnet.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Beginn der Gegenausführungsfrist (§ 285 Abs 4 Satz 1):** Der Text sagt ‚binnen vier Wochen‘, nicht ab wann. Das Modell liest den Beginn als Zustellung der Beschwerdeschrift mit der Belehrung (Lesart; der Tag der Zustellung zählt nach § 84 Abs 1 Z 3 nicht).
* **Hemmung nach Abs 3 Satz 3:** Zählt der Tag der Antragstellung noch zur Frist? Das Modell rechnet die bis zum Antrag verbrauchten Tage als Tage von Beginn bis Antragstag (der Antragstag zählt nicht) und lässt die Restfrist am Tag der Bekanntmachung zu laufen beginnen (der Tag der Bekanntmachung zählt nicht); das ist eine Lesart.
* **Wiedervorlage nach § 285a Z 3 Satz 2:** ‚Binnen vierzehn Tagen‘ ist eine Ordnungsfrist für das Gericht; das Modell rechnet das Ende ab dem Tag der Zurückstellung und knüpft keine Rechtsfolge an.
* **‚Nicht früher als‘ (§ 285b Abs 1):** gerechnet als notwendige Bedingung der Beschlussfassung in den Fällen der Z 2 und 3.

## Befunde

* **Vier Wochen von der Anmeldung, bei späterer Zustellung der Urteilsabschrift von dieser (`nichtigkeitsbeschwerdeAusfuehrungEnde`):** Das Ende rückt nach § 84 Abs 1 Z 5 auf den nächsten Werktag; das alte Modul `Beendigung` rechnet 28 Tage ohne Verschiebung und bleibt damit nie später (`ausfuehrung_nie_frueher_als_beendigung`).
* **Verlängerung mit Hemmung (`ausfuehrungsfristEndeMitVerlaengerung`):** Die Frist läuft von der Antragstellung bis zur Bekanntmachung nicht; ein Antrag vor Fristbeginn lässt die Frist erst mit der Bekanntmachung beginnen. Unmögliche Eingaben (Bekanntmachung vor Antrag, Antrag nach Fristende) ergeben `none`.
* **Die Beschwerde nach § 285b hat keine aufschiebende Wirkung (`aufschiebendeWirkungBeschwerde`).**
* **Anhörung und Stattgebung (`entscheidungOghNachAnhoerung`, `ausfuehrungsfristNachStattgebung`):** Die Anhörung des Generalprokurators ist Pflicht, sobald die Beschwerde an den Obersten Gerichtshof gelangt ist; ein Umkehrschluss auf eine Entscheidung ohne Anhörung ist nicht gezogen (`nichtGeregelt`). Das neue Ende der Ausführungsfrist gibt es nur bei Stattgebung der Beschwerde.
* **Die Beschwerdefrist nach § 285b Abs 2 ist die allgemeine Beschwerdefrist (`beschwerdefrist_285b_ist_14_tage`):** kein eigener Rechenschritt, nur ein Satz über die Definition.

**Annahmen:** Die Wertungen (extremer Umfang, ausreichende Vorbereitung, deutliche und bestimmte Bezeichnung) und die Tage sind Eingaben. Der Kalender ist `Grundlagen.Fristende.argKalender`. Die Fristen laufen nach § 84.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 130 Mutanten, 114 gültig, 109 getötet, 5 überlebt, 16 ungültig. Alle fünf Überlebenden sind gleichwertig: Drei vertauschen in `wiedervorlageEnde`, `einsendungEnde` und im zweiten Zweig von `ausfuehrungsfristEndeMitVerlaengerung` nur die Argumente von `fristende` (`fristende k e n` rechnet mit der Summe `e + n`, symmetrisch); `antragstag < beginn` statt `≤` ändert nichts, weil bei gleichem Tag beide Zweige denselben Wert liefern (28 − 0); `none => true` in `anmeldungWirksam` ist für die festen Eingaben `landesgerichtKollegial` und `nichtigkeitsbeschwerde` nicht erreichbar. Der Satz `beschwerdefrist_285b_ist_14_tage` (`rfl`) bricht keinen Mutanten, weil er keine Definition dieses Moduls festlegt. Definition ohne gültigen Mutanten: `beschwerdegruendeBezeichnet`.

## Nicht modelliert

* @nicht-modelliert p285b/abs5/satz2: Anmerkung der Redaktion (Abs 6 aufgehoben durch BGBl Nr 605/1987), keine Rechtsnorm.
* @nicht-modelliert p285/abs5/satz2: Die Übersendung der Akten an den Obersten Gerichtshof und dessen Entscheidung sind Verfahrensgang ohne Voraussetzung und Rechtsfolge, die rechenbar wäre; die Entscheidung des Obersten Gerichtshofs steht in den Modulen `NichtoeffentlicheBeratungOgh` und `EntscheidungOgh`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 285, 285a, 285b, 285j StPO, OGH RS0100170, RS0106655, RS0100183, RS0116751, RS0132571, RS0135501, RS0100049, RS0130473 | `ausfuehrung_285_beispiele`, `verlaengerung_285_beispiele`, `zurueckweisung_285a_beispiele`, `beschwerde_285b_beispiele`, `paragraph285j_beispiele`, `beschwerdefrist_285b_ist_14_tage`

namespace AustrianLawLean.StPO.AusfuehrungNichtigkeitsbeschwerde

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Fristberechnung84 (fristende wochenfristEnde tagesfristRechtzeitig fristende_nie_frueher)
open AustrianLawLean.StPO.Nichtigkeitsgruende (Nichtigkeitsgrund grundImKatalog)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 285 Abs 1: Die Ausführungsfrist -/

/-- § 285 Abs 1 Satz 1: Die Frist beginnt mit der Anmeldung der Nichtigkeitsbeschwerde, wenn dem Beschwerdeführer eine Urteilsabschrift aber erst nach der Anmeldung zugestellt wurde, mit der Zustellung (nur wenn sie später liegt).
    * @key p285/abs1/satz1 -/
def ausfuehrungsbeginn (anmeldung : Tag) (zustellungDerUrteilsabschrift : Option Tag) : Tag :=
  match zustellungDerUrteilsabschrift with
  | some z => if anmeldung < z then z else anmeldung
  | none => anmeldung

/-- § 285 Abs 1 Satz 1: Das Ende der Frist von vier Wochen zur Ausführung der Beschwerdegründe (§ 84 Abs 1 Z 3 und Z 5: Wochenfrist ab dem Tag nach dem Beginn, auf den nächsten Werktag verschoben).
    * @key p285/abs1/satz1 -/
def nichtigkeitsbeschwerdeAusfuehrungEnde (k : Fristkalender) (anmeldung : Tag) (zustellungDerUrteilsabschrift : Option Tag) : Tag :=
  wochenfristEnde k (ausfuehrungsbeginn anmeldung zustellungDerUrteilsabschrift) 4

/-- Ist die Ausführung am Tag der Überreichung noch rechtzeitig (das Fristende selbst zählt mit)? -/
def ausfuehrungRechtzeitig (k : Fristkalender) (anmeldung : Tag) (zustellungDerUrteilsabschrift : Option Tag) (ueberreichung : Tag) : Bool :=
  decide (ueberreichung ≤ nichtigkeitsbeschwerdeAusfuehrungEnde k anmeldung zustellungDerUrteilsabschrift)

/-- **Brücke zu `Beendigung.ausfuehrungsfristEnde`:** Das alte Modul rechnet vier Wochen als 28 Tage ohne Verschiebung auf den nächsten Werktag; das Ende nach § 84 liegt nie davor. -/
theorem ausfuehrung_nie_frueher_als_beendigung (k : Fristkalender) (anmeldung : Tag) (z : Option Tag) :
    AustrianLawLean.StPO.Beendigung.ausfuehrungsfristEnde anmeldung z ≤ nichtigkeitsbeschwerdeAusfuehrungEnde k anmeldung z := by
  have h := fristende_nie_frueher k (ausfuehrungsbeginn anmeldung z) 28
  unfold nichtigkeitsbeschwerdeAusfuehrungEnde wochenfristEnde
  cases z with
  | none => simpa [AustrianLawLean.StPO.Beendigung.ausfuehrungsfristEnde, ausfuehrungsbeginn] using h
  | some z =>
    by_cases hz : anmeldung < z
    · simpa [AustrianLawLean.StPO.Beendigung.ausfuehrungsfristEnde, ausfuehrungsbeginn, hz] using h
    · simpa [AustrianLawLean.StPO.Beendigung.ausfuehrungsfristEnde, ausfuehrungsbeginn, hz] using h

/-- § 285 Abs 1 Satz 2: Die Nichtigkeitsgründe sind in der Schrift oder bei Anmeldung einzeln und bestimmt zu bezeichnen, widrigens auf die Beschwerde vom Obersten Gerichtshof keine Rücksicht zu nehmen ist (notwendige Bedingung): `nein` ist `ausgeschlossen`, `ja` sagt nichts weiter (`nichtGeregelt`), `offen` bleibt `offen`.
    * @key p285/abs1/satz2 -/
def beschwerdegruendeBezeichnet (einzelnUndBestimmtBezeichnet : Wertung) : Ausgang :=
  vonWertungNotwendig einzelnUndBestimmtBezeichnet

/-- Die Ausführung, die der Oberste Gerichtshof beachtet. -/
inductive Ausfuehrung where
  /-- Die früher eingelangte. -/
  | erste
  /-- Die später eingelangte. -/
  | zweite
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0100170) zu § 285: Es gibt nur eine Rechtsmittelausführung; beachtlich ist die früher bei Gericht eingelangte. Gleichzeitiges Einlangen entscheidet der Rechtssatz nicht (`none`).
    * Rechtsprechung zu § 285. -/
def beachtlicheAusfuehrung (eingangDerErsten eingangDerZweiten : Tag) : Option Ausfuehrung :=
  if eingangDerErsten < eingangDerZweiten then some .erste
  else if eingangDerZweiten < eingangDerErsten then some .zweite
  else none

/-! ## § 285 Abs 2 bis 4: Verlängerung, Hemmung, Gegenausführung -/

/-- § 285 Abs 2: Im Falle extremen Umfangs des Verfahrens hat das Landesgericht die Frist auf Antrag um den erforderlichen Zeitraum zu verlängern, um eine ausreichende Vorbereitung der Verteidigung oder der Verfolgung der Anklage zu gewährleisten: Die Pflicht `besteht`, wenn der Umfang extrem ist und die Verlängerung für die ausreichende Vorbereitung erforderlich ist (hinreichende Bedingung: eine verneinte Voraussetzung sagt nichts, `nichtGeregelt`, `offen` bleibt `offen`). Beide sind Wertungen; ohne Antrag sagt Abs 2 nichts (`nichtGeregelt`).
    * @key p285/abs2 -/
def verlaengerungGeboten (antragGestellt : Bool) (extremerUmfang verlaengerungErforderlich : Wertung) : Ausgang :=
  if antragGestellt then vonWertungHinreichend (Wertung.und extremerUmfang verlaengerungErforderlich) else .nichtGeregelt

/-- § 285 Abs 3 Satz 1: Der Antrag ist beim Landesgericht innerhalb der sonst zur Verfügung stehenden Frist schriftlich einzubringen: Die Form und die Frist sind gewahrt (`true`), wenn er schriftlich war und spätestens am Fristende (Ende der Ausführungsfrist) eingebracht wurde. Eine Rechtsfolge nennt der Satz nicht (Bool als Tatsache).
    * @key p285/abs3/satz1 -/
def antragFormUndFristGewahrt (schriftlich : Bool) (antragstag fristende : Tag) : Bool :=
  schriftlich && decide (antragstag ≤ fristende)

/-- § 285 Abs 3 Satz 2: Gegen den Beschluss des Vorsitzenden über den Antrag steht eine Beschwerde nicht zu (`ausgeschlossen`); ohne einen solchen Beschluss sagt der Satz nichts (`nichtGeregelt`).
    * @key p285/abs3/satz2 -/
def beschwerdeGegenVerlaengerungsbeschluss (beschlussNachAbs3Ergangen : Bool) : Ausgang :=
  if beschlussNachAbs3Ergangen then .ausgeschlossen else .nichtGeregelt

/-- § 285 Abs 3 Satz 3 und Abs 2: Das Ende der Frist mit Verlängerung. Die Zeit von der Antragstellung bis zur Bekanntmachung des Beschlusses wird nicht eingerechnet; die Frist beginnt jedenfalls nicht zu laufen, ehe der Beschluss bekannt gemacht ist. Ist der Antrag vor oder am Fristbeginn gestellt, beginnt die ganze Frist (vier Wochen und die Verlängerung) mit der Bekanntmachung; sonst bleiben nach der Bekanntmachung die Tage, die vor dem Antrag noch nicht verbraucht waren, zuzüglich der Verlängerung (Lesart, siehe Spannungen). `none` für unmögliche Eingaben: Bekanntmachung vor dem Antrag oder Antrag nach dem unverlängerten Fristende.
    * @key p285/abs3/satz3 -/
def ausfuehrungsfristEndeMitVerlaengerung (k : Fristkalender) (beginn antragstag bekanntmachung : Tag) (verlaengerungInTagen : Nat) : Option Tag :=
  if bekanntmachung < antragstag then none
  else if antragstag ≤ beginn then some (fristende k bekanntmachung (28 + verlaengerungInTagen))
  else if wochenfristEnde k beginn 4 < antragstag then none
  else some (fristende k bekanntmachung (28 - (antragstag - beginn) + verlaengerungInTagen))

/-- § 285 Abs 4 Satz 1: Das Ende der Frist von vier Wochen zur Gegenausführung, die mit der Zustellung der Beschwerdeschrift an den Gegner mit der Belehrung beginnt (Lesart, siehe Spannungen).
    * @key p285/abs4/satz1 -/
def gegenausfuehrungEnde (k : Fristkalender) (zustellungDerBeschwerdeschriftMitBelehrung : Tag) : Tag :=
  wochenfristEnde k zustellungDerBeschwerdeschriftMitBelehrung 4

/-- § 285 Abs 4 Satz 2: Die Frist zur Gegenausführung kann unter sinngemäßer Anwendung der Abs 2 und 3 verlängert werden: Das Ende rechnet wie bei der Ausführungsfrist mit Hemmung (`ausfuehrungsfristEndeMitVerlaengerung`), mit dem Beginn der Zustellung.
    * @key p285/abs4/satz2 -/
def gegenausfuehrungEndeMitVerlaengerung (k : Fristkalender) (zustellung antragstag bekanntmachung : Tag) (verlaengerungInTagen : Nat) : Option Tag :=
  ausfuehrungsfristEndeMitVerlaengerung k zustellung antragstag bekanntmachung verlaengerungInTagen

/-- § 285 Abs 5 Satz 1: Die Gegenausführung ist dem Beschwerdeführer zuzustellen: Die Pflicht `besteht`, sobald eine Gegenausführung überreicht wurde; ohne sie sagt der Satz nichts (`nichtGeregelt`).
    * @key p285/abs5/satz1 -/
def gegenausfuehrungZuzustellen (gegenausfuehrungUeberreicht : Bool) : Ausgang :=
  if gegenausfuehrungUeberreicht then .besteht else .nichtGeregelt

/-- Beispiele zur Ausführungsfrist: Vier Wochen ab Anmeldung (Anmeldung am Freitag, dem 4. Dezember 2026: rechnerisch der 1. Jänner 2027, ein Feiertag, daher Montag, der 4. Jänner); eine spätere Zustellung der Urteilsabschrift verschiebt den Beginn; die frühere Ausführung ist beachtlich; Verlängerung und Hemmung (Antrag nach 7 Tagen, Bekanntmachung nach 5 weiteren, 14 Tage Verlängerung). -/
theorem ausfuehrung_285_beispiele :
    nichtigkeitsbeschwerdeAusfuehrungEnde (argKalender .offen) (tagNr 2026 12 4) none = tagNr 2027 1 4 ∧
    nichtigkeitsbeschwerdeAusfuehrungEnde (argKalender .offen) (tagNr 2026 12 1) none = tagNr 2026 12 29 ∧
    nichtigkeitsbeschwerdeAusfuehrungEnde (argKalender .offen) (tagNr 2026 12 1) (some (tagNr 2026 12 3)) = tagNr 2026 12 31 ∧
    nichtigkeitsbeschwerdeAusfuehrungEnde (argKalender .offen) (tagNr 2026 12 3) (some (tagNr 2026 12 1)) = tagNr 2026 12 31 ∧
    ausfuehrungRechtzeitig (argKalender .offen) (tagNr 2026 12 4) none (tagNr 2027 1 4) = true ∧
    ausfuehrungRechtzeitig (argKalender .offen) (tagNr 2026 12 4) none (tagNr 2027 1 5) = false ∧
    beschwerdegruendeBezeichnet .nein = .ausgeschlossen ∧ beschwerdegruendeBezeichnet .ja = .nichtGeregelt ∧ beschwerdegruendeBezeichnet .offen = .offen ∧
    beachtlicheAusfuehrung (tagNr 2026 12 1) (tagNr 2026 12 2) = some .erste ∧ beachtlicheAusfuehrung (tagNr 2026 12 2) (tagNr 2026 12 1) = some .zweite ∧
    beachtlicheAusfuehrung (tagNr 2026 12 1) (tagNr 2026 12 1) = none := by
  decide

theorem verlaengerung_285_beispiele :
    verlaengerungGeboten true .ja .ja = .besteht ∧ verlaengerungGeboten true .ja .nein = .nichtGeregelt ∧ verlaengerungGeboten true .offen .ja = .offen ∧
    verlaengerungGeboten false .ja .ja = .nichtGeregelt ∧
    antragFormUndFristGewahrt true (tagNr 2026 12 8) (tagNr 2026 12 29) = true ∧ antragFormUndFristGewahrt false (tagNr 2026 12 8) (tagNr 2026 12 29) = false ∧
    antragFormUndFristGewahrt true (tagNr 2026 12 30) (tagNr 2026 12 29) = false ∧
    beschwerdeGegenVerlaengerungsbeschluss true = .ausgeschlossen ∧ beschwerdeGegenVerlaengerungsbeschluss false = .nichtGeregelt ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 8) (tagNr 2026 12 14) 14 = some (tagNr 2027 1 18) ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 8) (tagNr 2026 12 1) (tagNr 2026 12 14) 14 = some (tagNr 2027 1 25) ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 14) (tagNr 2026 12 8) 14 = none ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2027 1 15) (tagNr 2027 1 20) 14 = none ∧
    antragFormUndFristGewahrt true (tagNr 2026 12 29) (tagNr 2026 12 29) = true ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 8) (tagNr 2026 12 8) 14 = some (tagNr 2027 1 12) ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 8) (tagNr 2026 12 8) (tagNr 2026 12 15) 14 = some (tagNr 2027 1 26) ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 29) (tagNr 2026 12 30) 14 = some (tagNr 2027 1 13) ∧
    ausfuehrungsfristEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2027 1 4) (tagNr 2027 1 6) 14 = none ∧
    gegenausfuehrungEnde (argKalender .offen) (tagNr 2026 12 1) = tagNr 2026 12 29 ∧
    gegenausfuehrungEndeMitVerlaengerung (argKalender .offen) (tagNr 2026 12 1) (tagNr 2026 12 8) (tagNr 2026 12 14) 14 = some (tagNr 2027 1 18) ∧
    gegenausfuehrungZuzustellen true = .besteht ∧ gegenausfuehrungZuzustellen false = .nichtGeregelt := by
  decide

/-! ## § 285a: Zurückweisung durch das Landesgericht -/

/-- Wer zu spät angemeldet hat: Die Anmeldefrist für die Nichtigkeitsbeschwerde gegen ein Urteil des Landesgerichts als Kollegialgericht ist die aus `Beendigung.anmeldefristTage` (drei Tage), gerechnet nach § 84 (`tagesfristRechtzeitig`) ab der Verkündung (bei Anwesenheit) oder der Verständigung. Mündlich ist die Anmeldung nur unmittelbar nach der Urteilsverkündung wirksam (RS0132571). -/
def anmeldungWirksam (k : Fristkalender) (anwesend mundlich unmittelbarNachVerkuendung : Bool) (verkuendung verstaendigung anmeldung : Tag) : Bool :=
  (match AustrianLawLean.StPO.Beendigung.anmeldefristTage .landesgerichtKollegial .nichtigkeitsbeschwerde with
    | some f => tagesfristRechtzeitig k (AustrianLawLean.StPO.Beendigung.fristbeginn anwesend verkuendung verstaendigung) f anmeldung
    | none => false) && (!mundlich || unmittelbarNachVerkuendung)

/-- **Brücke zu `Beendigung.anmeldungRechtzeitig`:** Was das alte Modul als rechtzeitig rechnet (ohne Verschiebung auf den nächsten Werktag), ist auch nach § 84 rechtzeitig. -/
theorem anmeldung_alt_rechtzeitig_dann_auch_nach_84 (k : Fristkalender) (anwesend : Bool) (verkuendung verstaendigung anmeldung : Tag)
    (h : AustrianLawLean.StPO.Beendigung.anmeldungRechtzeitig .landesgerichtKollegial .nichtigkeitsbeschwerde anwesend verkuendung verstaendigung anmeldung = some true) :
    anmeldungWirksam k anwesend false false verkuendung verstaendigung anmeldung = true := by
  have h2 := fristende_nie_frueher k (AustrianLawLean.StPO.Beendigung.fristbeginn anwesend verkuendung verstaendigung) 3
  simp only [AustrianLawLean.StPO.Beendigung.anmeldungRechtzeitig, AustrianLawLean.StPO.Beendigung.anmeldefristTage, Option.map_some,
    Option.some.injEq, decide_eq_true_eq] at h
  simp only [anmeldungWirksam, AustrianLawLean.StPO.Beendigung.anmeldefristTage, tagesfristRechtzeitig, Bool.not_false, Bool.true_or, Bool.and_true,
    decide_eq_true_eq]
  exact Nat.le_trans h h2

/-- § 285a Z 1: Das Landesgericht hat die Nichtigkeitsbeschwerde zurückzuweisen, wenn sie zu spät angemeldet oder von einer Person eingebracht wurde, der sie nicht zukommt oder die auf sie verzichtet hat (RS0116751: der Verzicht ist unwiderruflich). Die Pflicht `besteht`, wenn die Anmeldung unwirksam ist oder der Verzicht rechtswirksam abgegeben wurde oder die Befugnis fehlt; ob sie fehlt, kommt als Ergebnis von `RechtsmittelBerechtigte` (`ausgeschlossen`: fehlt; `besteht`: besteht; sonst `offen`). Fehlt jeder Grund, sagt die Z nichts (`nichtGeregelt`).
    * @key p285a/z1 -/
def zurueckweisungZ1 (anmeldungWirksamEingebracht verzichtRechtswirksamAbgegeben : Bool) (befugnis : Ausgang) : Ausgang :=
  if !anmeldungWirksamEingebracht || verzichtRechtswirksamAbgegeben then .besteht
  else match befugnis with
    | .ausgeschlossen => .besteht
    | .besteht => .nichtGeregelt
    | _ => .offen

/-- § 285a Z 2: Das Landesgericht hat zurückzuweisen, wenn nicht bei der Anmeldung oder in der Ausführung einer der Gründe des § 281 Abs 1 Z 1 bis 11 oder des § 281a deutlich und bestimmt bezeichnet ist. Die Pflicht `besteht`, wenn der bezeichnete Grund nicht im Katalog steht (`Nichtigkeitsgruende.grundImKatalog`: `ausgeschlossen`) oder die Beschwerde nur auf andere Beschwerden verweist (RS0106655, RS0100063) oder die Bezeichnung nicht deutlich und bestimmt ist (Wertung `nein`; RS0100183: Unklarheiten gehen zu Lasten des Beschwerdeführers). Sonst sagt die Z nichts (`nichtGeregelt`), `offen` bleibt `offen`.
    * @key p285a/z2 -/
def zurueckweisungZ2 (g : Option Nichtigkeitsgrund) (besondereVorschriftLaesstAndereGruendeZu verweistNurAufAndereBeschwerden : Bool)
    (deutlichUndBestimmtBezeichnet : Wertung) : Ausgang :=
  if verweistNurAufAndereBeschwerden || grundImKatalog g besondereVorschriftLaesstAndereGruendeZu == .ausgeschlossen then .besteht
  else vonWertungHinreichend (Wertung.nicht deutlichUndBestimmtBezeichnet)

/-- § 285a Z 3 Satz 1: Das Landesgericht hat zurückzuweisen, wenn die nach Z 2 geforderte Angabe, soweit es sich nicht um eine Beschwerde der Staatsanwaltschaft handelt, nicht entweder zu Protokoll oder in einer von einem Verteidiger unterschriebenen Eingabe gemacht wird. Die Pflicht `besteht`, wenn die Beschwerde nicht von der Staatsanwaltschaft stammt und weder zu Protokoll noch von einem Verteidiger unterschrieben gemacht wurde (Satz 2: besteht der Mangel nur in der fehlenden Unterschrift eines berechtigten Verteidigers, wird vorerst zurückgestellt, `nichtGeregelt`).
    * @key p285a/z3/satz1 -/
def zurueckweisungZ3 (staatsanwaltschaft zuProtokoll verteidigerUnterschrieben nurUnterschriftEinesBerechtigtenVerteidigersFehlt : Bool) : Ausgang :=
  if staatsanwaltschaft || zuProtokoll || verteidigerUnterschrieben || nurUnterschriftEinesBerechtigtenVerteidigersFehlt then .nichtGeregelt else .besteht

/-- § 285a Z 3 Satz 2: Besteht der Mangel lediglich im Fehlen der Unterschrift eines berechtigten Verteidigers, so ist die Eingabe vorerst zur Behebung dieses Mangels und Wiedervorlage binnen vierzehn Tagen zurückzustellen: Die Zurückstellung `besteht` in diesem Fall, sonst `nichtGeregelt`. Das Ende der Wiedervorlagefrist (Ordnungsfrist ohne Rechtsfolge) rechnet `wiedervorlageEnde`.
    * @key p285a/z3/satz2 -/
def zurueckstellung (nurUnterschriftEinesBerechtigtenVerteidigersFehlt : Bool) : Ausgang :=
  if nurUnterschriftEinesBerechtigtenVerteidigersFehlt then .besteht else .nichtGeregelt

/-- Das Ende der Wiedervorlagefrist von vierzehn Tagen ab dem Tag der Zurückstellung (§ 84 Abs 1 Z 3 und Z 5).
    * @key p285a/z3/satz2 -/
def wiedervorlageEnde (k : Fristkalender) (zurueckstellungstag : Tag) : Tag := fristende k zurueckstellungstag 14

/-- Die Gründe der Zurückweisung nach § 285a. -/
inductive Zurueckweisungsgrund where
  /-- Z 1: zu spät, nicht berechtigt oder verzichtet. -/
  | z1
  /-- Z 2: Nichtigkeitsgrund nicht deutlich und bestimmt bezeichnet. -/
  | z2
  /-- Z 3: Form (Protokoll oder Unterschrift des Verteidigers). -/
  | z3
  deriving DecidableEq, Repr

/-- § 285a Satz 1: Das Landesgericht hat die Nichtigkeitsbeschwerde zurückzuweisen, wenn einer der Gründe der Z 1 bis 3 besteht: Besteht einer (`besteht`), `besteht` die Pflicht; ist keiner `besteht` und einer `offen`, bleibt es `offen`; sonst sagt § 285a nichts (`nichtGeregelt`; die Gründe sind nicht mit „nur“ eingeleitet).
    * @key p285a/t1/satz1 -/
def zurueckweisungNach285a (z1 z2 z3 : Ausgang) : Ausgang :=
  if z1 == .besteht || z2 == .besteht || z3 == .besteht then .besteht
  else if z1 == .offen || z2 == .offen || z3 == .offen then .offen
  else .nichtGeregelt

/-- Beispiele zu § 285a: Anmeldung drei Tage nach der Verkündung (am Donnerstag, dem 10. Dezember 2026: Ende Sonntag, dem 13., daher bis Montag, dem 14. Dezember rechtzeitig), mündliche Anmeldung nur unmittelbar; Zurückweisungsgründe einzeln und verbunden; Zurückstellung und Wiedervorlage. -/
theorem zurueckweisung_285a_beispiele :
    wiedervorlageEnde (argKalender .offen) (tagNr 2026 12 1) = tagNr 2026 12 15 ∧
    anmeldungWirksam (argKalender .offen) true false false (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 14) = true ∧
    anmeldungWirksam (argKalender .offen) true false false (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 15) = false ∧
    anmeldungWirksam (argKalender .offen) true false false (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 13) = true ∧
    anmeldungWirksam (argKalender .offen) true true true (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 10) = true ∧
    anmeldungWirksam (argKalender .offen) true true false (tagNr 2026 12 10) (tagNr 2026 12 10) (tagNr 2026 12 11) = false ∧
    anmeldungWirksam (argKalender .offen) false false false (tagNr 2026 12 10) (tagNr 2026 12 11) (tagNr 2026 12 14) = true ∧
    zurueckweisungZ1 false false .besteht = .besteht ∧ zurueckweisungZ1 true true .besteht = .besteht ∧
    zurueckweisungZ1 true false .ausgeschlossen = .besteht ∧ zurueckweisungZ1 true false .besteht = .nichtGeregelt ∧
    zurueckweisungZ1 true false .offen = .offen ∧
    zurueckweisungZ2 none false false .ja = .besteht ∧ zurueckweisungZ2 none true false .ja = .nichtGeregelt ∧
    zurueckweisungZ2 (some .z4) false true .ja = .besteht ∧ zurueckweisungZ2 (some .z4) false false .nein = .besteht ∧
    zurueckweisungZ2 (some .z4) false false .ja = .nichtGeregelt ∧ zurueckweisungZ2 (some .z4) false false .offen = .offen ∧
    zurueckweisungZ3 false false false false = .besteht ∧ zurueckweisungZ3 true false false false = .nichtGeregelt ∧
    zurueckweisungZ3 false true false false = .nichtGeregelt ∧ zurueckweisungZ3 false false true false = .nichtGeregelt ∧
    zurueckweisungZ3 false false false true = .nichtGeregelt ∧
    zurueckstellung true = .besteht ∧ zurueckstellung false = .nichtGeregelt ∧
    wiedervorlageEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    zurueckweisungNach285a .besteht .nichtGeregelt .nichtGeregelt = .besteht ∧ zurueckweisungNach285a .nichtGeregelt .besteht .offen = .besteht ∧
    zurueckweisungNach285a .nichtGeregelt .nichtGeregelt .besteht = .besteht ∧
    zurueckweisungNach285a .nichtGeregelt .offen .nichtGeregelt = .offen ∧ zurueckweisungNach285a .nichtGeregelt .nichtGeregelt .nichtGeregelt = .nichtGeregelt ∧
    zurueckweisungZ1 true false (AustrianLawLean.StPO.RechtsmittelBerechtigte.zumNachteilBerechtigt .angeklagter .freispruch .z4 .nein .nein) = .besteht := by
  decide

/-! ## § 285b: Beschluss und Beschwerde -/

/-- § 285b Abs 1: Der Beschluss ist vom Vorsitzenden zu fassen, und zwar in den Fällen der Z 2 und 3 des § 285a nicht früher, als die Ausführung der Nichtigkeitsbeschwerde überreicht oder die dazu bestimmte Frist abgelaufen ist (notwendige Bedingung): vorher ist der Beschluss in diesen Fällen `ausgeschlossen`, sonst sagt der Absatz nichts (`nichtGeregelt`).
    * @key p285b/abs1 -/
def beschlussFruehestens (g : Zurueckweisungsgrund) (ausfuehrungUeberreicht fristAbgelaufen : Bool) : Ausgang :=
  match g with
  | .z1 => .nichtGeregelt
  | .z2 | .z3 => if ausfuehrungUeberreicht || fristAbgelaufen then .nichtGeregelt else .ausgeschlossen

/-- § 285b Abs 2: Die Beschwerdefrist von vierzehn Tagen nach der Bekanntmachung des Beschlusses ist die allgemeine Beschwerdefrist des § 88 Abs 1 (`Beschluesse.beschwerdefristEnde`, vierzehn Tage); die Frist ist nach RS0135526 nicht verlängerbar, § 285 Abs 2 gilt hier nicht analog. Der Satz belegt, dass die Frist des § 285b Abs 2 mit der allgemeinen Beschwerdefrist übereinstimmt (der Satz folgt aus der Definition und ist kein eigener Rechenschritt).
    * @key p285b/abs2 -/
theorem beschwerdefrist_285b_ist_14_tage (k : Fristkalender) (bekanntmachung : Tag) :
    AustrianLawLean.StPO.Beschluesse.beschwerdefristEnde k bekanntmachung = fristende k bekanntmachung 14 := rfl

/-- § 285b Abs 2: Das Landesgericht hat die Beschwerde binnen weiteren drei Tagen an den Obersten Gerichtshof einzusenden: das Ende dieser Ordnungsfrist ab dem Tag des Einlangens der Beschwerde (§ 84 Abs 1 Z 3 und Z 5); eine Rechtsfolge nennt der Text nicht.
    * @key p285b/abs2 -/
def einsendungEnde (k : Fristkalender) (einlangenDerBeschwerde : Tag) : Tag := fristende k einlangenDerBeschwerde 3

/-- § 285b Abs 3: Die Beschwerde hat keine aufschiebende Wirkung (`ausgeschlossen`); ohne Beschwerde nach § 285b sagt der Absatz nichts (`nichtGeregelt`).
    * @key p285b/abs3 -/
def aufschiebendeWirkungBeschwerde (beschwerdeNach285b : Bool) : Ausgang :=
  if beschwerdeNach285b then .ausgeschlossen else .nichtGeregelt

/-- § 285b Abs 4: Der Oberste Gerichtshof entscheidet über die Beschwerde in nichtöffentlicher Sitzung nach Anhörung des Generalprokurators. Ist die Beschwerde an den Obersten Gerichtshof gelangt, `besteht` die Pflicht zur Anhörung und zur Entscheidung in nichtöffentlicher Sitzung; sonst sagt der Absatz nichts (`nichtGeregelt`). Aus dem Text folgt weder, dass eine Entscheidung ohne Anhörung ausgeschlossen ist, noch eine Rechtsfolge des Unterlassens.
    * @key p285b/abs4 -/
def entscheidungOghNachAnhoerung (beschwerdeAnDenOghGelangt : Bool) : Ausgang :=
  if beschwerdeAnDenOghGelangt then .besteht else .nichtGeregelt

/-- § 285b Abs 5 Satz 1: Gibt der Oberste Gerichtshof der Beschwerde Folge (Eingabe: stattgegeben), so läuft im Fall des § 285a Z 1 die Frist zur Ausführung, sofern diese nicht schon erstattet ist, vom Tage der Bekanntmachung der Entscheidung des Obersten Gerichtshofes (das Ende: vier Wochen ab diesem Tag, `some`); sonst, ohne Stattgebung oder in den anderen Fällen, kein neues Ende (`none`).
    * @key p285b/abs5/satz1 -/
def ausfuehrungsfristNachStattgebung (k : Fristkalender) (beschwerdeStattgegeben : Bool) (g : Zurueckweisungsgrund) (bekanntmachungDerEntscheidung : Tag) (ausfuehrungSchonErstattet : Bool) : Option Tag :=
  if beschwerdeStattgegeben && g == .z1 && !ausfuehrungSchonErstattet then some (wochenfristEnde k bekanntmachungDerEntscheidung 4) else none

/-- § 285b Abs 5 Satz 1: Gleichzeitig mit der Bekanntmachung ist dem Beschwerdeführer, wenn es nicht bereits geschehen ist, eine Ausfertigung des Urteils zuzustellen: im Fall des § 285a Z 1 `besteht` die Pflicht, wenn die Ausfertigung noch nicht zugestellt ist; sonst `nichtGeregelt`.
    * @key p285b/abs5/satz1 -/
def urteilsausfertigungZuzustellen (g : Zurueckweisungsgrund) (bereitsZugestellt : Bool) : Ausgang :=
  if g == .z1 && !bereitsZugestellt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0135501) zu § 285b: Wird die Nichtigkeitsbeschwerde zurückgezogen, bevor der Oberste Gerichtshof über die Beschwerde gegen die Zurückweisung entschieden hat, ist die Beschwerde mangels Beschwerdeinteresses zurückzuweisen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 285b. -/
def beschwerdeNach285bZurueckzuweisen (nichtigkeitsbeschwerdeVorEntscheidungZurueckgezogen : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeVorEntscheidungZurueckgezogen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0100049) zu § 285b: Im Beschwerdeverfahren nach § 285b kommt eine Maßnahme nach § 290 Abs 1 nicht in Betracht (`ausgeschlossen`), sie kann nur aus Anlass einer Nichtigkeitsbeschwerde getroffen werden; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 285b. -/
def massnahmeNach290ImBeschwerdeverfahren (imBeschwerdeverfahrenNach285b : Bool) : Ausgang :=
  if imBeschwerdeverfahrenNach285b then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0130473) zu § 285b: Der Oberste Gerichtshof kann auch im Beschwerdeverfahren nach § 285b Abs 2 bis 5 vom Erstgericht weitere Aufklärungen verlangen (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 285b. -/
def aufklaerungImBeschwerdeverfahren (imBeschwerdeverfahrenNach285b : Bool) : Ausgang :=
  if imBeschwerdeverfahrenNach285b then .besteht else .nichtGeregelt

/-- Beispiele zu § 285b: Vor der Ausführung oder dem Fristablauf kein Beschluss in den Fällen der Z 2 und 3; die Beschwerde: Frist 14 Tage (Zustellung am Donnerstag, dem 10. Dezember 2026, Ende am 24. Dezember), Einsendung in drei Tagen, keine aufschiebende Wirkung; die Beschwerde an den Obersten Gerichtshof ist nach § 285b ausdrücklich angeordnet und deshalb nach `Rechtsmittelgerichte.beschwerdeZulaessig` nicht ausgeschlossen. -/
theorem beschwerde_285b_beispiele :
    beschlussFruehestens .z2 false false = .ausgeschlossen ∧ beschlussFruehestens .z3 true false = .nichtGeregelt ∧
    beschlussFruehestens .z3 false true = .nichtGeregelt ∧ beschlussFruehestens .z1 false false = .nichtGeregelt ∧
    AustrianLawLean.StPO.Beschluesse.beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    einsendungEnde (argKalender .offen) (tagNr 2026 12 24) = tagNr 2026 12 28 ∧
    einsendungEnde (argKalender .offen) (tagNr 2026 12 14) = tagNr 2026 12 17 ∧
    aufschiebendeWirkungBeschwerde true = .ausgeschlossen ∧ aufschiebendeWirkungBeschwerde false = .nichtGeregelt ∧
    entscheidungOghNachAnhoerung true = .besteht ∧ entscheidungOghNachAnhoerung false = .nichtGeregelt ∧
    ausfuehrungsfristNachStattgebung (argKalender .offen) true .z1 (tagNr 2026 12 1) false = some (tagNr 2026 12 29) ∧
    ausfuehrungsfristNachStattgebung (argKalender .offen) true .z1 (tagNr 2026 12 1) true = none ∧
    ausfuehrungsfristNachStattgebung (argKalender .offen) true .z2 (tagNr 2026 12 1) false = none ∧
    ausfuehrungsfristNachStattgebung (argKalender .offen) false .z1 (tagNr 2026 12 1) false = none ∧
    urteilsausfertigungZuzustellen .z1 false = .besteht ∧ urteilsausfertigungZuzustellen .z1 true = .nichtGeregelt ∧
    urteilsausfertigungZuzustellen .z3 false = .nichtGeregelt ∧
    beschwerdeNach285bZurueckzuweisen true = .besteht ∧ beschwerdeNach285bZurueckzuweisen false = .nichtGeregelt ∧
    massnahmeNach290ImBeschwerdeverfahren true = .ausgeschlossen ∧ massnahmeNach290ImBeschwerdeverfahren false = .nichtGeregelt ∧
    aufklaerungImBeschwerdeverfahren true = .besteht ∧ aufklaerungImBeschwerdeverfahren false = .nichtGeregelt ∧
    AustrianLawLean.StPO.Rechtsmittelgerichte.beschwerdeZulaessig .landesgericht false .obersterGerichtshof true = .nichtGeregelt := by
  decide

/-! ## § 285j: Verständigung des Verfassungsgerichtshofes -/

/-- Eine Handlung des Landesgerichts nach § 285j. -/
inductive Handlung285j where
  /-- Nach § 285a vorgehen. -/
  | nach285aVorgehen
  /-- Eine Ausfertigung des Beschlusses (§ 285a oder § 285b) dem Verfassungsgerichtshof übermitteln. -/
  | beschlussUebermitteln
  /-- Bei verbundener Berufung die Verständigung dem Oberlandesgericht vorlegen. -/
  | verstaendigungDemOberlandesgerichtVorlegen
  /-- Bei verbundener Berufung dem Oberlandesgericht mitteilen, dass kein Grund für ein Vorgehen nach § 285a vorliegt. -/
  | mitteilenKeinGrund
  deriving DecidableEq, Repr

/-- § 285j: Im Fall einer Verständigung des Verfassungsgerichtshofes gemäß § 57a Abs 5 erster Satz oder § 62a Abs 5 erster Satz VfGG hat das Landesgericht nach § 285a vorzugehen und eine Ausfertigung seines Beschlusses oder eines nach § 285b gefassten Beschlusses dem Verfassungsgerichtshof zu übermitteln und im Fall einer verbundenen Berufung die Verständigung dem Oberlandesgericht vorzulegen oder mitzuteilen, dass kein Grund für ein Vorgehen nach § 285a vorliegt. Die ersten beiden Handlungen sind bei einer Verständigung Pflicht (`besteht`); bei verbundener Berufung ist das Vorlegen eine der beiden Alternativen (`besteht`), die Mitteilung nur, wenn kein Grund für ein Vorgehen nach § 285a vorliegt (Wertung `nein`: `besteht`, `ja`: `ausgeschlossen`). Ohne Verständigung oder (bei den letzten beiden) ohne verbundene Berufung sagt § 285j nichts (`nichtGeregelt`).
    * @key p285j/t1 -/
def pflichtNach285j (h : Handlung285j) (verstaendigungDesVfGH berufungVerbunden : Bool) (grundFuerVorgehenNach285aVorhanden : Wertung) : Ausgang :=
  if !verstaendigungDesVfGH then .nichtGeregelt
  else match h with
    | .nach285aVorgehen | .beschlussUebermitteln => .besteht
    | .verstaendigungDemOberlandesgerichtVorlegen => if berufungVerbunden then .besteht else .nichtGeregelt
    | .mitteilenKeinGrund => if berufungVerbunden then vonWertungAusloesend (Wertung.nicht grundFuerVorgehenNach285aVorhanden) else .nichtGeregelt

/-- Beispiele zu § 285j: Bei einer Verständigung sind das Vorgehen nach § 285a und die Übermittlung Pflicht; bei verbundener Berufung die Vorlage oder die Mitteilung, dass kein Grund vorliegt. -/
theorem paragraph285j_beispiele :
    pflichtNach285j .nach285aVorgehen true false .nein = .besteht ∧ pflichtNach285j .beschlussUebermitteln true false .nein = .besteht ∧
    pflichtNach285j .nach285aVorgehen false false .nein = .nichtGeregelt ∧
    pflichtNach285j .verstaendigungDemOberlandesgerichtVorlegen true true .ja = .besteht ∧ pflichtNach285j .verstaendigungDemOberlandesgerichtVorlegen true false .ja = .nichtGeregelt ∧
    pflichtNach285j .mitteilenKeinGrund true true .nein = .besteht ∧ pflichtNach285j .mitteilenKeinGrund true true .ja = .ausgeschlossen ∧
    pflichtNach285j .mitteilenKeinGrund true true .offen = .offen ∧ pflichtNach285j .mitteilenKeinGrund true false .nein = .nichtGeregelt ∧
    pflichtNach285j .mitteilenKeinGrund false true .nein = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.AusfuehrungNichtigkeitsbeschwerde

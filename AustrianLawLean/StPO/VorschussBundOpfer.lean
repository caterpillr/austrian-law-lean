import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Nichtigkeitsgruende

/-!
# Vorschuss des Bundes auf die Entschädigung und Befriedigung aus dem Verfall (§§ 373a und 373b StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 373a (`NOR40093435`), § 373b (`NOR40267200`).

Das Modul rechnet, **wann und in welcher Höhe der Bund dem Privatbeteiligten einen Vorschuss auf die rechtskräftig zuerkannte Entschädigung gewährt und wann das Opfer aus dem vom Bund vereinnahmten Vermögenswert befriedigt wird**: § 373a Abs 1 (Ermächtigung bei zuerkannter Entschädigung wegen Tötung, Körperverletzung, Gesundheitsschädigung oder Vermögensschädigung, gleichgestellt ein anderer Exekutionstitel), Abs 2 und 3 (nur auf Antrag und nur soweit die Zahlung offenbar durch den Strafvollzug vereitelt wird; die Vereitelung bei gezahlter Geldstrafe ohne Zahlung an das Opfer), Abs 4 bis 7 (kein Vorschuss an Einzelrechtsnachfolger, bei Zumutbarkeit, bei Ansprüchen gegen Dritte oder nach dem Verbrechensopfergesetz; Höchstbetrag eines Jahres und der eigentlichen Schadloshaltung), Abs 8 (Entscheidung des Vorsitzenden durch Beschluss, Teilbeträge, Zustellung, Beschwerde binnen 14 Tagen, Ersuchen um Auszahlung) und Abs 9 und 10 (Forderungsübergang, Zahlungen und zwangsweise Hereinbringung durch die Einbringungsstelle). § 373b gibt dem Opfer das Recht, aus dem vom Bund vereinnahmten Vermögenswert befriedigt zu werden. **Zuspruch an Privatbeteiligte:** Der Vorschuss übersteigt nie die zuerkannte Entschädigung (Cent). Die Frist von 14 Tagen rechnet `Fristberechnung84.fristende`. Die Rechtssätze zu § 373b zählen die Abschöpfung der Bereicherung der früheren Fassung; die Verweisung auf das Verbrechensopfergesetz und auf den ABGB rechnet das Modell nicht, sondern übernimmt das Ergebnis der verwiesenen Vorschrift als Eingabe. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 373a StPO:**
  * § 373a Abs 1 Satz 1: „Ist dem Privatbeteiligten rechtskräftig eine Entschädigung wegen Tötung, Körperverletzung oder Gesundheitsschädigung oder wegen einer Schädigung am Vermögen zuerkannt worden, so kann der Bund dem Privatbeteiligten oder seinen Erben nach Maßgabe der folgenden Bestimmungen einen Vorschuß auf die Entschädigungssumme gewähren.“
  * § 373a Abs 1 Satz 2: „Der Zuerkennung einer Entschädigung im Strafurteil steht die Erlangung eines anderen im Inland vollstreckbaren Exekutionstitels gegen den Verurteilten wegen der den Gegenstand der Verurteilung bildenden strafbaren Handlung durch das Opfer gleich.“
  * § 373a Abs 2: „Ein Vorschuß kann nur auf Antrag des Anspruchsberechtigten und nur insoweit gewährt werden, als es offenbar ist, daß die alsbaldige Zahlung der Entschädigungssumme oder eines entsprechenden Teiles davon ausschließlich oder überwiegend dadurch vereitelt wird, daß an dem Verurteilten die im selben Verfahren ausgesprochene Freiheits- oder Geldstrafe vollzogen wird.“
  * § 373a Abs 3: „Eine Vereitelung der alsbaldigen Zahlung einer Entschädigung im Sinne des Abs. 2 ist ohne weiteres anzunehmen, wenn der Verurteilte zwar die über ihn verhängte Geldstrafe, sei es auch in Teilbeträgen, zahlt oder diese Geldstrafe sonst von ihm eingebracht wird, Zahlungen an das Opfer oder seine Erben aber nicht erfolgen und auch im Wege einer Zwangsvollstreckung nicht erwartet werden können.“
  * § 373a Abs 4 Satz 1: „Einzelrechtsnachfolgern, auf die der Entschädigungsanspruch kraft Gesetzes übergegangen ist, kann ein Vorschuß nicht gewährt werden.“
  * § 373a Abs 4 Satz 2: „§ 8 Abs. 1 des Bundesgesetzes über die Gewährung von Hilfeleistungen an Opfer von Verbrechen, BGBl. Nr. 288/1972, gilt dem Sinne nach.“
  * § 373a Abs 5 Satz 1: „Die Gewährung eines Vorschusses ist ausgeschlossen, wenn dem Antragsteller mit Rücksicht auf seine Einkommens- und Vermögensverhältnisse, auf die ihm von Gesetzes wegen obliegenden Unterhaltsverpflichtungen und auf seine sonstigen persönlichen Verhältnisse offenbar zugemutet werden kann, die Vereitelung hinzunehmen.“
  * § 373a Abs 5 Satz 2: „Ein Vorschuß kann ferner nicht gewährt werden, soweit der Antragsteller gegen einen Dritten Anspruch auf entsprechende Leistungen hat und die Verfolgung dieses Anspruches zumutbar und nicht offenbar aussichtslos ist.“
  * § 373a Abs 5 Satz 3: „Der Vorschuß darf jenen Entschädigungsbetrag nicht übersteigen, der vom Verurteilten ohne den Strafvollzug innerhalb eines Jahres hätte geleistet werden können (Abs. 2).“
  * § 373a Abs 6 Satz 1: „Die Gewährung eines Vorschusses ist auch ausgeschlossen,“
  * § 373a Abs 6 Z 1: „soweit ein Anspruch nach dem Bundesgesetz über die Gewährung von Hilfeleistungen an Opfer von Verbrechen gegeben ist;“
  * § 373a Abs 6 Z 2: „soweit der Anspruch sich auf Leistungen erstreckt, die im Falle des Bestehens von Ansprüchen nach dem in der Z. 1 genannten Bundesgesetz nicht zu erbringen wären.“
  * § 373a Abs 7: „Vorschüsse auf Ansprüche wegen Schädigung am Vermögen sind nur bis zum Ausmaß der eigentlichen Schadloshaltung (§ 1323 des Allgemeinen bürgerlichen Gesetzbuches) zu gewähren.“
  * § 373a Abs 8 Satz 1: „Über Anträge auf Gewährung von Vorschüssen entscheidet der Vorsitzende durch Beschluß.“
  * § 373a Abs 8 Satz 2: „Der Beschluß kann anordnen, daß der Vorschuß innerhalb eines Jahres in Teilbeträgen auszuzahlen ist.“
  * § 373a Abs 8 Satz 3: „Der Beschluß ist dem Antragsteller und dem Verurteilten zuzustellen.“
  * § 373a Abs 8 Satz 4: „Dem Staatsanwalt und dem Antragsteller steht dagegen die binnen vierzehn Tagen nach Bekanntmachung einzubringende Beschwerde an das übergeordnete Gericht zu.“
  * § 373a Abs 8 Satz 5: „Sobald der Beschluß über die Gewährung eines Vorschusses rechtskräftig ist, hat der Vorsitzende die Einbringungsstelle beim Oberlandesgericht Wien um die Auszahlung, allenfalls nach Maßgabe der hierüber getroffenen Anordnung, zu ersuchen.“
  * § 373a Abs 9 Satz 1: „Soweit der Bund einen Vorschuß geleistet hat, gehen die Ansprüche des Antragstellers von Gesetzes wegen auf den Bund über.“
  * § 373a Abs 9 Satz 2: „Für die Wirksamkeit dieses Forderungsüberganges gegenüber dem Verurteilten gelten der letzte Satz des § 1395 und der erste Satz des § 1396 des Allgemeinen bürgerlichen Gesetzbuches dem Sinne nach.“
  * § 373a Abs 9 Satz 3: „Sobald die Ansprüche auf den Bund übergegangen sind, hat der Verurteilte Zahlungen bis zur Höhe des gewährten Vorschusses an die Einbringungsstelle beim Oberlandesgericht Wien zu erbringen.“
  * § 373a Abs 10 Satz 1: „Soweit der Verurteilte keine Zahlungen (Abs. 9) leistet, hat die Einbringungsstelle beim Oberlandesgericht Wien die Forderung zwangsweise hereinzubringen.“
  * § 373a Abs 10 Satz 2: „Soweit eine sofortige zwangsweise Hereinbringung mit Rücksicht auf den Vollzug der Strafe offenbar aussichtslos wäre, kann sie bis nach dessen Beendigung aufgeschoben werden.“
* **§ 373b StPO:**
  * § 373b: „Hat das Opfer im Fall eines Verfalls nach § 20 StGB oder eines erweiterten Verfalls nach § 20b StGB einen vollstreckbaren Exekutionstitel für seine Entschädigung erwirkt und wurde diese noch nicht geleistet, so hat das Opfer unbeschadet des § 373a das Recht zu verlangen, dass seine Ansprüche aus dem vom Bund vereinnahmten Vermögenswert befriedigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text): § 373a: 0 Treffer (das heißt nur, dass unter der Norm ‚StPO §373a‘ im RIS nichts verzeichnet ist, nicht, dass es keine Rechtsprechung gibt, die die Bestimmung anders zitiert; das ist nicht geprüft); § 373b: 4 Treffer (alle gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0119496** (`ECLI:AT:OGH0002:2004:RS0119496`, 12Os117/04; 15Os128/21v; 1Ob101/23v; 2024-03-05; zu § 373b): »Ist im Fall einer Abschöpfung der Bereicherung nach § 20 StGB dem durch die strafbare Handlung Geschädigten eine Entschädigung zwar rechtskräftig zuerkannt, aber noch nicht geleistet worden, so hat der Geschädigte gemäß § 373b StPO unbeschadet des § 373a StPO das Recht zu verlangen, dass seine Ansprüche aus dem vom Bund vereinnahmten Geldbetrag befriedigt werden. Zur Entscheidung über derartige Ansprüche sind die Strafgerichte jedoch nicht berufen, weil ihnen eine Verfügung über die bereits rechtskräftig zu Gunsten des Bundes vereinnahmten Geldbeträge nicht zukommt. Vielmehr steht dem Geschädigten zur Durchsetzung der ihm erwachsenen Rechte, auch ohne vorangehendes Verwaltungsverfahren oder Aufforderungsverfahren, der Zivilrechtsweg gegen den Bund offen.« Gerechnet in `zustaendigFuerEntscheidung373b`.
* **OGH RS0134727** (`ECLI:AT:OGH0002:2024:RS0134727`, 1Ob101/23v; 2024-03-05; zu § 373b): »Der Anspruch nach § 373b StPO besteht nicht nur bei Vorliegen einer rechtskräftigen Entscheidung, sondern auch dann, wenn sich der Verurteilte oder (im selbständigen Verfallsverfahren) ein Haftungsbeteiligter in vollstreckbarer Form, also insbesondere mit gerichtlichem Vergleich, zum Ersatz der Folgen jener Straftat verpflichtet hat, deretwegen auf Verfall erkannt wurde.« Gerechnet in `titelIstVollstreckbar`.
* **OGH RS0101263** (`ECLI:AT:OGH0002:1994:RS0101263`, 1Ob543/94; 1Ob41/95; 6Ob196/04y; 2004-12-15; zu § 373b): »Der dort geregelte Anspruch setzt voraus, daß das Strafgericht bereits auf Abschöpfung der unrechtmäßigen Bereicherung nach § 20 a StGB erkannt und der Bund den Geldbetrag vereinnahmt hat. Nur unter diesen Voraussetzungen können Geschädigte den Anspruch auf eine Entschädigung - nach dem Vorbild der schon verfallenen Haftkaution (§ 191 Abs 3 StPO) - im Zivilrechtsweg durchsetzen, müssen sich dann aber eine verhältnismäßige Befriedigung gefallen lassen, wenn mehrere Geschädigte andrängen und die vereinnahmten Geldbeträge zur Deckung aller Ansprüche nicht ausreichen.« Gerechnet in `befriedigungsanteil` (verhältnismäßige Befriedigung) und `befriedigungsrecht` (Voraussetzungen; Altersvermerk: Abschöpfung nach § 20a der damaligen Fassung).
* **OGH RS0119495** (`ECLI:AT:OGH0002:2004:RS0119495`, 12Os117/04; 2004-11-04; zu § 373b): »Voraussetzung für eine Befriedigung aus dem vom Bund gemäß § 20 StGB vereinnahmten Geldbetrag ist, dass der Anspruch des Geschädigten aus derselben Tat resultiert, die auch der Abschöpfung der Bereicherung zugrunde liegt.« Gerechnet in `befriedigungsrecht` (Altersvermerk: Abschöpfung nach § 20 der damaligen Fassung).

## Spannungen

### § 373b: Verfall (Wortlaut) gegen Abschöpfung der Bereicherung (Rechtssätze)
**Art:** Ergänzung

**Wortlaut:** § 373b: „im Fall eines Verfalls nach § 20 StGB oder eines erweiterten Verfalls nach § 20b StGB“ (NOR40267200)

**Rechtsprechung:** OGH RS0101263 (`ECLI:AT:OGH0002:1994:RS0101263`): »Der dort geregelte Anspruch setzt voraus, daß das Strafgericht bereits auf Abschöpfung der unrechtmäßigen Bereicherung nach § 20 a StGB erkannt und der Bund den Geldbetrag vereinnahmt hat.«

**Modell:** Die Rechtssätze zählen die Abschöpfung der Bereicherung und Geldbeträge der früheren Fassung (Altersvermerk, Wortlaut der damaligen Fassung nicht verglichen); der Wortlaut nennt den Verfall und den erweiterten Verfall und einen vom Bund vereinnahmten Vermögenswert. Das Modell rechnet nach dem Wortlaut (Verfall nach § 20 oder § 20b) und führt die Rechtssätze als Maßstab für die Voraussetzung ‚der Bund hat den Vermögenswert vereinnahmt‘ und für die verhältnismäßige Befriedigung; die Gleichsetzung von Abschöpfung der Bereicherung und Verfall ist Lesart (nicht modelliert).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Offenbar‘ (§ 373a Abs 2, Abs 5):** Wertung (Eingabe).
* **‚Dem Sinne nach‘ (§ 373a Abs 4 Satz 2, Abs 9 Satz 2):** Ob und mit welchem Ergebnis die verwiesene Vorschrift (§ 8 Abs 1 VOG, § 1395 letzter Satz und § 1396 erster Satz ABGB) gilt, ist Eingabe (`verweisDemSinneNach`).
* **‚Soweit‘ (§ 373a Abs 5 Satz 2, Abs 6):** Das Modell zieht den Anspruch gegen Dritte, den vom Verbrechensopfergesetz gedeckten Teil (Z 1) und den Teil außerhalb dessen, was dieses leistet (Z 2), getrennt vom Höchstbetrag ab (Annahme; die Teile überschneiden sich nicht).
* **‚Innerhalb eines Jahres‘ (§ 373a Abs 5 Satz 3, Abs 8 Satz 2):** Das Modell rechnet in Monaten (zwölf) und in der Jahresleistung in Cent (Eingabe); für eine Verteilung auf mehr als zwölf Monate sagt der Satz nichts (kein Umkehrschluss).

## Befunde

* **Voraussetzungen (`vorschuss_373a_beispiele`):** Der Vorschuss nur auf Antrag, nur bei zuerkannter Entschädigung oder gleichgestelltem Titel und bei offenbarer Vereitelung durch den Strafvollzug (Abs 3 ist hinreichend, nicht notwendig: fehlt er, entscheidet die eigene Wertung nach Abs 2); nie an Einzelrechtsnachfolger; nicht bei Zumutbarkeit; ohne Zumutbarkeit und mit den übrigen Voraussetzungen folgt daraus allein nichts (Ermächtigung).
* **Höhe (`hoehe_373a_beispiele`):** Höchstens die Entschädigung, höchstens der Jahresbetrag, bei Vermögensschädigung höchstens die eigentliche Schadloshaltung, abzüglich Ansprüchen gegen Dritte und nach dem Verbrechensopfergesetz.
* **Verfahren (`verfahren_373a_beispiele`):** Entscheidung des Vorsitzenden, Beschwerde der Staatsanwaltschaft und des Antragstellers binnen 14 Tagen (Bekanntmachung am Freitag, dem 11. Dezember 2026: Fristende Montag, der 28. Dezember 2026; am Montag, dem 7. Dezember 2026: Montag, der 21. Dezember 2026), Forderungsübergang und Hereinbringung.
* **Befriedigung (`befriedigung_373b_beispiele`):** § 373b nach Verfall, vollstreckbarem Titel (auch Vergleich), nicht geleisteter Entschädigung; ohne vereinnahmten Vermögenswert oder ohne dieselbe Tat ausgeschlossen (RS0101263, RS0119495); ein offener Titel ergibt ‚offen‘; verhältnismäßige Befriedigung bei Unterdeckung; Zivilrechtsweg gegen den Bund.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent. Der Kalender ist `Grundlagen.Fristende.argKalender`.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 60 Mutanten, 57 gültig, 53 getötet, 4 überlebt, 3 ungültig. Die 4 Überlebenden sind gleichwertig: In `vereitelungOhneWeiteres` und `befriedigungsrecht` sind Operanden von `Wertung.und` vertauscht (kommutativ, assoziativ), in `vorschussGewaehrbar` die Argumente von `Nichtigkeitsgruende.sperrenVerbinden` (symmetrisch), in `VorschussBundOpfer.beschwerdefristEnde` die von `Fristberechnung84.fristende` (Ereignis und Tage werden addiert). Der Mutant des Reviews ist getötet (in `befriedigungsrecht` zählt ein nicht geregelter Titel als erfüllt; Beispiele in `befriedigung_373b_beispiele`). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `titelIstVollstreckbar`, `zustaendigFuerEntscheidung373b`.

## Nicht modelliert

Keine Stelle dieses Moduls ist ausgenommen; alle Sätze sind einer Funktion zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 373a, 373b StPO, OGH RS0119496, RS0134727, RS0101263, RS0119495 | `vorschuss_373a_beispiele`, `hoehe_373a_beispiele`, `verfahren_373a_beispiele`, `befriedigung_373b_beispiele`

namespace AustrianLawLean.StPO.VorschussBundOpfer

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.AntragEinstellung (vonWertungVerbot)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.Nichtigkeitsgruende (sperrenVerbinden geltendmachungMoeglich)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 373a Abs 1 bis 7: Voraussetzungen und Höhe -/

/-- Der Grund der zuerkannten Entschädigung (§ 373a Abs 1 Satz 1). -/
inductive Anspruchsgrund373a where
  | toetungKoerperverletzungOderGesundheitsschaedigung
  | schaedigungAmVermoegen
  | andererGrund
  deriving DecidableEq, Repr

/-- § 373a Abs 1 Satz 1 und 2: Ist dem Privatbeteiligten rechtskräftig eine Entschädigung wegen Tötung, Körperverletzung oder Gesundheitsschädigung oder wegen einer Schädigung am Vermögen zuerkannt worden, so kann der Bund dem Privatbeteiligten oder seinen Erben nach Maßgabe der folgenden Bestimmungen einen Vorschuss auf die Entschädigungssumme gewähren; der
    Zuerkennung im Strafurteil steht die Erlangung eines anderen im Inland vollstreckbaren Exekutionstitels gegen den Verurteilten wegen der den Gegenstand der Verurteilung bildenden strafbaren Handlung durch das Opfer gleich. Die Grundlage der Befugnis ist gegeben (`besteht`), wenn die Entschädigung rechtskräftig zuerkannt wurde (oder ein gleichgestellter Titel vorliegt) und der Grund einer der zwei genannten ist; sonst
    sagt der Absatz nichts (`nichtGeregelt`).
    * @key p373a/abs1/satz1
    * @key p373a/abs1/satz2 -/
def grundlageDesVorschusses (rechtskraeftigZuerkannt gleichgestellterExekutionstitel : Bool) (g : Anspruchsgrund373a) : Ausgang :=
  hinreichend ((rechtskraeftigZuerkannt || gleichgestellterExekutionstitel) && decide (g ≠ .andererGrund))

/-- § 373a Abs 3: Eine Vereitelung der alsbaldigen Zahlung einer Entschädigung im Sinn des Abs 2 ist ohne weiteres anzunehmen, wenn der Verurteilte zwar die über ihn verhängte Geldstrafe, sei es auch in Teilbeträgen, zahlt oder diese Geldstrafe sonst von ihm eingebracht wird, Zahlungen an das Opfer oder seine Erben aber nicht erfolgen und auch im Wege einer Zwangsvollstreckung nicht erwartet werden können:
    Sind alle drei Umstände gegeben, ist die Vereitelung anzunehmen (`besteht`); ist einer verneint, sagt dieser Absatz nichts (`nichtGeregelt`: die Vereitelung kann sich aus Abs 2 allein ergeben, ‚ohne weiteres‘ ist nur hinreichend, kein Umkehrschluss); ist einer offen und keiner verneint, ist das Ergebnis `offen`.
    * @key p373a/abs3 -/
def vereitelungOhneWeiteres (geldstrafeGezahltOderEingebracht zahlungenAnOpferErfolgenNicht zwangsvollstreckungNichtZuErwarten : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und geldstrafeGezahltOderEingebracht (Wertung.und zahlungenAnOpferErfolgenNicht zwangsvollstreckungNichtZuErwarten))

/-- Die Wertung, ob die Vereitelung im Sinn des Abs 2 offenbar ist, unter Abs 3: Ist die Vereitelung nach Abs 3 ohne weiteres anzunehmen (`besteht`), ist sie `ja`; sonst entscheidet allein die eigene Wertung des Gerichts nach Abs 2 (Eingabe `eigeneWertung`); ist Abs 3 `offen`, bleibt es bei `ja` nur, wenn die eigene Wertung `ja` ist, sonst `offen`.
    * @key p373a/abs3 -/
def vereitelungOffenbar (eigeneWertung : Wertung) (nachAbs3 : Ausgang) : Wertung :=
  match nachAbs3 with
  | .besteht => .ja
  | .offen => Wertung.oder eigeneWertung .offen
  | _ => eigeneWertung

/-- § 373a Abs 2 Satz 1 (mit Abs 3), Abs 4 Satz 1 und Abs 5 Satz 1: Ein Vorschuss kann nur auf Antrag des Anspruchsberechtigten und nur insoweit gewährt werden, als es offenbar ist, dass die alsbaldige Zahlung ausschließlich oder überwiegend dadurch vereitelt wird, dass an dem Verurteilten die Freiheits- oder Geldstrafe vollzogen wird (notwendige Bedingungen: Antrag, offenbare Vereitelung; ohne eine ist die Gewährung `ausgeschlossen`).
    Die Vereitelung ist offenbar, wenn Abs 3 sie ohne weiteres anzunehmen erlaubt oder das Gericht sie nach Abs 2 so wertet (`vereitelungOffenbar`). Einzelrechtsnachfolgern, auf die der Anspruch kraft Gesetzes übergegangen ist, kann ein Vorschuss nicht gewährt werden (`ausgeschlossen`). Die Gewährung ist ausgeschlossen, wenn dem Antragsteller mit Rücksicht auf seine Einkommens- und Vermögensverhältnisse, Unterhaltsverpflichtungen und persönlichen Verhältnisse offenbar zugemutet werden kann, die Vereitelung hinzunehmen (Wertung `ja`: `ausgeschlossen`). Sind alle
    Sperren frei, folgt aus ihnen allein nichts; zusammen mit der Grundlage nach Abs 1 `besteht` die Befugnis (Ermächtigung: ‚kann‘), `offen` bleibt `offen`. Die Sperren schlagen die Grundlage.
    * @key p373a/abs2
    * @key p373a/abs4/satz1
    * @key p373a/abs5/satz1 -/
def vorschussGewaehrbar (grundlage : Ausgang) (antragGestellt einzelrechtsnachfolger : Bool) (eigeneWertungDerVereitelung : Wertung) (vereitelungNachAbs3 : Ausgang) (zumutbarHinzunehmen : Wertung) : Ausgang :=
  geltendmachungMoeglich
    (sperrenVerbinden (vonWertungNotwendig (Wertung.ofBool antragGestellt))
      (sperrenVerbinden (vonWertungNotwendig (vereitelungOffenbar eigeneWertungDerVereitelung vereitelungNachAbs3))
        (sperrenVerbinden (if einzelrechtsnachfolger then .ausgeschlossen else .nichtGeregelt) (vonWertungVerbot zumutbarHinzunehmen))))
    grundlage

/-- Die Art der Entschädigung für die Höhe (§ 373a Abs 7). -/
inductive Schaedigungsart373a where
  | person
  | vermoegen
  deriving DecidableEq, Repr

/-- § 373a Abs 5 Satz 2 und 3, Abs 6 und Abs 7: Ein Vorschuss kann nicht gewährt werden, soweit der Antragsteller gegen einen Dritten Anspruch auf entsprechende Leistungen hat und die Verfolgung zumutbar und nicht offenbar aussichtslos ist (Satz 2), und er darf jenen Entschädigungsbetrag nicht übersteigen, der vom Verurteilten ohne den Strafvollzug innerhalb eines Jahres hätte geleistet werden können (Satz 3). Die Gewährung ist ausgeschlossen, soweit
    ein Anspruch nach dem Verbrechensopfergesetz gegeben ist (Abs 6 Z 1: der Teil des Anspruchs, den dieser Anspruch deckt) oder soweit der Anspruch sich auf Leistungen erstreckt, die bei Ansprüchen nach diesem Gesetz nicht zu erbringen wären (Z 2: ein eigener Teil, der Teil des Anspruchs außerhalb dessen, was das Verbrechensopfergesetz leisten würde). Vorschüsse auf Ansprüche wegen Schädigung am Vermögen sind nur bis zum Ausmaß der eigentlichen Schadloshaltung zu gewähren (Abs 7). Der Höchstbetrag ist das kleinste von Entschädigung, Jahresbetrag und (bei Vermögensschädigung) eigentlicher Schadloshaltung, vermindert um den
    zumutbar verfolgbaren Anspruch gegen Dritte, den Teil nach Z 1 und den Teil nach Z 2 (die ausgeschlossenen Teile; Annahmen: Abzug vom Höchstbetrag, die Teile überschneiden sich nicht; der Aufrufer gibt sie getrennt an). Der Vorschuss übersteigt nie die zuerkannte Entschädigung.
    * @key p373a/abs5/satz2
    * @key p373a/abs5/satz3
    * @key p373a/abs6/satz1
    * @key p373a/abs6/z1
    * @key p373a/abs6/z2
    * @key p373a/abs7 -/
def vorschussHoechstbetrag (entschaedigung jahresbetrag : Nat) (art : Schaedigungsart373a) (eigentlicheSchadloshaltung anspruchGegenDritten teilDesAnspruchsGedecktDurchVog teilDesAnspruchsAusserhalbVog : Nat) : Nat :=
  let basis := min entschaedigung jahresbetrag
  let grenze := match art with
    | .person => basis
    | .vermoegen => min basis eigentlicheSchadloshaltung
  grenze - anspruchGegenDritten - teilDesAnspruchsGedecktDurchVog - teilDesAnspruchsAusserhalbVog

/-- § 373a Abs 4 Satz 2 und Abs 9 Satz 2: Die verwiesene Vorschrift (§ 8 Abs 1 des Verbrechensopfergesetzes; § 1395 letzter Satz und § 1396 erster Satz ABGB) gilt dem Sinne nach: Das Ergebnis ist das der verwiesenen Vorschrift (Eingabe), wenn die sinngemäße Geltung `ja` ist; bei `nein` sagt der Satz nichts (`nichtGeregelt`); bei `offen` bleibt es offen, soweit das Ergebnis der Vorschrift etwas sagt.
    * @key p373a/abs4/satz2
    * @key p373a/abs9/satz2 -/
def verweisDemSinneNach (gilt : Wertung) (ergebnisDerVorschrift : Ausgang) : Ausgang :=
  match gilt with
  | .ja => ergebnisDerVorschrift
  | .nein => .nichtGeregelt
  | .offen => if ergebnisDerVorschrift = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## § 373a Abs 8 bis 10: Verfahren und Rückgriff -/

/-- Wer an dem Beschluss beteiligt ist (§ 373a Abs 8). -/
inductive Person373a where
  | vorsitzender
  | staatsanwalt
  | antragsteller
  | verurteilter
  | anderePerson
  deriving DecidableEq, Repr

/-- § 373a Abs 8 Satz 1: Über Anträge auf Gewährung von Vorschüssen entscheidet der Vorsitzende durch Beschluss (`besteht` für den Vorsitzenden; jede andere Person nennt der Satz nicht: `nichtGeregelt`).
    * @key p373a/abs8/satz1 -/
def entscheidetUeberAntrag (p : Person373a) : Ausgang := if p = .vorsitzender then .besteht else .nichtGeregelt

/-- § 373a Abs 8 Satz 2: Der Beschluss kann anordnen, dass der Vorschuss innerhalb eines Jahres in Teilbeträgen auszuzahlen ist: Die Anordnung von Teilbeträgen innerhalb von höchstens zwölf Monaten ist eine Befugnis (`besteht`); für eine längere Verteilung sagt der Satz nichts (`nichtGeregelt`: ein Verbot ist ihm nicht zu entnehmen, kein Umkehrschluss).
    * @key p373a/abs8/satz2 -/
def teilbetraegeAnordnen (monate : Nat) : Ausgang := if monate ≤ 12 then .besteht else .nichtGeregelt

/-- § 373a Abs 8 Satz 3: Der Beschluss ist dem Antragsteller und dem Verurteilten zuzustellen (`besteht` für beide; für jede andere Person sagt der Satz nichts: `nichtGeregelt`).
    * @key p373a/abs8/satz3 -/
def zuzustellenAn (p : Person373a) : Ausgang := if p = .antragsteller || p = .verurteilter then .besteht else .nichtGeregelt

/-- Das Ende der Beschwerdefrist von vierzehn Tagen nach Bekanntmachung (§ 373a Abs 8 Satz 4, zweiter Teil): Tagesfrist nach § 84 Abs 1 Z 3 und Z 5.
    * @key p373a/abs8/satz4 -/
def beschwerdefristEnde (k : Fristkalender) (bekanntmachung : Tag) : Tag := fristende k bekanntmachung 14

/-- Die Beschwerde an einem Tag ist rechtzeitig, wenn sie spätestens am Fristende eingebracht wird (§ 373a Abs 8 Satz 4, § 84 Abs 1 Z 5). -/
def beschwerdeRechtzeitig (k : Fristkalender) (bekanntmachung tag : Tag) : Bool := decide (tag ≤ beschwerdefristEnde k bekanntmachung)

/-- § 373a Abs 8 Satz 4, erster und zweiter Teil: Dem Staatsanwalt und dem Antragsteller steht die binnen vierzehn Tagen nach Bekanntmachung einzubringende Beschwerde an das übergeordnete Gericht zu: Für beide `besteht` sie, wenn sie innerhalb der Frist (`beschwerdeRechtzeitig`, Bekanntmachung und Tag der Beschwerde als Eingaben, Kalender als Eingabe) eingebracht wird; für eine spätere Beschwerde ist sie `ausgeschlossen` (die Frist gehört zum Satz); für den Verurteilten und andere sagt der Satz nichts (`nichtGeregelt`, kein ‚nur‘ im Text).
    * @key p373a/abs8/satz4 -/
def beschwerdeBerechtigt (p : Person373a) (k : Fristkalender) (bekanntmachung tag : Tag) : Ausgang :=
  if p = .staatsanwalt || p = .antragsteller then (if beschwerdeRechtzeitig k bekanntmachung tag then .besteht else .ausgeschlossen) else .nichtGeregelt

/-- § 373a Abs 8 Satz 5: Sobald der Beschluss über die Gewährung eines Vorschusses rechtskräftig ist, hat der Vorsitzende die Einbringungsstelle beim Oberlandesgericht Wien um die Auszahlung zu ersuchen (`besteht` die Pflicht bei Rechtskraft; sonst `nichtGeregelt`).
    * @key p373a/abs8/satz5 -/
def ersuchenUmAuszahlung (beschlussRechtskraeftig : Bool) : Ausgang := hinreichend beschlussRechtskraeftig

/-- § 373a Abs 9 Satz 1: Soweit der Bund einen Vorschuss geleistet hat, gehen die Ansprüche des Antragstellers von Gesetzes wegen auf den Bund über: Der Übergang erfasst den Betrag des geleisteten Vorschusses, nie mehr als den Anspruch (in Cent).
    * @key p373a/abs9/satz1 -/
def forderungsuebergang (anspruch vorschussGeleistet : Nat) : Nat := min anspruch vorschussGeleistet

/-- § 373a Abs 9 Satz 3: Sobald die Ansprüche auf den Bund übergegangen sind, hat der Verurteilte Zahlungen bis zur Höhe des gewährten Vorschusses an die Einbringungsstelle zu erbringen (`besteht` die Pflicht nach dem Übergang; sonst `nichtGeregelt`).
    * @key p373a/abs9/satz3 -/
def zahlungspflichtDesVerurteilten (anspruecheUebergegangen : Bool) : Ausgang := hinreichend anspruecheUebergegangen

/-- § 373a Abs 10 Satz 1 und 2: Soweit der Verurteilte keine Zahlungen leistet, hat die Einbringungsstelle die Forderung zwangsweise hereinzubringen (`besteht` die Pflicht); soweit eine sofortige zwangsweise Hereinbringung mit Rücksicht auf den Vollzug der Strafe offenbar aussichtslos wäre, kann sie bis nach dessen Beendigung aufgeschoben werden (Wertung `ja`: Aufschub möglich).
    Ohne Zahlungsausfall sagt der Absatz nichts (`nichtGeregelt`).
    * @key p373a/abs10/satz1
    * @key p373a/abs10/satz2 -/
def hereinbringung (verurteilterLeistetKeineZahlungen : Bool) (sofortigeHereinbringungOffenbarAussichtslos : Wertung) : Ausgang × Ausgang :=
  (hinreichend verurteilterLeistetKeineZahlungen, vonWertungHinreichend sofortigeHereinbringungOffenbarAussichtslos)

/-! ## § 373b: Befriedigung aus dem vereinnahmten Vermögenswert -/

/-- Die Art des vollstreckbaren Titels (§ 373b, RS0134727). -/
inductive Titelart where
  | rechtskraeftigesUrteil
  | gerichtlicherVergleich
  | andererTitel
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0134727) zu § 373b: Der Anspruch besteht nicht nur bei Vorliegen einer rechtskräftigen Entscheidung, sondern auch dann, wenn sich der Verurteilte oder (im selbständigen Verfallsverfahren) ein Haftungsbeteiligter in vollstreckbarer Form, also insbesondere mit gerichtlichem Vergleich, zum Ersatz der Folgen der Straftat verpflichtet hat: Ein rechtskräftiges Urteil und ein gerichtlicher Vergleich
    sind vollstreckbare Titel (`besteht`); für jeden anderen Titel sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 373b. -/
def titelIstVollstreckbar (t : Titelart) : Ausgang :=
  match t with
  | .rechtskraeftigesUrteil | .gerichtlicherVergleich => .besteht
  | .andererTitel => .nichtGeregelt

/-- § 373b und RS0101263, RS0119495: Hat das Opfer im Fall eines Verfalls nach § 20 StGB oder eines erweiterten Verfalls nach § 20b StGB einen vollstreckbaren Exekutionstitel für seine Entschädigung erwirkt und wurde diese noch nicht geleistet, so hat das Opfer unbeschadet des § 373a das Recht zu verlangen, dass seine Ansprüche aus dem vom Bund vereinnahmten Vermögenswert befriedigt werden. Der Anspruch setzt voraus, dass der Bund den Geldbetrag
    vereinnahmt hat (RS0101263), und Voraussetzung ist, dass der Anspruch des Geschädigten aus derselben Tat resultiert, die dem Verfall zugrunde liegt (RS0119495): Beides sind notwendige Bedingungen (Rechtssätze zur früheren Fassung, Altersvermerk); fehlt eine, ist das Recht `ausgeschlossen`. Sonst gilt der Text: Sind Verfall oder erweiterter Verfall, ein vollstreckbarer Titel (Ergebnis von `titelIstVollstreckbar`; `offen`, wenn dieses offen ist) und die noch nicht geleistete Entschädigung gegeben, `besteht` das Recht (Wortlaut: hinreichend); fehlt eine dieser Voraussetzungen, sagt der Text nichts (`nichtGeregelt`); ein offener Titel macht das Ergebnis `offen`, soweit keine Sperre fest steht.
    * @key p373b/t1 -/
def befriedigungsrecht (verfallNach20Oder20b : Bool) (titel : Ausgang) (entschaedigungNochNichtGeleistet bundHatVermoegenswertVereinnahmt ansprucheAusDerselbenTat : Bool) : Ausgang :=
  let titelWertung := match titel with
    | .besteht => Wertung.ja
    | .offen => Wertung.offen
    | _ => Wertung.nein
  geltendmachungMoeglich
    (if bundHatVermoegenswertVereinnahmt && ansprucheAusDerselbenTat then .nichtGeregelt else .ausgeschlossen)
    (vonWertungHinreichend (Wertung.und (Wertung.ofBool verfallNach20Oder20b) (Wertung.und titelWertung (Wertung.ofBool entschaedigungNochNichtGeleistet))))

/-- Wer über Ansprüche nach § 373b entscheidet (RS0119496). -/
inductive Weg373b where
  | strafgericht
  | zivilrechtswegGegenDenBund
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0119496) zu § 373b: Zur Entscheidung über derartige Ansprüche sind die Strafgerichte nicht berufen, weil ihnen eine Verfügung über die bereits rechtskräftig zugunsten des Bundes vereinnahmten Geldbeträge nicht zukommt; dem Geschädigten steht zur Durchsetzung, auch ohne vorangehendes Verwaltungsverfahren oder Aufforderungsverfahren, der Zivilrechtsweg gegen den Bund offen: Der Zivilrechtsweg `besteht`, die Entscheidung durch das Strafgericht ist `ausgeschlossen`.
    * Rechtsprechung zu § 373b. -/
def zustaendigFuerEntscheidung373b (w : Weg373b) : Ausgang :=
  match w with
  | .strafgericht => .ausgeschlossen
  | .zivilrechtswegGegenDenBund => .besteht

/-- Rechtsprechung (RS0101263) zu § 373b: Mehrere Geschädigte müssen sich eine verhältnismäßige Befriedigung gefallen lassen, wenn die vereinnahmten Geldbeträge zur Deckung aller Ansprüche nicht ausreichen: Der Anteil eines Anspruchs ist sein Betrag, wenn die Summe aller Ansprüche gedeckt ist, sonst sein verhältnismäßiger Teil des vereinnahmten Betrags (Cent, abgerundet).
    * Rechtsprechung zu § 373b. -/
def befriedigungsanteil (anspruch summeAllerAnsprueche vereinnahmt : Nat) : Nat :=
  if summeAllerAnsprueche ≤ vereinnahmt then anspruch else anspruch * vereinnahmt / summeAllerAnsprueche

/-! ## Sätze -/

/-- Der Vorschuss übersteigt nie die zuerkannte Entschädigung und nie den Jahresbetrag (für jede Art, jeden Anspruch gegen Dritte und jeden Anspruch nach dem Verbrechensopfergesetz). -/
theorem vorschuss_nie_ueber_entschaedigung (e j : Nat) (a : Schaedigungsart373a) (s d v w : Nat) :
    vorschussHoechstbetrag e j a s d v w ≤ e ∧ vorschussHoechstbetrag e j a s d v w ≤ j := by
  unfold vorschussHoechstbetrag
  cases a <;> simp <;> omega

/-- Bei Vermögensschädigung geht der Vorschuss nie über die eigentliche Schadloshaltung (Abs 7). -/
theorem vermoegen_nie_ueber_schadloshaltung (e j s d v w : Nat) : vorschussHoechstbetrag e j .vermoegen s d v w ≤ s := by
  unfold vorschussHoechstbetrag
  simp
  omega

/-- Ohne Antrag wird der Vorschuss nie gewährt, für jede Grundlage und jede Eingabe der Wertungen (Abs 2). -/
theorem ohne_antrag_kein_vorschuss (g : Ausgang) (e : Bool) (v : Wertung) (a : Ausgang) (z : Wertung) : vorschussGewaehrbar g false e v a z = .ausgeschlossen := by
  cases g <;> cases e <;> cases v <;> cases a <;> cases z <;> decide

/-- Abs 3 ist hinreichend, nicht notwendig: Sind die drei Umstände gegeben (`ja`), ist die Vereitelung für Abs 2 anzunehmen, was die eigene Wertung des Gerichts auch sei; fehlt einer, entscheidet Abs 3 nichts (`nichtGeregelt`, nie `ausgeschlossen`), und die eigene Wertung gilt unverändert. -/
theorem vereitelung_abs3_hinreichend (w : Wertung) (a b c : Wertung) :
    vereitelungOffenbar w (vereitelungOhneWeiteres .ja .ja .ja) = .ja ∧
    (vereitelungOhneWeiteres .nein b c = .nichtGeregelt ∧ vereitelungOffenbar w (vereitelungOhneWeiteres .nein b c) = w) ∧
    (vereitelungOhneWeiteres a b c ≠ .ausgeschlossen) := by
  refine ⟨?_, ?_, ?_⟩
  · cases w <;> decide
  · cases w <;> cases b <;> cases c <;> decide
  · cases a <;> cases b <;> cases c <;> decide

/-- Der Übergang der Forderung geht nie über den Anspruch hinaus. -/
theorem uebergang_nie_ueber_anspruch (a v : Nat) : forderungsuebergang a v ≤ a := by
  unfold forderungsuebergang; omega

/-- Der Anteil an der verhältnismäßigen Befriedigung übersteigt nie den Anspruch, wenn der Anspruch in der Summe enthalten ist. -/
theorem anteil_nie_ueber_anspruch (a s v : Nat) (h : a ≤ s) : befriedigungsanteil a s v ≤ a := by
  unfold befriedigungsanteil
  split
  · exact Nat.le_refl a
  · rename_i hs
    have : v < s := by omega
    rcases Nat.eq_zero_or_pos s with rfl | hp
    · omega
    · rw [Nat.div_le_iff_le_mul_add_pred hp]
      calc a * v ≤ a * s := Nat.mul_le_mul_left a (Nat.le_of_lt this)
        _ ≤ s * a + (s - 1) := by rw [Nat.mul_comm]; omega

/-- Beispiele zu den Voraussetzungen: Die Grundlage mit zuerkannter Entschädigung oder gleichgestelltem Titel und genanntem Grund; die Vereitelung ohne weiteres bei gezahlter Geldstrafe, fehlenden Zahlungen und fehlender Aussicht auf Zwangsvollstreckung; alle Voraussetzungen erfüllt: Befugnis; ohne Antrag, ohne offenbare Vereitelung, bei
    Einzelrechtsnachfolger oder zumutbarem Hinnehmen: nicht; offen bleibt offen; das sinngemäß verwiesene Ergebnis. -/
theorem vorschuss_373a_beispiele :
    grundlageDesVorschusses true false .toetungKoerperverletzungOderGesundheitsschaedigung = .besteht ∧ grundlageDesVorschusses false true .schaedigungAmVermoegen = .besteht ∧
    grundlageDesVorschusses false false .schaedigungAmVermoegen = .nichtGeregelt ∧ grundlageDesVorschusses true false .andererGrund = .nichtGeregelt ∧
    vereitelungOhneWeiteres .ja .ja .ja = .besteht ∧ vereitelungOhneWeiteres .ja .ja .nein = .nichtGeregelt ∧ vereitelungOhneWeiteres .ja .offen .ja = .offen ∧
    vereitelungOhneWeiteres .nein .offen .ja = .nichtGeregelt ∧
    vereitelungOffenbar .nein .besteht = .ja ∧ vereitelungOffenbar .nein .nichtGeregelt = .nein ∧ vereitelungOffenbar .ja .nichtGeregelt = .ja ∧
    vereitelungOffenbar .nein .offen = .offen ∧ vereitelungOffenbar .ja .offen = .ja ∧
    vorschussGewaehrbar .besteht true false .ja .nichtGeregelt .nein = .besteht ∧ vorschussGewaehrbar .besteht false false .ja .nichtGeregelt .nein = .ausgeschlossen ∧
    vorschussGewaehrbar .besteht true false .nein .nichtGeregelt .nein = .ausgeschlossen ∧ vorschussGewaehrbar .besteht true true .ja .nichtGeregelt .nein = .ausgeschlossen ∧
    vorschussGewaehrbar .besteht true false .ja .nichtGeregelt .ja = .ausgeschlossen ∧ vorschussGewaehrbar .nichtGeregelt true false .ja .nichtGeregelt .nein = .nichtGeregelt ∧
    vorschussGewaehrbar .besteht true false .offen .nichtGeregelt .nein = .offen ∧ vorschussGewaehrbar .besteht true false .ja .nichtGeregelt .offen = .offen ∧
    vorschussGewaehrbar .besteht true false .nein .besteht .nein = .besteht ∧ vorschussGewaehrbar .besteht true false .nein .offen .nein = .offen ∧
    verweisDemSinneNach .ja .ausgeschlossen = .ausgeschlossen ∧ verweisDemSinneNach .nein .ausgeschlossen = .nichtGeregelt ∧ verweisDemSinneNach .offen .ausgeschlossen = .offen ∧
    verweisDemSinneNach .offen .nichtGeregelt = .nichtGeregelt := by
  decide

/-- Beispiele zur Höhe (Cent): Entschädigung 500 000, Jahresbetrag 300 000: höchstens 300 000; bei Vermögensschädigung mit eigentlicher Schadloshaltung 200 000: höchstens 200 000; Abzug eines zumutbar verfolgbaren Anspruchs gegen Dritte von 50 000 und eines Anspruchs nach dem Verbrechensopfergesetz von 30 000; der Abzug nie unter null. -/
theorem hoehe_373a_beispiele :
    vorschussHoechstbetrag 500000 300000 .person 0 0 0 0 = 300000 ∧ vorschussHoechstbetrag 500000 300000 .vermoegen 200000 0 0 0 = 200000 ∧
    vorschussHoechstbetrag 500000 300000 .person 0 50000 30000 0 = 220000 ∧ vorschussHoechstbetrag 500000 300000 .person 0 400000 0 0 = 0 ∧
    vorschussHoechstbetrag 500000 300000 .person 0 0 0 40000 = 260000 ∧ vorschussHoechstbetrag 500000 300000 .person 0 50000 30000 40000 = 180000 ∧
    vorschussHoechstbetrag 100000 300000 .person 0 0 0 0 = 100000 := by
  decide

/-- Beispiele zum Verfahren: Der Vorsitzende entscheidet; Teilbeträge bis zwölf Monate; Zustellung an Antragsteller und Verurteilten; Beschwerde der Staatsanwaltschaft und des Antragstellers; die Frist (Bekanntmachung am Freitag, dem 11. Dezember 2026: 14 Tage später ist Freitag, der 25. Dezember (Christtag), Samstag (Stefanitag), Sonntag, also Montag, der 28. Dezember 2026); das Ersuchen um Auszahlung; der Forderungsübergang;
    Zahlung und Hereinbringung. -/
theorem verfahren_373a_beispiele :
    entscheidetUeberAntrag .vorsitzender = .besteht ∧ entscheidetUeberAntrag .staatsanwalt = .nichtGeregelt ∧
    teilbetraegeAnordnen 12 = .besteht ∧ teilbetraegeAnordnen 13 = .nichtGeregelt ∧
    zuzustellenAn .antragsteller = .besteht ∧ zuzustellenAn .verurteilter = .besteht ∧ zuzustellenAn .staatsanwalt = .nichtGeregelt ∧
    beschwerdeBerechtigt .staatsanwalt (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = .besteht ∧ beschwerdeBerechtigt .antragsteller (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = .besteht ∧
    beschwerdeBerechtigt .antragsteller (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 29) = .ausgeschlossen ∧
    beschwerdeBerechtigt .verurteilter (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = .nichtGeregelt ∧
    beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 11) = tagNr 2026 12 28 ∧ beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    beschwerdeRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = true ∧ beschwerdeRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 29) = false ∧
    ersuchenUmAuszahlung true = .besteht ∧ ersuchenUmAuszahlung false = .nichtGeregelt ∧
    forderungsuebergang 500000 200000 = 200000 ∧ forderungsuebergang 100000 200000 = 100000 ∧
    zahlungspflichtDesVerurteilten true = .besteht ∧ zahlungspflichtDesVerurteilten false = .nichtGeregelt ∧
    hereinbringung true .ja = (.besteht, .besteht) ∧ hereinbringung true .nein = (.besteht, .nichtGeregelt) ∧ hereinbringung false .offen = (.nichtGeregelt, .offen) := by
  decide +kernel

/-- Beispiele zu § 373b: Das Recht bei Verfall, vollstreckbarem Titel (Urteil oder Vergleich, nicht ein anderer), nicht geleisteter Entschädigung, vereinnahmtem Vermögenswert und derselben Tat; fehlt eine Voraussetzung, nichts; der Zivilrechtsweg gegen den Bund; die verhältnismäßige Befriedigung (Ansprüche 600 000 und 400 000 bei vereinnahmten 500 000: 300 000 und 200 000; gedeckt: voller Anspruch). -/
theorem befriedigung_373b_beispiele :
    titelIstVollstreckbar .rechtskraeftigesUrteil = .besteht ∧ titelIstVollstreckbar .gerichtlicherVergleich = .besteht ∧ titelIstVollstreckbar .andererTitel = .nichtGeregelt ∧
    befriedigungsrecht true .besteht true true true = .besteht ∧ befriedigungsrecht false .besteht true true true = .nichtGeregelt ∧ befriedigungsrecht true .nichtGeregelt true true true = .nichtGeregelt ∧
    befriedigungsrecht true .besteht false true true = .nichtGeregelt ∧ befriedigungsrecht true .besteht true false true = .ausgeschlossen ∧ befriedigungsrecht true .besteht true true false = .ausgeschlossen ∧
    befriedigungsrecht true .offen true true true = .offen ∧ befriedigungsrecht true .offen true false true = .ausgeschlossen ∧ befriedigungsrecht false .offen true true true = .nichtGeregelt ∧
    befriedigungsrecht true .besteht false false false = .ausgeschlossen ∧
    zustaendigFuerEntscheidung373b .strafgericht = .ausgeschlossen ∧ zustaendigFuerEntscheidung373b .zivilrechtswegGegenDenBund = .besteht ∧
    befriedigungsanteil 600000 1000000 500000 = 300000 ∧ befriedigungsanteil 400000 1000000 500000 = 200000 ∧ befriedigungsanteil 400000 1000000 1000000 = 400000 := by
  decide

end AustrianLawLean.StPO.VorschussBundOpfer

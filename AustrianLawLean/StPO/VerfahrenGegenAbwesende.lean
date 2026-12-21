import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.AbbrechungErmittlungsverfahren
import AustrianLawLean.StPO.Beendigung

/-!
# Verfahren gegen Abwesende (§§ 412, 427, 428 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 412 (`NOR40093504`), § 427 (`NOR40181057`), § 428 (`NOR12030760`).

Das Modul rechnet, **wann die Hauptverhandlung in Abwesenheit des Angeklagten durchgeführt werden darf** (Abs 1 und 2: Vergehen, Vernehmung nach §§ 164 oder 165, persönliche Zustellung der Ladung als notwendige Bedingungen; dazu die Sperren aus dem Rechtssatz: ersichtliches unabweisbares Hindernis, Erforderlichkeit der Anwesenheit nach dem Vorsitzenden, Jugendstrafverfahren), **wann ein Verstoß nichtig macht** (mit der Ausnahme der persönlichen Zustimmung), **was bei Undurchführbarkeit geschieht** (Vertagung und Vorführung oder Vorgehen nach § 197 Abs 1, mit der Brücke zu `AbbrechungErmittlungsverfahren.abzubrechen`), **den Einspruch** (Frist von vierzehn Tagen über `Fristberechnung84.fristende`, Anmeldung von Nichtigkeitsbeschwerde und Berufung nach Ablauf der Anmeldefrist mit Brücke zu `Beendigung.anmeldungRechtzeitig`, Stattgabe bei unabweisbarem Hindernis, Entscheidung in nichtöffentlicher Sitzung, Reihenfolge der Prüfung) und die Pflichten des § 428 gegenüber den anwesenden Mitangeklagten. § 412 ist aufgehoben (BGBl. I Nr. 93/2007).

Zitate:
* **§ 412 StPO:**
* **§ 427 StPO:**
  * § 427 Abs 1 Satz 1: „Ist der Angeklagte bei der Hauptverhandlung nicht erschienen, so darf bei sonstiger Nichtigkeit in seiner Abwesenheit die Hauptverhandlung nur dann durchgeführt und das Urteil gefällt werden, wenn es sich um ein Vergehen handelt, der Angeklagte gemäß §§ 164 oder 165 zum Anklagevorwurf vernommen wurde und ihm die Ladung zur Hauptverhandlung persönlich zugestellt wurde.“
  * § 427 Abs 1 Satz 2: „Das Urteil ist in diesem Fall dem Angeklagten in seiner schriftlichen Ausfertigung zuzustellen.“
  * § 427 Abs 2 Satz 1: „Soweit die Hauptverhandlung in Abwesenheit des Angeklagten nicht durchgeführt werden kann, sei es, weil die Voraussetzungen gemäß Abs. 1 nicht vorliegen oder der Vorsitzende die Anwesenheit des Angeklagten zur umfassenden Beurteilung des Anklagevorwurfs für erforderlich hält, so ist die Hauptverhandlung gemäß § 226 zu vertagen und gegebenenfalls die Vorführung des Angeklagten anzuordnen.“
  * § 427 Abs 2 Satz 2: „Ist der Angeklagte jedoch flüchtig oder unbekannten Aufenthalts, so ist gemäß § 197 Abs. 1 vorzugehen.“
  * § 427 Abs 2 Satz 3: „§ 197 Abs. 2b gilt sinngemäß.“
  * § 427 Abs 3 Satz 1: „Gegen das in Abwesenheit des Angeklagten gefällte Urteil kann dieser beim Landesgericht innerhalb von vierzehn Tagen Einspruch erheben.“
  * § 427 Abs 3 Satz 2: „Die Nichtigkeitsbeschwerde und die Berufung gegen ein Abwesenheitsurteil können auch nach Ablauf der Anmeldungsfrist zusammen mit dem Einspruch angemeldet werden.“
  * § 427 Abs 3 Satz 3: „Dem Einspruch ist stattzugeben, wenn nachgewiesen wird, daß der Angeklagte durch ein unabweisbares Hindernis abgehalten wurde, in der Hauptverhandlung zu erscheinen.“
  * § 427 Abs 3 Satz 4: „In diesem Fall ist eine neue Hauptverhandlung anzuordnen.“
  * § 427 Abs 3 Satz 5: „Über den Einspruch entscheidet das Oberlandesgericht nach Anhörung der Oberstaatsanwaltschaft in nichtöffentlicher Sitzung.“
  * § 427 Abs 3 Satz 6: „Weist es den Einspruch zurück, so steht dem Angeklagten gegen das Urteil ein Rechtsmittel nicht mehr offen.“
  * § 427 Abs 3 Satz 7: „Hat der Verurteilte zugleich mit dem Einspruche die Nichtigkeitsbeschwerde oder die Berufung ergriffen oder liegt eine von anderer Seite ergriffene Berufung oder Nichtigkeitsbeschwerde vor, so ist von dem Gerichte, dem die Akten nach Vorschrift der §§ 285 und 294 vorgelegt werden, vorerst über den Einspruch in nichtöffentlicher Sitzung nach Anhörung der Staatsanwaltschaft zu entscheiden; nur wenn der Einspruch zurückgewiesen wird, ist in die Prüfung der Berufung oder Nichtigkeitsbeschwerde einzugehen.“
* **§ 428 StPO:**
  * § 428 Satz 1: „Durch das Nichterscheinen eines Angeklagten und das dadurch veranlaßte Ungehorsamverfahren darf das Verfahren gegen die anwesenden Mitangeklagten nicht verzögert werden.“
  * § 428 Satz 2: „Werden in solchen Fällen Gegenstände, die zur Überweisung der Angeklagten dienen können, den Eigentümern zurückgestellt, so kann diesen die Verpflichtung auferlegt werden, die Beweisstücke auf Begehren wieder beizubringen.“
  * § 428 Satz 3: „Zugleich ist eine genaue Beschreibung der zurückgestellten Gegenstände zu den Akten zu bringen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 412: 6 (gelesen: 6); § 427: 119 (gelesen: 10); § 428: 0. **Bei § 427 sind die weiteren 109 Treffer nicht gelesen.** Dass das RIS zu § 428 nichts verzeichnet, heißt nicht, dass es dazu keine Rechtsprechung gibt, die ihn anders zitiert (nicht geprüft). Nicht abgefragt: VwGH und VfGH.
* § 427, OGH **RS0128200** (`ECLI:AT:OGH0002:2012:RS0128200`, 12Os96/12b; 13Os122/17s; 11Ns9/20t; 21Ds5/25k; 24Ds5/26h; 2026-10-05): »Die Möglichkeit der Beteiligung des Beschuldigten bei einer Verhandlung durch „Zuschaltung“ mittels technischer Einrichtungen zur Wort- und Bildübertragung („Videokonferenz“) sieht die Strafprozessordnung nur für die Durchführung einer Haftverhandlung (§ 176 Abs 3 iVm § 153 Abs 4 StPO), nicht jedoch für die Hauptverhandlung vor. Ist für das Gericht ersichtlich, dass dem Angeklagten ein (persönliches) Erscheinen bei Gericht zufolge eines „unabweisbaren Hindernisses“ verwehrt ist, so kommt ein Verfahren in Abwesenheit von vornherein nicht in Betracht.« Gerechnet in `abwesenheitsverfahrenZulaessig` (ein ersichtliches unabweisbares Hindernis schließt das Abwesenheitsverfahren von vornherein aus: Sperre). Der Rechtssatz sagt außerdem, dass die Strafprozessordnung die Zuschaltung des Beschuldigten per Videokonferenz nur für die Haftverhandlung vorsieht (nicht modelliert: keine Rechenregel zu § 427).
* § 427, OGH **RS0143808** (`ECLI:AT:OGH0002:2026:RS0143808`, 12Os80/26w; 2026-08-05): »Erklärt der Angeklagte persönlich und unmissverständlich seine Zustimmung zur Verhandlung in Abwesenheit, liegt der mit der Behauptung einer Verletzung des § 427 Abs 1 StPO geltend gemachte Nichtigkeitsgrund gemäß § 281 Abs 1 Z 3 StPO nicht vor.« Gerechnet in `nichtigkeitWegenAbwesenheit` (persönliche und unmissverständliche Zustimmung des Angeklagten: der Nichtigkeitsgrund wegen Verletzung des Abs 1 liegt nicht vor; der Rechtssatz von 2026 nennt Abs 1 und Z 3 des § 281 Abs 1).
* § 427, OGH **RS0115797** (`ECLI:AT:OGH0002:2001:RS0115797`, 14Os79/99; 11Os52/06s; 11Os16/16m (11Os17/16h); 13Os122/17s; 15Os70/24v (15Os71/24s); 12Os80/26w; 2026-08-05): »Es ist grundsätzlich - nämlich in einem auf den Schutzzweck des § 427 StPO abgestimmten Bereich (keine Anklageausdehnung) - zulässig, dass der Angeklagte persönlich auf seine Anwesenheit bei Teilen der Hauptverhandlung selbst wegen eines Verbrechens verzichtet.« Gerechnet in `verzichtAufAnwesenheitBeiTeilen` (grundsätzlich zulässig, in einem auf den Schutzzweck abgestimmten Bereich: Wertung als Eingabe).
* § 427, OGH **RS0110758** (`ECLI:AT:OGH0002:1998:RS0110758`, 15Os161/98 (15Os162/98); 15Os146/11d; 11Os41/25a; 2025-07-01): »Bereits aus dem Regelungsinhalt des § 427 Abs 1 StPO ergibt sich, daß der Gesetzgeber in der Durchführung der Hauptverhandlung über ein Verbrechen in Abwesenheit des - wenngleich ordnungsgemäß geladenen und gerichtlich vernommenen - Angeklagten grundsätzlich einen wesentlichen Nachteil (§ 281 Abs 3 StPO) für diesen erblickt. Nur bei Vorliegen konkreter, besonderer Umstände könnte fallbezogen eine Benachteiligung verneint werden.« Gerechnet in `wesentlicherNachteil` (beim Verbrechen ‚grundsätzlich‘ ein wesentlicher Nachteil, nur bei konkreten besonderen Umständen zu verneinen; der Rechtssatz ist von 1998 und zur Fassung ergangen, in der das Abwesenheitsverfahren bei Verbrechen schon dem Wortlaut nach nicht zulässig war: Altersvermerk, Aussage bleibt auf das Verbrechen beschränkt).
* § 427, OGH **RS0096531** (`ECLI:AT:OGH0002:1988:RS0096531`, 12Os18/88; 11Os133/06b; 13Os19/22a (13Os20/22y); 15Os70/24v (15Os71/24s); 12Os24/26k (12Os25/26g; 12Os26/26d; 12Os27/26a; 12Os28/26y); 2026-04-28): »Bei der Zustellung eines Abwesenheitsurteils gemäß § 427 Abs 1 StPO ist eine erschöpfende Rechtsmittelbelehrung zu erteilen. Eine unvollständige Rechtsmittelbelehrung, die keinen Hinweis auf die im § 427 Abs3 StPO vorgesehene Einspruchsmöglichkeit sowie auf die dreitägige Präklusivfrist des § 466 Abs 2 StPO enthält, ist daher gesetzwidrig. Der OGH hebt gemäß § 292 letzter Satz StPO alle dem ungesetzlichen Vorgang nachfolgenden Beschlüsse auf und trägt dem erkennenden Gericht die neuerliche Zustellung des Abwesenheitsurteils unter Anschluß einer vollständigen Rechtsmittelbelehrung auf.« Gerechnet in `belehrungGesetzwidrig` (Rechtssatz von 1988; die Rechtsmittelbelehrung nennt die dreitägige Präklusivfrist des § 466 Abs 2: der Rechtssatz knüpft an die Fassung seiner Zeit an, der Wortlaut ‚keinen Hinweis auf … sowie auf …‘ lässt offen, ob das Fehlen eines der beiden Hinweise genügt: Lesart, bei nur einem fehlenden Hinweis offen).
* § 427, OGH **RS0101596** (`ECLI:AT:OGH0002:1994:RS0101596`, 13Os170/94; 11Os19/05m; 13Os87/10h; 28Ds9/18i; 24Ds4/23g; 24Ds5/26h; 2026-10-05): »Das Vorliegen eines unabweisbaren Hindernisses muss vom Einspruchswerber nicht nur behauptet, sondern auch nachgewiesen werden.« Gerechnet in `erfolgDesEinspruchs` (der Nachweis ist notwendig: ohne Nachweis ausgeschlossen).
* § 427, OGH **RS0099973** (`ECLI:AT:OGH0002:1963:RS0099973`, 12Os136/63 (12Os137/63; 12Os138/63); 15Os129/22t; 14Os85/25v; 2025-10-07): »Die Bedeutung der Erklärung einer, wenn auch rechtsfreundlich vertretenen Prozeßpartei hängt grundsätzlich nicht von deren Bezeichnung, sondern von ihrem Inhalt ab. Dies gilt auch bei der Beurteilung, ob ein Einspruch gegen ein Abwesenheitsurteil erhoben wurde.« Gerechnet in `einspruchLiegtVor` (der Inhalt entscheidet, nicht die Bezeichnung; ‚grundsätzlich‘: Wertung des Inhalts als Eingabe).
* § 427, OGH **RS0121343** (`ECLI:AT:OGH0002:2006:RS0121343`, 14Os105/06g; 14Os138/08p; 13Os34/09p; 13Os80/10d (13Os81/10a; 13Os82/10y; 13Os83/10w; 13Os84/10t); 11Os153/10z; 11Os158/11m (11Os159/11h; 11Os160/11f; 11Os161/11b); 14Os110/12a; 13Os103/15v (13Os104/15s); 12Os124/16a; 15Os88/17f; 13Os149/17m (13Os150/17h); 12Os53/21t (12Os54/21i; 12Os55/21m; 12Os56/21h; 12Os57/21f); 15Os18/22v; 14Os121/21g (14Os25/22s; 14Os26/22p); 12Os108/22g (12Os109/22d; 12Os110/22a; 12Os111/22y); 11Os134/25b (11Os136/25x); 2025-12-16): »Nach Maßgabe der Geltung der §§ 32 Abs 1, 46a Abs 2 JGG darf das Urteil auch dann nicht in Abwesenheit des Angeklagten gefällt werden, wenn der Verteidiger und die anderen Verfahrensparteien der Durchführung des Abwesenheitsverfahrens (wie hier ersichtlich konkludent) zustimmen (WK-StPO § 478 Rz 1).« Gerechnet in `abwesenheitsverfahrenZulaessig` (Jugendstrafverfahren als Sperre; ‚nach Maßgabe der Geltung‘ der §§ 32 Abs 1, 46a Abs 2 JGG: Wertung als Eingabe; der Rechtssatz ist von 2006 und wird bis 2025 bestätigt).

Gelesen und nicht übernommen:
* **§ 412:** RS0072282, RS0054824, RS0072294 (Disziplinarverfahren der Rechtsanwälte; eine Analogie zu § 412 in der früheren Fassung, die Bestimmung ist aufgehoben), RS0097253, RS0074940, RS0053471 (Abbrechung nach § 412 in der früheren Fassung: aufgehoben mit BGBl. I Nr. 93/2007; die Abbrechung steht heute in § 197, siehe `AbbrechungErmittlungsverfahren`).
* **§ 427:** RS0072282 (auch unter § 427 geführt: Disziplinarverfahren der Rechtsanwälte, kein Bezug zu § 427), RS0101784 (gekürzte Urteilsausfertigung nach § 458 Abs 2 und 3 und Rechtskraft vor Kenntnisnahme des Anklägers: Bezug zu § 458, nicht zu § 427).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚nur dann … wenn‘ (Abs 1 Satz 1):** Die drei Voraussetzungen sind notwendige Bedingungen: Fehlt eine, ist das Abwesenheitsverfahren ausgeschlossen; sind alle erfüllt, folgt daraus allein noch keine Zulässigkeit (nicht geregelt), denn Abs 2 nennt weitere Gründe der Undurchführbarkeit.
* **‚der Vorsitzende die Anwesenheit … für erforderlich hält‘ (Abs 2 Satz 1):** Der Text knüpft an die Ansicht des Vorsitzenden an; das Modell führt sie als Eingabe (Wertung, Voreinstellung offen).
* **‚gegebenenfalls die Vorführung‘ (Abs 2 Satz 1):** Wann die Vorführung anzuordnen ist, sagt der Text nicht; das Modell rechnet nur die Vertagung.
* **Beginn der Einspruchsfrist (Abs 3 Satz 1):** Der Text sagt nur ‚innerhalb von vierzehn Tagen‘. Das Modell nimmt den Tag, von dem ab die Frist zu laufen hat, als Eingabe (Annahme: die Zustellung der schriftlichen Ausfertigung nach Abs 1 Satz 2).
* **Satz 6 und Satz 7 (Abs 3):** ‚ein Rechtsmittel nicht mehr offen‘ (Satz 6) und die Prüfung zugleich ergriffener Rechtsmittel nach Zurückweisung (Satz 7) stehen nebeneinander. Das Modell liest Satz 6 für weitere Rechtsmittel und rechnet die Prüfung der schon ergriffenen nach Satz 7 (`rechtsmittelpruefung`).
* **‚Anhörung der Oberstaatsanwaltschaft‘ (Satz 5) gegen ‚Anhörung der Staatsanwaltschaft‘ (Satz 7):** Der Wortlaut nennt zwei verschiedene Stellen; das Modell führt beide getrennt (`einspruchsentscheidung`).
* **‚belehrt‘ (RS0096531):** Siehe oben: Lesart bei nur einem fehlenden Hinweis.

## Befunde

* **Abwesenheitsverfahren (`abwesenheit_beispiele`):** Jede fehlende Voraussetzung des Abs 1 schließt es aus; ein ersichtliches Hindernis, die Ansicht des Vorsitzenden und das Jugendstrafverfahren sind weitere Sperren; eine offene Sperre macht das Ergebnis offen, sofern keine feststeht (`feststehende_sperre_schlaegt_offen`).
* **Nichtigkeit (`nichtigkeit_beispiele`):** Ohne die Voraussetzungen ist die Durchführung in Abwesenheit nichtig, außer bei persönlicher Zustimmung (`zustimmung_schliesst_nichtigkeit_aus`).
* **Undurchführbarkeit (`vorgehen_beispiele`, `abbrechung_wie_197`):** Vertagung, bei Flucht oder unbekanntem Aufenthalt Vorgehen nach § 197 Abs 1; die Brücke ruft `AbbrechungErmittlungsverfahren.abzubrechen` auf.
* **Einspruch (`einspruchsfrist_beispiele`):** Frist von 14 Tagen; Beispiele am Fristende auf dem Feiertag (Zustellung am 11. Dezember 2026: Ende am Montag, dem 28. Dezember 2026) und davor.
* **Anmeldung (`anmeldung_beispiele`, `anmeldung_nach_ablauf_nur_mit_einspruch`):** Nach Ablauf der Anmeldefrist nur zusammen mit dem Einspruch.
* **Entscheidung (`entscheidung_beispiele`, `rechtsmittelpruefung_nur_nach_zurueckweisung`):** Oberlandesgericht nach Anhörung der Oberstaatsanwaltschaft in nichtöffentlicher Sitzung; die Prüfung der Rechtsmittel nur nach Zurückweisung des Einspruchs (notwendige Bedingung).
* **§ 428 (`mitangeklagte_beispiele`):** Keine Verzögerung des Verfahrens gegen die Anwesenden; Beweisstücke und Beschreibung.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen). Tage sind Kalendertage; Fristen über `Fristberechnung84.fristende`.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 75 Mutanten, 69 gültig, 68 getötet, 1 überlebt, 6 ungültig. Der Überlebende vertauscht die Operanden von `Wertung.und` in `abwesenheitsverfahrenZulaessig` (gleichwertig, `und` ist kommutativ). Sätze ohne brechenden Mutanten des Werkzeugs: `nichtigkeit_nur_bei_fehlender_voraussetzung`, `einspruch_bezeichnung_unerheblich` (gewollt wirkungsloser Parameter, Satz dazu), `einspruch_beispiele`, `rechtsmittelpruefung_nur_nach_zurueckweisung`; für `einspruchLiegtVor` hat das Werkzeug keinen gültigen Mutanten, ein gezielter Mutant (Auslösend statt Hinreichend), für `rechtsmittelpruefung` (ausgeschlossen zu nicht geregelt) und `nichtigkeitWegenAbwesenheit` (nicht geregelt zu besteht) werden von den Beispielen getötet. Ein gezielter Mutant an `abbrechungImAbwesenheitsverfahren` (unbekannter Täter als Abbrechung) wird vom Allsatz `abbrechung_wie_197` getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

* @nicht-modelliert p412/t1: Aufhebungsvermerk (aufgehoben durch BGBl. I Nr. 93/2007) ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 412, 427, 428 StPO, § 197 StPO, OGH RS0128200, RS0143808, RS0101596, RS0099973 | `abwesenheit_beispiele`, `nichtigkeit_beispiele`, `vorgehen_beispiele`, `abbrechung_wie_197`, `einspruchsfrist_beispiele`, `anmeldung_nach_ablauf_nur_mit_einspruch`, `rechtsmittelpruefung_nur_nach_zurueckweisung`, `einspruch_beispiele`, `verzicht_und_nachteil_beispiele`, `zustellung_belehrung_beispiele`, `abbrechung_beispiele`, `erfolg_beispiele`

namespace AustrianLawLean.StPO.VerfahrenGegenAbwesende

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1 und 2: Voraussetzungen der Hauptverhandlung in Abwesenheit -/

/-- § 427 Abs 1 Satz 1: Die drei Voraussetzungen („nur dann … wenn“): es handelt sich um ein Vergehen, der Angeklagte wurde nach §§ 164 oder 165 zum Anklagevorwurf vernommen, und ihm wurde die Ladung zur Hauptverhandlung persönlich zugestellt. Notwendige Bedingungen: Fehlt eine, ist die Durchführung in Abwesenheit ausgeschlossen (`ausgeschlossen`); sind alle erfüllt, folgt daraus allein nichts (`nichtGeregelt`).
    * @key p427/abs1/satz1 -/
def abs1Voraussetzungen (vergehen angeklagterVernommen ladungPersoenlichZugestellt : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool (vergehen && angeklagterVernommen && ladungPersoenlichZugestellt))

/-- § 427 Abs 2 Satz 1 und RS0128200, RS0121343: Soweit die Hauptverhandlung in Abwesenheit nicht durchgeführt werden kann, sei es, weil die Voraussetzungen des Abs 1 nicht vorliegen oder der Vorsitzende die Anwesenheit des Angeklagten zur umfassenden Beurteilung des Anklagevorwurfs für erforderlich hält, ist sie zu vertagen. Weitere Sperren aus der Rechtsprechung: ein für das Gericht ersichtliches unabweisbares Hindernis (RS0128200: ein Verfahren in Abwesenheit kommt von vornherein nicht in Betracht) und das Jugendstrafverfahren (RS0121343, ‚nach Maßgabe der Geltung‘ des JGG: Wertung). Feststehende Sperren schlagen offene Merkmale; bleibt nur eine Sperre offen, ist das Ergebnis offen.
    * @key p427/abs2/satz1 -/
def abwesenheitsverfahrenZulaessig (abs1 : Ausgang) (unabweisbaresHindernisErsichtlich vorsitzenderHaeltAnwesenheitFuerErforderlich jugendstrafverfahren : Wertung) : Ausgang :=
  if abs1 = .ausgeschlossen then .ausgeschlossen
  else vonWertungNotwendig (Wertung.und (Wertung.nicht unabweisbaresHindernisErsichtlich)
    (Wertung.und (Wertung.nicht vorsitzenderHaeltAnwesenheitFuerErforderlich) (Wertung.nicht jugendstrafverfahren)))

/-- Beispiele (beidseitig): Vergehen mit Vernehmung und persönlicher Zustellung: nicht geregelt (keine Zulässigkeit allein aus den Voraussetzungen); fehlt eine, ausgeschlossen (je einzeln); jede Sperre ausgeschlossen; offene Sperre offen, feststehende Sperre schlägt offen. -/
theorem abwesenheit_beispiele :
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true true) .nein .nein .nein = .nichtGeregelt ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen false true true) .nein .nein .nein = .ausgeschlossen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true false true) .nein .nein .nein = .ausgeschlossen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true false) .nein .nein .nein = .ausgeschlossen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true true) .ja .nein .nein = .ausgeschlossen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true true) .nein .ja .nein = .ausgeschlossen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true true) .nein .nein .ja = .ausgeschlossen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true true) .nein .offen .nein = .offen ∧
    abwesenheitsverfahrenZulaessig (abs1Voraussetzungen true true true) .ja .offen .offen = .ausgeschlossen := by
  decide

/-- Eine feststehende Sperre schlägt jedes offene Merkmal (Allsatz über die drei Wertungen). -/
theorem feststehende_sperre_schlaegt_offen (a : Ausgang) (h v j : Wertung) (hh : h = .ja ∨ v = .ja ∨ j = .ja) :
    abwesenheitsverfahrenZulaessig a h v j = .ausgeschlossen := by
  unfold abwesenheitsverfahrenZulaessig
  split
  · rfl
  · cases h <;> cases v <;> cases j <;> simp_all [vonWertungNotwendig, Wertung.und, Wertung.nicht]

/-- § 427 Abs 1 Satz 1 („bei sonstiger Nichtigkeit“) und RS0143808: Wird die Hauptverhandlung in Abwesenheit durchgeführt, obwohl die Voraussetzungen des Abs 1 fehlen, tritt Nichtigkeit ein (`besteht`); sind sie erfüllt, folgt Nichtigkeit nicht (`nichtGeregelt`); offen bleibt offen. Erklärt der Angeklagte persönlich und unmissverständlich seine Zustimmung, liegt der Nichtigkeitsgrund wegen Verletzung des Abs 1 nicht vor (`ausgeschlossen`). Ohne Durchführung in Abwesenheit sagt der Text nichts.
    * Rechtsprechung zu § 427. -/
def nichtigkeitWegenAbwesenheit (abs1 : Ausgang) (inAbwesenheitDurchgefuehrt persoenlicheUnmissverstaendlicheZustimmung : Bool) : Ausgang :=
  if !inAbwesenheitDurchgefuehrt then .nichtGeregelt
  else if persoenlicheUnmissverstaendlicheZustimmung then .ausgeschlossen
  else
    match abs1 with
    | .ausgeschlossen => .besteht
    | .offen => .offen
    | .besteht | .nichtGeregelt => .nichtGeregelt

/-- Beispiele: Fehlende Voraussetzung und Durchführung: Nichtigkeit; mit persönlicher Zustimmung nicht; ohne Durchführung nichts; erfüllte Voraussetzungen: nicht geregelt. -/
theorem nichtigkeit_beispiele :
    nichtigkeitWegenAbwesenheit .ausgeschlossen true false = .besteht ∧ nichtigkeitWegenAbwesenheit .ausgeschlossen true true = .ausgeschlossen ∧
    nichtigkeitWegenAbwesenheit .ausgeschlossen false false = .nichtGeregelt ∧ nichtigkeitWegenAbwesenheit .nichtGeregelt true false = .nichtGeregelt ∧
    nichtigkeitWegenAbwesenheit .offen true false = .offen := by
  decide

/-- Die persönliche Zustimmung schließt die Nichtigkeit stets aus, wenn in Abwesenheit durchgeführt wurde (Allsatz über den Zustand der Voraussetzungen). -/
theorem zustimmung_schliesst_nichtigkeit_aus (a : Ausgang) :
    nichtigkeitWegenAbwesenheit a true true = .ausgeschlossen := by
  simp [nichtigkeitWegenAbwesenheit]

/-- Die Nichtigkeit kommt nur vor, wenn die Voraussetzungen des Abs 1 fehlen (notwendige Bedingung, Allsatz). -/
theorem nichtigkeit_nur_bei_fehlender_voraussetzung (a : Ausgang) (d z : Bool) (h : nichtigkeitWegenAbwesenheit a d z = .besteht) : a = .ausgeschlossen := by
  unfold nichtigkeitWegenAbwesenheit at h
  cases d <;> cases z <;> cases a <;> simp at h ⊢

/-- Rechtsprechung (RS0115797) zu § 427: Es ist grundsätzlich zulässig, dass der Angeklagte persönlich auf seine Anwesenheit bei Teilen der Hauptverhandlung selbst wegen eines Verbrechens verzichtet, in einem auf den Schutzzweck des § 427 abgestimmten Bereich (keine Anklageausdehnung): hinreichend (`besteht` bei persönlichem Verzicht und Wertung ja; sonst nicht geregelt; offen bleibt offen).
    * Rechtsprechung zu § 427. -/
def verzichtAufAnwesenheitBeiTeilen (persoenlicherVerzicht : Bool) (imBereichDesSchutzzwecks : Wertung) : Ausgang :=
  if persoenlicherVerzicht then vonWertungHinreichend imBereichDesSchutzzwecks else .nichtGeregelt

/-- Rechtsprechung (RS0110758, von 1998, Altersvermerk) zu § 427: Bei einem Verbrechen in Abwesenheit des geladenen und vernommenen Angeklagten erblickt der Gesetzgeber grundsätzlich einen wesentlichen Nachteil im Sinne des § 281 Abs 3; nur bei konkreten, besonderen Umständen könnte fallbezogen eine Benachteiligung verneint werden: ohne solche Umstände `besteht` der Nachteil (Regel), mit ihnen ist das Ergebnis offen (der Rechtssatz sagt ‚könnte‘), sonst nicht geregelt.
    * Rechtsprechung zu § 427. -/
def wesentlicherNachteil (verbrechen : Bool) (besondereUmstaende : Wertung) : Ausgang :=
  if verbrechen then
    (match besondereUmstaende with
      | .nein => .besteht
      | .ja | .offen => .offen)
  else .nichtGeregelt

/-- Beispiele zu den beiden Rechtssätzen. -/
theorem verzicht_und_nachteil_beispiele :
    verzichtAufAnwesenheitBeiTeilen true .ja = .besteht ∧ verzichtAufAnwesenheitBeiTeilen true .nein = .nichtGeregelt ∧
    verzichtAufAnwesenheitBeiTeilen true .offen = .offen ∧ verzichtAufAnwesenheitBeiTeilen false .ja = .nichtGeregelt ∧
    wesentlicherNachteil true .nein = .besteht ∧ wesentlicherNachteil true .ja = .offen ∧ wesentlicherNachteil true .offen = .offen ∧
    wesentlicherNachteil false .nein = .nichtGeregelt := by
  decide

/-! ## Abs 1 Satz 2: Zustellung und Rechtsmittelbelehrung -/

/-- § 427 Abs 1 Satz 2: Wurde das Urteil in Abwesenheit des Angeklagten gefällt, ist es ihm in seiner schriftlichen Ausfertigung zuzustellen (Pflicht, `besteht`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p427/abs1/satz2 -/
def zustellungDerAusfertigung (urteilInAbwesenheitGefaellt : Bool) : Ausgang :=
  if urteilInAbwesenheitGefaellt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0096531, von 1988, Altersvermerk) zu § 427: Bei der Zustellung eines Abwesenheitsurteils ist eine erschöpfende Rechtsmittelbelehrung zu erteilen; eine unvollständige, die keinen Hinweis auf die Einspruchsmöglichkeit sowie auf die dreitägige Präklusivfrist enthält, ist gesetzwidrig. Fehlen beide Hinweise: `besteht` (gesetzwidrig); fehlt nur einer, lässt der Wortlaut ‚keinen Hinweis auf … sowie auf …‘ offen, ob das genügt (`offen`); fehlt keiner: nicht geregelt.
    * Rechtsprechung zu § 427. -/
def belehrungGesetzwidrig (hinweisAufEinspruch hinweisAufPraeklusivfrist : Bool) : Ausgang :=
  if !hinweisAufEinspruch && !hinweisAufPraeklusivfrist then .besteht
  else if !hinweisAufEinspruch || !hinweisAufPraeklusivfrist then .offen
  else .nichtGeregelt

/-- Beispiele (beide Hinweise, nur einer, keiner). -/
theorem zustellung_belehrung_beispiele :
    zustellungDerAusfertigung true = .besteht ∧ zustellungDerAusfertigung false = .nichtGeregelt ∧
    belehrungGesetzwidrig false false = .besteht ∧ belehrungGesetzwidrig true false = .offen ∧ belehrungGesetzwidrig false true = .offen ∧
    belehrungGesetzwidrig true true = .nichtGeregelt := by
  decide

/-! ## Abs 2 Satz 1 bis 3: Vertagung und Vorgehen nach § 197 -/

/-- Wie es weitergeht, wenn die Hauptverhandlung in Abwesenheit nicht durchgeführt werden kann. -/
inductive Vorgehen where
  /-- Die Hauptverhandlung ist nach § 226 zu vertagen und gegebenenfalls die Vorführung anzuordnen (Satz 1). -/
  | vertagenUndGgfVorfuehren
  /-- Der Angeklagte ist flüchtig oder unbekannten Aufenthalts: gemäß § 197 Abs 1 vorzugehen (Satz 2). -/
  | nachParagraph197Abs1
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 427 Abs 2 Satz 1 und 2: Kann die Hauptverhandlung in Abwesenheit nicht durchgeführt werden, ist sie zu vertagen (und gegebenenfalls die Vorführung anzuordnen); ist der Angeklagte jedoch flüchtig oder unbekannten Aufenthalts, ist nach § 197 Abs 1 vorzugehen. Ist die Durchführung nicht ausgeschlossen, sagt der Absatz nichts; offen bleibt offen.
    * @key p427/abs2/satz1
    * @key p427/abs2/satz2 -/
def vorgehenBeiUndurchfuehrbarkeit (zulaessig : Ausgang) (fluechtigOderAufenthaltUnbekannt : Bool) : Vorgehen :=
  match zulaessig with
  | .ausgeschlossen => if fluechtigOderAufenthaltUnbekannt then .nachParagraph197Abs1 else .vertagenUndGgfVorfuehren
  | .offen => .offen
  | .besteht | .nichtGeregelt => .nichtGeregelt

/-- Beispiele: Undurchführbar: Vertagung, bei Flucht Vorgehen nach § 197; sonst nicht geregelt. -/
theorem vorgehen_beispiele :
    vorgehenBeiUndurchfuehrbarkeit .ausgeschlossen false = .vertagenUndGgfVorfuehren ∧ vorgehenBeiUndurchfuehrbarkeit .ausgeschlossen true = .nachParagraph197Abs1 ∧
    vorgehenBeiUndurchfuehrbarkeit .nichtGeregelt true = .nichtGeregelt ∧ vorgehenBeiUndurchfuehrbarkeit .offen true = .offen := by
  decide

/-- § 427 Abs 2 Satz 2 und 3: Gemäß § 197 Abs 1 ist vorzugehen (flüchtig oder unbekannten Aufenthalts), § 197 Abs 2b gilt sinngemäß (schwere Erkrankung): Beide rufen `AbbrechungErmittlungsverfahren.abzubrechen` auf; für den unbekannten Täter und ein Verfolgungshindernis verweist § 427 nicht (`nichtGeregelt`).
    * @key p427/abs2/satz2
    * @key p427/abs2/satz3 -/
def abbrechungImAbwesenheitsverfahren (g : AustrianLawLean.StPO.AbbrechungErmittlungsverfahren.Grund) (grundLiegtVor : Wertung) (sicherungUndAusschreibungErfolgt : Bool) : Ausgang :=
  match g with
  | .beschuldigterFluechtigOderAufenthaltUnbekannt | .schwereErkrankung =>
    AustrianLawLean.StPO.AbbrechungErmittlungsverfahren.abzubrechen g grundLiegtVor sicherungUndAusschreibungErfolgt
  | .taeterUnbekannt | .verfolgungshindernis => .nichtGeregelt

/-- Brücke zu `AbbrechungErmittlungsverfahren.abzubrechen` (Allsatz): Besteht die Abbrechung im Abwesenheitsverfahren, besteht sie auch nach § 197 und der Grund ist die Flucht oder unbekannter Aufenthalt oder die schwere Erkrankung; für den unbekannten Täter und das Verfolgungshindernis verweist § 427 nicht. -/
theorem abbrechung_wie_197 (g : AustrianLawLean.StPO.AbbrechungErmittlungsverfahren.Grund) (w : Wertung) (b : Bool)
    (h : abbrechungImAbwesenheitsverfahren g w b = .besteht) :
    AustrianLawLean.StPO.AbbrechungErmittlungsverfahren.abzubrechen g w b = .besteht ∧
      (g = .beschuldigterFluechtigOderAufenthaltUnbekannt ∨ g = .schwereErkrankung) := by
  cases g <;> simp_all [abbrechungImAbwesenheitsverfahren]

/-- Beispiele zur Brücke: Flucht mit Sicherung: Abbrechung; ohne Sicherung nicht; schwere Erkrankung sofort; unbekannter Täter nicht geregelt. -/
theorem abbrechung_beispiele :
    abbrechungImAbwesenheitsverfahren .beschuldigterFluechtigOderAufenthaltUnbekannt .ja true = .besteht ∧
    abbrechungImAbwesenheitsverfahren .beschuldigterFluechtigOderAufenthaltUnbekannt .ja false = .nichtGeregelt ∧
    abbrechungImAbwesenheitsverfahren .schwereErkrankung .ja false = .besteht ∧
    abbrechungImAbwesenheitsverfahren .taeterUnbekannt .ja true = .nichtGeregelt := by
  decide

/-! ## Abs 3: Einspruch -/

/-- § 427 Abs 3 Satz 1: Das Ende der Einspruchsfrist von vierzehn Tagen; sie beginnt mit dem Tag, den der Aufrufer als Beginn eingibt (Annahme: Zustellung der Ausfertigung), die Rechnung nach § 84 Abs 1 Z 3 und 5 über `Fristberechnung84.fristende`.
    * @key p427/abs3/satz1 -/
def einspruchsfristEnde (k : Fristkalender) (beginn : Tag) : Tag := fristende k beginn 14

/-- Ob der Einspruch am gegebenen Tag noch rechtzeitig eingebracht ist (der letzte Tag der Frist zählt mit).
    * @key p427/abs3/satz1 -/
def einspruchRechtzeitig (k : Fristkalender) (beginn eingang : Tag) : Bool := decide (eingang ≤ einspruchsfristEnde k beginn)

/-- Beispiele: Beginn am Donnerstag, dem 10. Dezember 2026: Ende am 24. Dezember 2026; Beginn am Freitag, dem 11. Dezember 2026: rechnerisches Ende am Feiertag, dem 25. Dezember (Freitag), dann Samstag, Sonntag: Ende am Montag, dem 28. Dezember 2026; Grenzfälle der Rechtzeitigkeit. -/
theorem einspruchsfrist_beispiele :
    einspruchsfristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    einspruchsfristEnde (argKalender .offen) (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    einspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = true ∧
    einspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 29) = false ∧
    einspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 24) = true ∧
    einspruchRechtzeitig (argKalender .offen) (tagNr 2026 12 10) (tagNr 2026 12 25) = false := by
  decide +kernel

/-- Brücke (Allsatz): Die Einspruchsfrist ist nie kürzer als vierzehn Tage (sie wird nur verschoben, nie verkürzt). -/
theorem einspruchsfrist_nie_kuerzer_als_vierzehn_tage (k : Fristkalender) (b : Tag) : b + 14 ≤ einspruchsfristEnde k b :=
  AustrianLawLean.StPO.Fristberechnung84.fristende_nie_frueher k b 14

/-- Rechtsprechung (RS0099973) zu § 427: Die Bedeutung der Erklärung einer Prozesspartei hängt grundsätzlich nicht von der Bezeichnung, sondern vom Inhalt ab, auch bei der Beurteilung, ob ein Einspruch gegen ein Abwesenheitsurteil erhoben wurde: Es zählt die Wertung des Inhalts; die Bezeichnung ändert daran nichts (Satz `einspruch_bezeichnung_unerheblich`).
    * Rechtsprechung zu § 427. -/
def einspruchLiegtVor (_bezeichnetAlsEinspruch : Bool) (inhaltIstEinspruch : Wertung) : Ausgang := vonWertungAusloesend inhaltIstEinspruch

/-- Die Bezeichnung ist unerheblich (gewollt wirkungsloser Parameter, ‚grundsätzlich nicht von der Bezeichnung‘): Der Ausgang ist bei jeder Bezeichnung derselbe. -/
theorem einspruch_bezeichnung_unerheblich (w : Wertung) : einspruchLiegtVor true w = einspruchLiegtVor false w := rfl

/-- Beispiele zum Einspruch nach Inhalt (beidseitig): ein Einspruch dem Inhalt nach `besteht`, sonst `ausgeschlossen`, offen bleibt offen, die Bezeichnung ändert nichts. -/
theorem einspruch_beispiele :
    einspruchLiegtVor true .ja = .besteht ∧ einspruchLiegtVor false .ja = .besteht ∧ einspruchLiegtVor true .nein = .ausgeschlossen ∧
    einspruchLiegtVor false .nein = .ausgeschlossen ∧ einspruchLiegtVor true .offen = .offen := by
  decide

/-- § 427 Abs 3 Satz 2: Die Nichtigkeitsbeschwerde und die Berufung gegen ein Abwesenheitsurteil können auch nach Ablauf der Anmeldungsfrist zusammen mit dem Einspruch angemeldet werden (`besteht`, wenn die Anmeldefrist nach `Beendigung.anmeldungRechtzeitig` abgelaufen ist und die Anmeldung zusammen mit dem Einspruch erfolgt); sonst sagt der Satz nichts (`nichtGeregelt`: Frist gewahrt oder Rechtsmittel gegen Urteile dieses Gerichts nicht zulässig).
    * @key p427/abs3/satz2 -/
def anmeldungNachAblauf (k : Fristkalender) (g : AustrianLawLean.StPO.Beendigung.Gericht) (r : AustrianLawLean.StPO.Beendigung.Rechtsmittel) (anwesend : Bool)
    (verkuendungTag verstaendigungTag anmeldungTag : Tag) (zusammenMitEinspruch : Bool) : Ausgang :=
  match AustrianLawLean.StPO.Beendigung.anmeldungRechtzeitig k g r anwesend verkuendungTag verstaendigungTag anmeldungTag with
  | some false => if zusammenMitEinspruch then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- Brücke (Allsatz): Die Ausnahme des Satzes 2 wirkt nur, wenn die Anmeldefrist abgelaufen ist und zusammen mit dem Einspruch angemeldet wird. -/
theorem anmeldung_nach_ablauf_nur_mit_einspruch (k : Fristkalender) (g : AustrianLawLean.StPO.Beendigung.Gericht) (r : AustrianLawLean.StPO.Beendigung.Rechtsmittel) (a : Bool) (v s t : Nat) (z : Bool)
    (h : anmeldungNachAblauf k g r a v s t z = .besteht) :
    AustrianLawLean.StPO.Beendigung.anmeldungRechtzeitig k g r a v s t = some false ∧ z = true := by
  unfold anmeldungNachAblauf at h
  cases h1 : AustrianLawLean.StPO.Beendigung.anmeldungRechtzeitig k g r a v s t with
  | none => simp [h1] at h
  | some b => cases b <;> cases z <;> simp [h1] at h ⊢

/-- Beispiele zur Anmeldung (Berufung gegen das Urteil des Landesgerichts als Kollegialgericht, Verständigung am Donnerstag, dem 10. Dezember 2026): Der dritte Tag ist ein Sonntag, am Montag, dem 14. Dezember, ist die Anmeldung noch rechtzeitig (§ 84 Abs 1 Z 5), am 15. verspätet; verspätet hilft nur die Anmeldung mit dem Einspruch. -/
theorem anmeldung_beispiele :
    anmeldungNachAblauf (argKalender .offen) .landesgerichtKollegial .berufung false (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 14) true = .nichtGeregelt ∧
    anmeldungNachAblauf (argKalender .offen) .landesgerichtKollegial .berufung false (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 15) true = .besteht ∧
    anmeldungNachAblauf (argKalender .offen) .landesgerichtKollegial .berufung false (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 15) false = .nichtGeregelt ∧
    anmeldungNachAblauf (argKalender .offen) .landesgerichtEinzelrichter .nichtigkeitsbeschwerde false (tagNr 2026 12 1) (tagNr 2026 12 10) (tagNr 2026 12 15) true = .nichtGeregelt := by
  decide +kernel

/-- § 427 Abs 3 Satz 3 und 4 und RS0101596: Dem Einspruch ist stattzugeben, wenn nachgewiesen wird, dass der Angeklagte durch ein unabweisbares Hindernis abgehalten wurde, in der Hauptverhandlung zu erscheinen; in diesem Fall ist eine neue Hauptverhandlung anzuordnen. Das Hindernis muss nicht nur behauptet, sondern nachgewiesen werden (RS0101596): ohne Nachweis ausgeschlossen; mit Nachweis hinreichend (`besteht` bei Wertung ja, sonst nicht geregelt, offen bleibt offen).
    * @key p427/abs3/satz3
    * @key p427/abs3/satz4 -/
def erfolgDesEinspruchs (nachgewiesen : Bool) (unabweisbaresHindernis : Wertung) : Ausgang :=
  if nachgewiesen then vonWertungHinreichend unabweisbaresHindernis else .ausgeschlossen

/-- Beispiele zum Erfolg: Nachweis und Hindernis; Nachweis ohne Hindernis; ohne Nachweis; offen. -/
theorem erfolg_beispiele :
    erfolgDesEinspruchs true .ja = .besteht ∧ erfolgDesEinspruchs true .nein = .nichtGeregelt ∧ erfolgDesEinspruchs true .offen = .offen ∧
    erfolgDesEinspruchs false .ja = .ausgeschlossen := by
  decide

/-! ## Abs 3 Satz 5 bis 7: Entscheidung über den Einspruch -/

/-- Das Ergebnis der Entscheidung über den Einspruch. -/
inductive EinspruchErgebnis where
  | stattgegeben
  | zurueckgewiesen
  | nochNichtEntschieden
  deriving DecidableEq, Repr

/-- § 427 Abs 3 Satz 5 und 7: Über den Einspruch entscheidet das Oberlandesgericht nach Anhörung der Oberstaatsanwaltschaft in nichtöffentlicher Sitzung; sind zugleich Nichtigkeitsbeschwerde oder Berufung ergriffen oder liegt ein Rechtsmittel von anderer Seite vor, entscheidet vorerst das Gericht, dem die Akten nach §§ 285 und 294 vorgelegt werden (Oberlandesgericht oder Oberster Gerichtshof), in nichtöffentlicher Sitzung nach Anhörung der Staatsanwaltschaft. Diese Form der Entscheidung `besteht`, wenn Gericht, Anhörung und Sitzungsart so zusammentreffen; sonst sagt der Text nichts (`nichtGeregelt`).
    * @key p427/abs3/satz5
    * @key p427/abs3/satz7 -/
def einspruchsentscheidung (rechtsmittelZugleichOderVonAnderer : Bool) (g : Gerichtsstufe) (angehoert : Stelle) (nichtOeffentlich : Bool) : Ausgang :=
  if !nichtOeffentlich then .nichtGeregelt
  else if rechtsmittelZugleichOderVonAnderer then
    (if (g = .oberlandesgericht || g = .obersterGerichtshof) && angehoert = .staatsanwaltschaft then .besteht else .nichtGeregelt)
  else
    (if g = .oberlandesgericht && angehoert = .oberstaatsanwaltschaft then .besteht else .nichtGeregelt)

/-- § 427 Abs 3 Satz 6: Weist das Gericht den Einspruch zurück, steht dem Angeklagten gegen das Urteil ein (weiteres) Rechtsmittel nicht mehr offen (`ausgeschlossen`); sonst sagt der Satz nichts (`nichtGeregelt`). Die schon zugleich ergriffenen Rechtsmittel prüft `rechtsmittelpruefung`.
    * @key p427/abs3/satz6 -/
def weiteresRechtsmittelOffen (e : EinspruchErgebnis) : Ausgang :=
  match e with
  | .zurueckgewiesen => .ausgeschlossen
  | .stattgegeben | .nochNichtEntschieden => .nichtGeregelt

/-- § 427 Abs 3 Satz 7: Nur wenn der Einspruch zurückgewiesen wird, ist in die Prüfung der Berufung oder Nichtigkeitsbeschwerde einzugehen (notwendige Bedingung: ‚nur wenn‘): bei Stattgabe oder vor der Entscheidung ausgeschlossen; nach Zurückweisung folgt daraus allein nichts (`nichtGeregelt`).
    * @key p427/abs3/satz7 -/
def rechtsmittelpruefung (e : EinspruchErgebnis) : Ausgang :=
  match e with
  | .zurueckgewiesen => .nichtGeregelt
  | .stattgegeben | .nochNichtEntschieden => .ausgeschlossen

/-- Die Prüfung der Rechtsmittel kommt nur nach Zurückweisung des Einspruchs in Betracht (Allsatz: jedes andere Ergebnis schließt sie aus). -/
theorem rechtsmittelpruefung_nur_nach_zurueckweisung (e : EinspruchErgebnis) (h : e ≠ .zurueckgewiesen) : rechtsmittelpruefung e = .ausgeschlossen := by
  cases e <;> simp_all [rechtsmittelpruefung]

/-- Beispiele zur Entscheidung und zur Reihenfolge. -/
theorem entscheidung_beispiele :
    einspruchsentscheidung false .oberlandesgericht .oberstaatsanwaltschaft true = .besteht ∧
    einspruchsentscheidung false .oberlandesgericht .oberstaatsanwaltschaft false = .nichtGeregelt ∧
    einspruchsentscheidung false .landesgericht .oberstaatsanwaltschaft true = .nichtGeregelt ∧
    einspruchsentscheidung false .oberlandesgericht .staatsanwaltschaft true = .nichtGeregelt ∧
    einspruchsentscheidung true .obersterGerichtshof .staatsanwaltschaft true = .besteht ∧
    einspruchsentscheidung true .oberlandesgericht .staatsanwaltschaft true = .besteht ∧
    einspruchsentscheidung true .oberlandesgericht .oberstaatsanwaltschaft true = .nichtGeregelt ∧
    weiteresRechtsmittelOffen .zurueckgewiesen = .ausgeschlossen ∧ weiteresRechtsmittelOffen .stattgegeben = .nichtGeregelt ∧
    rechtsmittelpruefung .zurueckgewiesen = .nichtGeregelt ∧ rechtsmittelpruefung .stattgegeben = .ausgeschlossen ∧
    rechtsmittelpruefung .nochNichtEntschieden = .ausgeschlossen := by
  decide

/-! ## § 428: Mitangeklagte -/

/-- § 428 Satz 1: Durch das Nichterscheinen eines Angeklagten und das dadurch veranlasste Ungehorsamverfahren darf das Verfahren gegen die anwesenden Mitangeklagten nicht verzögert werden (Verbot: `ausgeschlossen`, wenn die Verzögerung dadurch veranlasst ist; sonst sagt der Satz nichts).
    * @key p428/t1/satz1 -/
def verzoegerungGegenAnwesendeZulaessig (veranlasstDurchNichterscheinen : Bool) : Ausgang :=
  if veranlasstDurchNichterscheinen then .ausgeschlossen else .nichtGeregelt

/-- § 428 Satz 2: Werden in solchen Fällen Gegenstände, die zur Überweisung der Angeklagten dienen können, den Eigentümern zurückgestellt, kann diesen die Verpflichtung auferlegt werden, die Beweisstücke auf Begehren wieder beizubringen (Ermächtigung: `besteht`, wenn zurückgestellt wird und die Gegenstände zur Überweisung dienen können; ja = besteht, nein = nicht geregelt, offen = offen).
    * @key p428/t1/satz2 -/
def wiederbeibringungAuferlegbar (nichterscheinenEinesAngeklagten gegenstaendeZurueckgestellt : Bool) (koennenZurUeberweisungDienen : Wertung) : Ausgang :=
  if nichterscheinenEinesAngeklagten && gegenstaendeZurueckgestellt then vonWertungHinreichend koennenZurUeberweisungDienen else .nichtGeregelt

/-- § 428 Satz 3: Zugleich ist eine genaue Beschreibung der zurückgestellten Gegenstände zu den Akten zu bringen (Pflicht, `besteht`, wenn in solchen Fällen Gegenstände zurückgestellt werden; sonst nicht geregelt).
    * @key p428/t1/satz3 -/
def beschreibungZuDenAkten (nichterscheinenEinesAngeklagten gegenstaendeZurueckgestellt : Bool) : Ausgang :=
  if nichterscheinenEinesAngeklagten && gegenstaendeZurueckgestellt then .besteht else .nichtGeregelt

/-- Beispiele zu § 428 (beidseitig). -/
theorem mitangeklagte_beispiele :
    verzoegerungGegenAnwesendeZulaessig true = .ausgeschlossen ∧ verzoegerungGegenAnwesendeZulaessig false = .nichtGeregelt ∧
    wiederbeibringungAuferlegbar true true .ja = .besteht ∧ wiederbeibringungAuferlegbar true true .nein = .nichtGeregelt ∧
    wiederbeibringungAuferlegbar true true .offen = .offen ∧ wiederbeibringungAuferlegbar true false .ja = .nichtGeregelt ∧
    wiederbeibringungAuferlegbar false true .ja = .nichtGeregelt ∧
    beschreibungZuDenAkten true true = .besteht ∧ beschreibungZuDenAkten true false = .nichtGeregelt ∧ beschreibungZuDenAkten false true = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VerfahrenGegenAbwesende

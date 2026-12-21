import AustrianLawLean.StPO.VerfahrenVorLandesgericht
import AustrianLawLean.StPO.WiderrufBedingteNachsicht
import AustrianLawLean.StPO.AusschliessungBefangenheit
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StGB.BedingteNachsicht

/-!
# Mandatsverfahren (§§ 491, 491a, 491b StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 491 (`NOR40164043`), § 491a (`NOR12030825`), § 491b (`NOR12030826`).

Das Modul rechnet, **wann das Gericht eine Strafverfügung erlassen kann** (§ 491 Abs 1: Antrag der Staatsanwaltschaft, Vergehen, Vernehmung und ausdrücklicher Verzicht auf die Hauptverhandlung, kein Grund für ein anderes Vorgehen, ausreichende Ergebnisse und keine Beeinträchtigung des Opfers; nach einer durchgeführten Hauptverhandlung nicht mehr), **welche Strafe sie enthalten darf** (Abs 2: Geldstrafe oder bis zu einem Jahr bedingt nachgesehene Freiheitsstrafe bei Vertretung durch einen Verteidiger; Vorbehalt des Widerrufs), **was zur Klärung vernommen werden kann** (Abs 3), **was sie enthalten und wem sie zuzustellen ist** (Abs 4 und 5), **wer binnen vier Wochen Einspruch erheben kann und wann er zurückzuweisen ist** (Abs 6 und 7, mit der Beschwerde und ihrer aufschiebenden Wirkung), **was auf einen zulässigen Einspruch folgt** (Abs 8: Hauptverhandlung, Ausschluss des Richters der Strafverfügung, Sperrwirkung der Strafverfügung) und **wann sie einem rechtskräftigen Urteil gleichsteht** (Abs 9). § 491a und § 491b sind aufgehoben. Brücken: Die Gründe für ein anderes Vorgehen rechnen über `VerfahrenVorLandesgericht.erledigungNach485` (Z 2: Vorgehen nach § 450, Zurückweisung nach § 485 Abs 1 Z 2 oder 3); die bedingte Nachsicht der Freiheitsstrafe über `StGB.BedingteNachsicht.nachsicht43`; der Vorbehalt über `WiderrufBedingteNachsicht.anwendbareRegelung`; der Ausschluss des Richters über `AusschliessungBefangenheit.ausschlussAbs2`; die Einspruchsfrist über `Fristberechnung84.wochenfristEnde`. Nicht gerechnet: die Beilage des Strafantrags zur Zustellung (Abs 5), der Inhalt der Zustellung nach § 83 Abs 3, das Vorgehen nach § 69.

Zitate:
* **§ 491 StPO:**
  * § 491 Abs 1 Satz 1: „Im Verfahren vor dem Bezirksgericht und vor dem Landesgericht als Einzelrichter kann das Gericht auf Antrag der Staatsanwaltschaft die Strafe durch schriftliche Strafverfügung ohne vorausgehende Hauptverhandlung festsetzen, wenn“
  * § 491 Abs 1 Z 1: „es sich um ein Vergehen handelt und der Angeklagte gemäß §§ 164 oder 165 zum Anklagevorwurf vernommen wurde und nach Information über die Folgen ausdrücklich auf die Durchführung einer Hauptverhandlung verzichtet hat,“
  * § 491 Abs 1 Z 2: „kein Grund für ein Vorgehen nach §§ 191 Abs. 2, 199 oder anderen darauf verweisenden Vorschriften, §§ 450, 451 Abs. 2 oder 485 Abs. 1 Z 2 oder 3 sowie nach § 37 SMG vorliegt,“
  * § 491 Abs 1 Z 3: „die Ergebnisse des Ermittlungsverfahrens in Verbindung mit der Verantwortung des Angeklagten zur Beurteilung aller für die Schuld- und Straffrage entscheidenden Umstände ausreichen sowie die Rechte und gerechtfertigten Interessen des Opfers keine Beeinträchtigung erfahren.“
  * § 491 Abs 2 Satz 1: „Mit Strafverfügung darf nur eine Geldstrafe oder – soweit der Angeklagte durch einen Verteidiger vertreten ist – eine ein Jahr nicht übersteigende, gemäß § 43 Abs. 1 StGB bedingt nachzusehende Freiheitsstrafe verhängt werden.“
  * § 491 Abs 2 Satz 2: „Ein Ausspruch nach § 494a Abs. 1 Z 4 ist dem nach § 495 zuständigen Gericht vorzubehalten.“
  * § 491 Abs 3: „Soweit das Gericht dies zur Klärung der Voraussetzungen nach Abs. 1 für erforderlich erachtet, kann es den Angeklagten und das Opfer vernehmen und gegebenenfalls nach § 69 vorgehen.“
  * § 491 Abs 4 Satz 1: „Die Strafverfügung muss enthalten:“
  * § 491 Abs 4 Z 1: „die Bezeichnung des Gerichts und den Namen des Richters,“
  * § 491 Abs 4 Z 2: „den Vor- und den Familiennamen sowie alle früher geführten Namen, Tag und Ort der Geburt, die Staatsangehörigkeit und den Beruf des Angeklagten,“
  * § 491 Abs 4 Z 3: „den Ausspruch des Gerichts über die Schuld des Angeklagten mit allen in § 260 angeführten Punkten,“
  * § 491 Abs 4 Z 4: „die vom Gericht als erwiesen angenommenen Tatsachen in gedrängter Darstellung sowie die für die Strafbemessung und gegebenenfalls die für die Bemessung des Tagessatzes (§ 19 Abs. 2 StGB) maßgebenden Umstände in Schlagworten,“
  * § 491 Abs 4 Z 5: „eine Information über das Recht, einen Einspruch zu erheben mit dem deutlichen Hinweis, dass die Strafverfügung mit allen Wirkungen einer Verurteilung in Rechtskraft übergehen und vollstreckt werden würde, falls ein solcher nicht oder nicht rechtzeitig erhoben wird.“
  * § 491 Abs 5: „Die Strafverfügung ist dem Angeklagten und gegebenenfalls seinem Verteidiger sowie dem Opfer und gegebenenfalls seinem Vertreter samt dem Strafantrag auf die in § 83 Abs. 3 bezeichnete Weise zuzustellen.“
  * § 491 Abs 6: „Gegen die Strafverfügung können die Staatsanwaltschaft, der Angeklagte und das Opfer binnen vier Wochen ab Zustellung schriftlich Einspruch bei dem die Strafverfügung erlassenden Gericht erheben, wobei es genügt, dass aus dem Schriftstück die Absicht, Einspruch zu erheben, deutlich hervorgeht.“
  * § 491 Abs 7 Satz 1: „Das die Strafverfügung erlassende Gericht hat den Einspruch als unzulässig zurückzuweisen, wenn er verspätet ist oder wenn er von einer Person eingebracht wurde, der der Einspruch nicht zukommt oder die auf ihn verzichtet hat.“
  * § 491 Abs 7 Satz 2: „Gegen diesen Beschluss steht die Beschwerde (§ 87) an das Rechtsmittelgericht zu; ihr kommt aufschiebende Wirkung zu.“
  * § 491 Abs 8: „Im Falle eines zulässigen Einspruchs ist die Hauptverhandlung anzuordnen (§§ 455, 488); § 43 Abs. 2 gilt sinngemäß.“
  * § 491 Abs 9: „Wird ein Einspruch nicht erhoben oder ein solcher als unzulässig zurückgewiesen, so steht die Strafverfügung einem rechtskräftigen Urteil gleich und ist nach den Bestimmungen des 19. Hauptstückes zu vollstrecken.“
* **§ 491a StPO:**
  * § 491a: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 148)“
* **§ 491b StPO:**
  * § 491b: „(Aufgehoben; BGBl. Nr. 423/1974, Art. I Z. 148)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph, RIS-Pause 1 s). Treffer: § 491: 7 (gelesen: 7), § 491a: 0, § 491b: 0. Nicht abgefragt: VwGH und VfGH.
* § 491, OGH **RS0132897** (`ECLI:AT:OGH0002:2019:RS0132897`, 11Os116/19x; 2019-10-08): »Die Strafverfügung ist ohne vorausgehende Hauptverhandlung zu erlassen. Zulässig sind davor ausschließlich vorbereitende Tätigkeiten des Gerichts iSd § 491 Abs 3 StPO. Nach Durchführung einer ‑ wenn auch nicht abgeschlossenen – Hauptverhandlung ist die Erlassung einer Strafverfügung nicht mehr zulässig, sondern das Hauptverfahren nach den allgemein geltenden Vorschriften zu führen und mit Urteil (gegebenenfalls mit Beschluss [vgl § 191 Abs 2, § 199 StPO]) zu beenden.« Gerechnet in `strafverfuegungBefugnis` (nach Durchführung einer, auch nicht abgeschlossenen, Hauptverhandlung ist die Erlassung einer Strafverfügung nicht mehr zulässig).
* § 491, OGH **RS0133590** (`ECLI:AT:OGH0002:2021:RS0133590`, 11Os139/20f; 2021-03-09): »Gemäß § 491 Abs 8 StPO ist jener Richter, der die Strafverfügung erlassen hat, von der auf den Einspruch folgenden Hauptverhandlung ausgeschlossen, weil § 43 Abs 2 StPO sinngemäß gilt.« Gerechnet in `richterAusgeschlossen` (der Richter der Strafverfügung ist von der Hauptverhandlung nach dem Einspruch ausgeschlossen, § 43 Abs 2 sinngemäß).
* § 491, OGH **RS0132382** (`ECLI:AT:OGH0002:2018:RS0132382`, 13Os126/18f; 2018-12-19): »Aus § 491 Abs 8 StPO folgt, dass Strafverfügungen ab ihrer Erlassung, also schon vor Eintritt der formellen Rechtskraft, Sperrwirkung dahingehend entfalten, dass die neuerliche Verfolgung wegen der damit abgeurteilten Straftat (vorläufig) unzulässig ist.« Gerechnet in `neuerlicheVerfolgungUnzulaessig` (die Strafverfügung wirkt ab ihrer Erlassung als Sperre: die neuerliche Verfolgung wegen derselben Straftat ist vorläufig unzulässig).
* § 491, OGH **RS0101040** (`ECLI:AT:OGH0002:1980:RS0101040`, 12Os167/79; 13Os172/80; 10Os149/80; 9Os192/81; 10Os114/83; 10Os29/84 (10Os44/84); 10Os75/85; 13Os167/86; 14Os162/88 (14Os163/88); 14Os181/88 (14Os182/88); 15Os51/89 (15Os52/89); 12Os91/89 (12Os92/89); 11Os14/90; 15Os110/90; 13Os84/91; 15Os117/91; 13Os94/91; 11Os145/91; 14Os64/92; 13Os100/92; 12Os87/92; 14Os128/92; 15Os132/92 (15Os133/92; 15Os134/92; 15Os135/92; 15Os136/92; 15Os137/92; 15Os138/92; 15Os139/92; 15Os140/92; 15Os141/92; 15Os142/92; 15Os143/92; 15Os144/92; 15Os146/92); 13Os15/93; 15Os128/94 (15Os129/94; 15Os130/94); 13Os196/94; 11Os105/95; 11Os77/96; 11Os102/96; 15Os149/96; 14Os93/01 (14Os94/01); 12Os37/04; 11Os68/05t; 15Os176/11p (15Os67/12k); 13Os126/18f; 2018-12-19): »Einem Strafurteil kommt die sogenannte Sperrwirkung grundsätzlich zwar erst dann zu, wenn es materiell rechtskräftig geworden ist; dies schließt jedoch nicht aus, dass die neuerliche Verfolgung des Täters wegen derselben Straftat schon ab der Verkündung des Urteils in erster Instanz unzulässig ist. Bereits ab diesem Zeitpunkt besteht ein (vorerst temporäres) Verfolgungshindernis (Prozesshindernis) sui generis.« Gerechnet in `neuerlicheVerfolgungUnzulaessig` (Verfolgungshindernis sui generis schon ab der Verkündung des Urteils erster Instanz; Rechtssatz zu Urteilen, hier auf die Strafverfügung nach RS0132382 bezogen).

Gelesen und nicht übernommen:
* **§ 491:** RS0101563 (Abwesenheitsverfahren bei unterbliebener Zustellung der Vorladung: Rechtssatz zum Abwesenheitsverfahren in früherer Fassung, kein Bezug zum Wortlaut der Strafverfügung), RS0093949 (kein Abwesenheitsurteil im Verfahren vor dem Einzelrichter des Gerichtshofes beim Verbrechen des Diebstahls durch Einbruch: Rechtssatz von 1975 und 1981 zur früheren Gliederung der Gerichte), RS0101658 (Anmeldungsfrist und Ausführungsfrist für die Berufung: Rechtssatz von 1952 ohne Aussage zu § 491).
* **§§ 491a und 491b:** keine Treffer (aufgehoben).

## Spannungen

**Fristbeginn bei mehreren Berechtigten (§ 491 Abs 6 und 9):** Der Einspruch kann von der Staatsanwaltschaft, dem Angeklagten und dem Opfer „binnen vier Wochen ab Zustellung“ erhoben werden; ihnen wird die Strafverfügung jeweils gesondert zugestellt (Abs 5). Der Text sagt nicht, ob die Strafverfügung erst nach Ablauf der letzten dieser Fristen einem rechtskräftigen Urteil gleichsteht oder schon mit dem Ablauf einer ungenutzten Frist (Abs 9: „wird ein Einspruch nicht erhoben“). Das Modell führt es als Lesart (Eingabe, Voreinstellung offen, `strafverfuegungWieUrteil`): Es rechnet für jeden Berechtigten das Fristende und gibt, solange nur ein Teil der Fristen abgelaufen ist, das Ergebnis nach der Lesart (offen bei offener Lesart); sind alle abgelaufen, gleichstellend in beiden Lesarten.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚kein Grund für ein Vorgehen nach …‘ (§ 491 Abs 1 Z 2):** Die Gründe nach §§ 450, 485 Abs 1 Z 2 oder 3 rechnen über die Erledigung des Strafantrags; die übrigen (§§ 191 Abs 2, 199, § 451 Abs 2, § 37 SMG) sind eine Eingabe.
* **‚nur‘ (§ 491 Abs 2 Satz 1):** notwendige Bedingung: Fehlt eine der Voraussetzungen der Freiheitsstrafe, ist sie ausgeschlossen; die Geldstrafe schließt der Satz nicht aus, erlaubt sie aber auch nicht allein (nicht geregelt).
* **‚bedingt nachzusehende Freiheitsstrafe‘ (§ 491 Abs 2 Satz 1):** Der Text verlangt, dass die Freiheitsstrafe nach § 43 Abs 1 StGB bedingt nachzusehen ist; das Modell fragt, ob nach `StGB.BedingteNachsicht.nachsicht43` die Nachsicht in Betracht kommt (Eingaben der Voraussetzungen).
* **‚gegebenenfalls‘ (§ 491 Abs 3 und 5):** Die Vernehmung nach § 69 und die Zustellung an den Verteidiger oder Vertreter hängen davon ab, ob es einen gibt.
* **‚sinngemäß‘ (§ 491 Abs 8):** § 43 Abs 2 gilt sinngemäß: Die Erlassung der Strafverfügung gilt wie eine Vortätigkeit des § 43 Abs 2 (RS0133590); die anderen Vortätigkeiten bleiben.

## Befunde

* **Befugnis (`strafverfuegung_beispiele`, `keine_strafverfuegung_nach_hauptverhandlung`):** Die Strafverfügung ist möglich, wenn alle Voraussetzungen des Abs 1 vorliegen; fehlt eine feststehende, sagt der Absatz nichts; nach einer durchgeführten Hauptverhandlung ist sie ausgeschlossen.
* **Strafe (`strafe_beispiele`, `vorbehalt_nie_494a`):** Freiheitsstrafe nur mit Verteidiger, höchstens zwölf Monate und bedingt; der Widerruf ist dem Gericht nach § 495 vorzubehalten, nie dem Gericht nach § 494a.
* **Inhalt und Zustellung (`strafverfuegung_vollstaendig_gdw`, `inhalt_beispiele`):** Die Strafverfügung ist vollständig, wenn alle fünf Bestandteile enthalten sind; zuzustellen ist sie dem Angeklagten und dem Opfer, dem Verteidiger und dem Vertreter, wenn es sie gibt.
* **Einspruch (`einspruch_beispiele`):** Die Frist endet vier Wochen nach der Zustellung (am 28. Dezember 2026 bei Zustellung am 27. November 2026, weil der 25. Dezember ein Feiertag, der 26. ein Samstag und der 27. ein Sonntag ist); verspätet, nicht berechtigt oder verzichtet führt zur Zurückweisung, sonst folgt die Hauptverhandlung.
* **Folgen (`folgen_beispiele`):** Der Richter der Strafverfügung ist von der Hauptverhandlung ausgeschlossen; die Strafverfügung steht nach Ablauf der Fristen ohne Einspruch (bei mehreren Berechtigten nach der Lesart) oder nach wirksamer Zurückweisung einem rechtskräftigen Urteil gleich.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Tage sind Nat-Tage des Fristkalenders (`Fristende.Fristkalender`); die Frist beginnt mit dem Zustellungstag, den der Aufrufer je Berechtigtem eingibt (der Text sagt „ab Zustellung“).

## Mutationstest
Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, nach dem Fix der Review-Befunde): 71 Mutanten, 67 gültig, 63 getötet, 4 überlebt, 4 ungültig. Alle vier Überlebenden sind gleichwertig: dreimal die Operanden von `Wertung.und` oder `Wertung.oder` vertauscht (kommutativ) und in `strafeZulaessig` die Eingabe der Obergrenze nach § 41 Abs 3 StGB auf wahr statt falsch gesetzt (die Grenze von 24 oder 60 Monaten liegt über den zwölf Monaten des § 491 Abs 2 und ist ohne Wirkung). Satz ohne brechenden Mutanten im Lauf (1 von 8): `keine_strafverfuegung_nach_hauptverhandlung`. Der frühere Handmutant in `keinGrundFuerAnderesVorgehen` (`zurueckweisenUndEinstellen` gegen `zurueckweisen`) bricht jetzt ein Beispiel in `strafverfuegung_beispiele`. `beispielLage` ist ein Musterfall und nicht mutiert. Für `widerrufVorbehalten` hat das Werkzeug keinen gültigen Mutanten. Handmutanten des ersten Laufs sind nach dem Fix nicht wiederholt; das Werkzeug deckt die neu gerechneten Zweige ab. Nicht gezielt geprüft: die Beispielsätze selbst und gleichzeitig verdeckte Fehler.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`) oder unten genannt. Nicht gerechnet: der Inhalt der Strafverfügung im Einzelnen (Abs 4 Z 2 bis 4 als Bestandteile), das Vorgehen nach § 69, die Beilage des Strafantrags und die Zustellart (Abs 5).

* @nicht-modelliert p491a/t1: Aufgehobener Paragraph (BGBl. Nr. 423/1974, Art. I Z. 148); in `stand/` mit `notiz`.
* @nicht-modelliert p491b/t1: Aufgehobener Paragraph (BGBl. Nr. 423/1974, Art. I Z. 148); in `stand/` mit `notiz`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 491, 491a, 491b StPO, OGH RS0132897, RS0133590, RS0132382 | `strafverfuegung_beispiele`, `keine_strafverfuegung_nach_hauptverhandlung`, `strafe_beispiele`, `vorbehalt_nie_494a`, `strafverfuegung_vollstaendig_gdw`, `einspruch_beispiele`, `folgen_beispiele`

namespace AustrianLawLean.StPO.Mandatsverfahren

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StGB.BedingteNachsicht (nachsicht43)
open AustrianLawLean.StPO.AusschliessungBefangenheit (Vortaetigkeit ausschlussAbs2)
open AustrianLawLean.StPO.EinspruchAnklageschrift (Einspruchslage keinGrund)
open AustrianLawLean.StPO.Fristberechnung84 (wochenfristEnde)
open AustrianLawLean.StPO.WiderrufBedingteNachsicht (Widerrufsfall Regelung anwendbareRegelung)
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.VerfahrenVorLandesgericht (erledigungNach485)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 491 Abs 1 bis 3: Voraussetzungen und Strafe -/

/-- Ein Ergebnis des Strafantragsverfahrens als Grund für ein anderes Vorgehen: Besteht die Erledigung, ist der Grund vorhanden (ja), ist sie offen, ist es offen, sonst nicht. -/
def grundVorhanden (a : Ausgang) : Wertung :=
  match a with
  | .besteht => .ja
  | .offen => .offen
  | .ausgeschlossen | .nichtGeregelt => .nein

/-- Die Eingaben zu § 491 Abs 1. -/
structure Strafverfuegungslage where
  /-- Das Gericht, vor dem das Verfahren geführt wird. -/
  gericht : Hauptverfahrensgericht
  /-- Die Staatsanwaltschaft hat die Strafverfügung beantragt. -/
  antragDerStaatsanwaltschaft : Bool
  /-- Z 1: Es handelt sich um ein Vergehen. -/
  vergehen : Bool
  /-- Z 1: Der Angeklagte wurde nach §§ 164 oder 165 zum Anklagevorwurf vernommen. -/
  vernommenNach164Oder165 : Bool
  /-- Z 1: Der Angeklagte wurde über die Folgen informiert. -/
  informiertUeberFolgen : Bool
  /-- Z 1: Der Angeklagte hat ausdrücklich auf die Durchführung einer Hauptverhandlung verzichtet. -/
  ausdruecklicherVerzicht : Bool
  /-- RS0132897: Es wurde, wenn auch nicht abgeschlossen, eine Hauptverhandlung durchgeführt. -/
  hauptverhandlungDurchgefuehrt : Bool
  /-- Z 2: Die Lage des Strafantrags für die Gründe nach §§ 450 und 485 Abs 1 Z 2 und 3. -/
  einspruchslage : Einspruchslage
  /-- Z 2: Ein sonstiger Grund für ein Vorgehen nach §§ 191 Abs 2, 199, § 451 Abs 2 oder § 37 SMG liegt vor (Wertung). -/
  sonstigerGrund : Wertung
  /-- Z 3: Die Ergebnisse des Ermittlungsverfahrens in Verbindung mit der Verantwortung reichen für die Schuld- und Straffrage aus (Wertung). -/
  ergebnisseReichenAus : Wertung
  /-- Z 3: Die Rechte und gerechtfertigten Interessen des Opfers erfahren eine Beeinträchtigung (Wertung). -/
  opferBeeintraechtigt : Wertung

/-- § 491 Abs 1 Z 2: Es liegt kein Grund für ein Vorgehen nach den dort genannten Vorschriften vor: kein sonstiger Grund, und keine der Erledigungen nach § 450 (Z 1 des § 485 Abs 1) oder nach § 485 Abs 1 Z 2 oder 3 vor der Anordnung der Hauptverhandlung (Brücke `VerfahrenVorLandesgericht.erledigungNach485`).
    @key p491/abs1/z2 -/
def keinGrundFuerAnderesVorgehen (l : Strafverfuegungslage) : Wertung :=
  Wertung.nicht
    (Wertung.oder l.sonstigerGrund
      (Wertung.oder
        (grundVorhanden (erledigungNach485 .vorAnordnungDerHauptverhandlung l.einspruchslage .vorgehenNach450))
        (Wertung.oder
          (grundVorhanden (erledigungNach485 .vorAnordnungDerHauptverhandlung l.einspruchslage .zurueckweisen))
          (grundVorhanden (erledigungNach485 .vorAnordnungDerHauptverhandlung l.einspruchslage .zurueckweisenUndEinstellen)))))

/-- § 491 Abs 1 Satz 1 und Z 1 bis 3: Im Verfahren vor dem Bezirksgericht und vor dem Landesgericht als Einzelrichter kann das Gericht auf Antrag der Staatsanwaltschaft die Strafe durch schriftliche Strafverfügung ohne vorausgehende Hauptverhandlung festsetzen, wenn es sich um ein Vergehen handelt und der Angeklagte vernommen wurde und nach Information über die Folgen ausdrücklich auf die Hauptverhandlung verzichtet hat (Z 1), kein Grund für ein anderes Vorgehen vorliegt (Z 2) und die Ergebnisse ausreichen und die Rechte des Opfers keine Beeinträchtigung erfahren (Z 3): Hinreichend (besteht); fehlt eine feststehende Voraussetzung, sagt der Absatz nichts (nicht geregelt). Rechtsprechung (RS0132897): Nach der Durchführung einer, auch nicht abgeschlossenen, Hauptverhandlung ist die Strafverfügung ausgeschlossen.
    @key p491/abs1/satz1, p491/abs1/z1, p491/abs1/z3 -/
def strafverfuegungBefugnis (l : Strafverfuegungslage) : Ausgang :=
  if l.hauptverhandlungDurchgefuehrt then .ausgeschlossen
  else
    vonWertungHinreichend
      (Wertung.und
        (Wertung.ofBool
          ((l.gericht == .bezirksgericht || l.gericht == .landesgerichtEinzelrichter) && l.antragDerStaatsanwaltschaft &&
            l.vergehen && l.vernommenNach164Oder165 && l.informiertUeberFolgen && l.ausdruecklicherVerzicht))
        (Wertung.und (keinGrundFuerAnderesVorgehen l)
          (Wertung.und l.ergebnisseReichenAus (Wertung.nicht l.opferBeeintraechtigt))))

/-- Nach einer durchgeführten Hauptverhandlung ist die Strafverfügung ausgeschlossen, welche Wertungen auch vorliegen (RS0132897). -/
theorem keine_strafverfuegung_nach_hauptverhandlung (l : Strafverfuegungslage) (h : l.hauptverhandlungDurchgefuehrt = true) :
    strafverfuegungBefugnis l = .ausgeschlossen := by
  simp [strafverfuegungBefugnis, h]

/-- Die Strafe in der Strafverfügung: eine Geldstrafe oder eine Freiheitsstrafe von so vielen Monaten. -/
inductive Strafe where
  | geldstrafe
  | freiheitsstrafe (monate : Nat)
  deriving DecidableEq, Repr

/-- § 491 Abs 2 Satz 1: Mit Strafverfügung darf nur eine Geldstrafe oder, soweit der Angeklagte durch einen Verteidiger vertreten ist, eine ein Jahr nicht übersteigende, gemäß § 43 Abs 1 StGB bedingt nachzusehende Freiheitsstrafe verhängt werden („nur“: notwendige Bedingung): Eine Freiheitsstrafe ist ausgeschlossen, wenn der Angeklagte nicht durch einen Verteidiger vertreten ist, sie zwölf Monate übersteigt oder die Nachsicht nach § 43 Abs 1 StGB nicht in Betracht kommt (Brücke `StGB.BedingteNachsicht.nachsicht43`); sonst und bei der Geldstrafe sagt der Satz nichts (nicht geregelt). Die Obergrenze des § 43 Abs 3 StGB (24 oder 60 Monate) liegt über zwölf Monaten und bleibt hier ohne Wirkung; § 41 Abs 3 StGB ist deshalb keine Eingabe.
    @key p491/abs2/satz1 -/
def strafeZulaessig (s : Strafe) (vertretenDurchVerteidiger : Bool) (wegenParagraph201 : Bool) (spezial general : Wertung) : Ausgang :=
  match s with
  | .geldstrafe => .nichtGeregelt
  | .freiheitsstrafe monate =>
    vonWertungNotwendig
      (Wertung.und (Wertung.ofBool (vertretenDurchVerteidiger && decide (monate ≤ 12)))
        (nachsicht43 monate false wegenParagraph201 spezial general))

/-- Das Gericht, dem der Widerruf vorzubehalten ist: das nach § 495 zuständige (Abs 1 oder 2), nie das erkennende Gericht nach § 494a. -/
def vorbehaltenFuer (f : Widerrufsfall) : Regelung := anwendbareRegelung f false

/-- Der Vorbehalt in der Strafverfügung nennt nie das Gericht nach § 494a. -/
theorem vorbehalt_nie_494a (f : Widerrufsfall) : vorbehaltenFuer f ≠ .para494a := by
  cases f <;> simp [vorbehaltenFuer, anwendbareRegelung]

/-- § 491 Abs 2 Satz 2: Ein Ausspruch nach § 494a Abs 1 Z 4 (Widerruf) ist dem nach § 495 zuständigen Gericht vorzubehalten (besteht); für die anderen Aussprüche sagt der Satz nichts.
    @key p491/abs2/satz2 -/
def widerrufVorbehalten (a : WiderrufBedingteNachsicht.Ausspruch) : Ausgang :=
  match a with
  | .z4Widerruf => .besteht
  | .z1Unterbleiben | .z2Absehen | .z3Strafausspruch => .nichtGeregelt

/-- Was das Gericht zur Klärung tun kann (§ 491 Abs 3). -/
inductive Klaerungsschritt where
  | angeklagtenVernehmen
  | opferVernehmen
  | nachParagraph69Vorgehen
  deriving DecidableEq, Repr

/-- § 491 Abs 3: Soweit das Gericht dies zur Klärung der Voraussetzungen nach Abs 1 für erforderlich erachtet, kann es den Angeklagten und das Opfer vernehmen und gegebenenfalls nach § 69 vorgehen (hinreichend: besteht); das Vorgehen nach § 69 braucht zusätzlich dessen Voraussetzungen (Wertung).
    @key p491/abs3 -/
def klaerungMoeglich (s : Klaerungsschritt) (zurKlaerungErforderlich voraussetzungenParagraph69 : Wertung) : Ausgang :=
  match s with
  | .angeklagtenVernehmen | .opferVernehmen => vonWertungHinreichend zurKlaerungErforderlich
  | .nachParagraph69Vorgehen => vonWertungHinreichend (Wertung.und zurKlaerungErforderlich voraussetzungenParagraph69)

/-- Eine Lage für Beispiele: Bezirksgericht, alle Voraussetzungen erfüllt, kein Grund für ein anderes Vorgehen. -/
def beispielLage : Strafverfuegungslage :=
  ⟨.bezirksgericht, true, true, true, true, true, false, keinGrund, .nein, .ja, .nein⟩

/-- Beispiele zu § 491 Abs 1 bis 3: Die Befugnis mit allen Voraussetzungen, fehlender Verzicht, fehlender Antrag, offenes Ergebnis, Schöffengericht, durchgeführte Hauptverhandlung; Strafe nach Verteidiger, Dauer und Nachsicht; Vorbehalt; Klärung. -/
theorem strafverfuegung_beispiele :
    strafverfuegungBefugnis beispielLage = .besteht ∧
    strafverfuegungBefugnis { beispielLage with gericht := .landesgerichtEinzelrichter } = .besteht ∧
    strafverfuegungBefugnis { beispielLage with gericht := .schoeffengericht } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with ausdruecklicherVerzicht := false } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with antragDerStaatsanwaltschaft := false } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with vergehen := false } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with hauptverhandlungDurchgefuehrt := true } = .ausgeschlossen ∧
    strafverfuegungBefugnis { beispielLage with sonstigerGrund := .ja } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with ergebnisseReichenAus := .nein } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with opferBeeintraechtigt := .ja } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with opferBeeintraechtigt := .offen } = .offen ∧
    strafverfuegungBefugnis { beispielLage with einspruchslage := { keinGrund with sachlichUnzustaendig := .ja } } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with einspruchslage := { keinGrund with wesentlicherFormmangel := .ja } } = .nichtGeregelt ∧
    keinGrundFuerAnderesVorgehen { beispielLage with einspruchslage := { keinGrund with sachlichUnzustaendig := .offen } } = .offen ∧
    keinGrundFuerAnderesVorgehen beispielLage = .ja ∧
    keinGrundFuerAnderesVorgehen { beispielLage with einspruchslage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } } = .nein ∧
    keinGrundFuerAnderesVorgehen { beispielLage with einspruchslage := { keinGrund with erforderlicherAntragFehlt := .ja } } = .nein ∧
    keinGrundFuerAnderesVorgehen { beispielLage with einspruchslage := { keinGrund with wesentlicherFormmangel := .ja } } = .nein ∧
    keinGrundFuerAnderesVorgehen { beispielLage with einspruchslage := { keinGrund with sachlichUnzustaendig := .ja } } = .nein ∧
    strafverfuegungBefugnis { beispielLage with einspruchslage := { keinGrund with rechtlicherGrundGegenVerurteilung := .ja } } = .nichtGeregelt ∧
    strafverfuegungBefugnis { beispielLage with einspruchslage := { keinGrund with erforderlicherAntragFehlt := .ja } } = .nichtGeregelt ∧
    vorbehaltenFuer .neueTatInProbezeit = .para495Abs1 ∧ vorbehaltenFuer .nachtraeglicheVerurteilung55 = .para495Abs2 ∧
    widerrufVorbehalten .z4Widerruf = .besteht ∧ widerrufVorbehalten .z2Absehen = .nichtGeregelt ∧
    widerrufVorbehalten .z1Unterbleiben = .nichtGeregelt ∧ widerrufVorbehalten .z3Strafausspruch = .nichtGeregelt ∧
    klaerungMoeglich .angeklagtenVernehmen .ja .nein = .besteht ∧ klaerungMoeglich .opferVernehmen .nein .ja = .nichtGeregelt ∧
    klaerungMoeglich .nachParagraph69Vorgehen .ja .ja = .besteht ∧ klaerungMoeglich .nachParagraph69Vorgehen .ja .nein = .nichtGeregelt ∧
    klaerungMoeglich .nachParagraph69Vorgehen .offen .ja = .offen := by
  decide

/-- Beispiele zu § 491 Abs 2 Satz 1: Freiheitsstrafe nur mit Verteidiger, höchstens zwölf Monate und bei möglicher Nachsicht; Geldstrafe nie ausgeschlossen. -/
theorem strafe_beispiele :
    strafeZulaessig .geldstrafe false false .nein .nein = .nichtGeregelt ∧
    strafeZulaessig (.freiheitsstrafe 12) true false .ja .ja = .nichtGeregelt ∧
    strafeZulaessig (.freiheitsstrafe 13) true false .ja .ja = .ausgeschlossen ∧
    strafeZulaessig (.freiheitsstrafe 12) false false .ja .ja = .ausgeschlossen ∧
    strafeZulaessig (.freiheitsstrafe 6) true false .nein .ja = .ausgeschlossen ∧
    strafeZulaessig (.freiheitsstrafe 6) true true .ja .ja = .ausgeschlossen ∧
    strafeZulaessig (.freiheitsstrafe 6) true false .offen .ja = .offen := by
  decide

/-! ## § 491 Abs 4 und 5: Inhalt und Zustellung -/

/-- Die Bestandteile der Strafverfügung nach § 491 Abs 4 Z 1 bis 5. -/
inductive Bestandteil where
  /-- Z 1: Bezeichnung des Gerichts und Name des Richters. -/
  | gerichtUndRichter
  /-- Z 2: Namen, Geburtstag und Geburtsort, Staatsangehörigkeit und Beruf des Angeklagten. -/
  | personalien
  /-- Z 3: Ausspruch über die Schuld mit allen in § 260 angeführten Punkten. -/
  | schuldausspruch
  /-- Z 4: Die erwiesenen Tatsachen und die für die Strafbemessung maßgebenden Umstände. -/
  | tatsachenUndStrafbemessung
  /-- Z 5: Information über das Recht, Einspruch zu erheben, mit deutlichem Hinweis auf die Rechtskraft. -/
  | einspruchsinformation
  deriving DecidableEq, Repr

/-- Alle Bestandteile des Abs 4. -/
def alleBestandteile : List Bestandteil :=
  [.gerichtUndRichter, .personalien, .schuldausspruch, .tatsachenUndStrafbemessung, .einspruchsinformation]

/-- § 491 Abs 4 Satz 1 und Z 1 bis 5: Die Strafverfügung muss die fünf Bestandteile enthalten; die Liste der fehlenden Bestandteile bei einer Strafverfügung, die die Bestandteile in enthaelt hat.
    @key p491/abs4/satz1, p491/abs4/z1, p491/abs4/z2, p491/abs4/z3, p491/abs4/z4, p491/abs4/z5 -/
def fehlendeBestandteile (enthaelt : Bestandteil → Bool) : List Bestandteil :=
  alleBestandteile.filter (fun b => !enthaelt b)

/-- Die Strafverfügung enthält alle Bestandteile genau dann, wenn keiner fehlt. -/
theorem strafverfuegung_vollstaendig_gdw (enthaelt : Bestandteil → Bool) :
    fehlendeBestandteile enthaelt = [] ↔ ∀ b, enthaelt b = true := by
  unfold fehlendeBestandteile
  rw [List.filter_eq_nil_iff]
  constructor
  · intro h b
    have := h b (by cases b <;> simp [alleBestandteile])
    simpa using this
  · intro h b _
    simp [h b]

/-- Wem die Strafverfügung zuzustellen ist (§ 491 Abs 5). -/
inductive Empfaenger where
  | angeklagter
  | verteidiger
  | opfer
  | vertreterDesOpfers
  deriving DecidableEq, Repr

/-- § 491 Abs 5: Die Strafverfügung ist dem Angeklagten und gegebenenfalls seinem Verteidiger sowie dem Opfer und gegebenenfalls seinem Vertreter zuzustellen (besteht; Verteidiger und Vertreter nur, wenn es sie gibt).
    @key p491/abs5 -/
def zuzustellenAn (e : Empfaenger) (verteidigerVorhanden vertreterVorhanden : Bool) : Ausgang :=
  match e with
  | .angeklagter | .opfer => .besteht
  | .verteidiger => if verteidigerVorhanden then .besteht else .nichtGeregelt
  | .vertreterDesOpfers => if vertreterVorhanden then .besteht else .nichtGeregelt

/-- Beispiele zu § 491 Abs 4 und 5: vollständig und unvollständig, Zustellung mit und ohne Verteidiger und Vertreter. -/
theorem inhalt_beispiele :
    fehlendeBestandteile (fun _ => true) = [] ∧
    fehlendeBestandteile (fun b => b != .einspruchsinformation) = [.einspruchsinformation] ∧
    fehlendeBestandteile (fun b => b == .gerichtUndRichter) = [.personalien, .schuldausspruch, .tatsachenUndStrafbemessung, .einspruchsinformation] ∧
    zuzustellenAn .angeklagter false false = .besteht ∧ zuzustellenAn .opfer false false = .besteht ∧
    zuzustellenAn .verteidiger true false = .besteht ∧ zuzustellenAn .verteidiger false true = .nichtGeregelt ∧
    zuzustellenAn .vertreterDesOpfers false true = .besteht ∧ zuzustellenAn .vertreterDesOpfers true false = .nichtGeregelt := by
  decide

/-! ## § 491 Abs 6 bis 9: Einspruch und Rechtskraft -/

/-- Wer gegen die Strafverfügung Einspruch erheben kann (§ 491 Abs 6) oder nicht. -/
inductive Einspruchswerber where
  | staatsanwaltschaft
  | angeklagter
  | opfer
  /-- Eine andere Person (der Einspruch kommt ihr nicht zu, Abs 7 Satz 1). -/
  | andere
  deriving DecidableEq, Repr

/-- Ob der Einspruch dem Werber zukommt (Abs 6: Staatsanwaltschaft, Angeklagter, Opfer). -/
def einspruchKommtZu (w : Einspruchswerber) : Bool :=
  match w with
  | .staatsanwaltschaft | .angeklagter | .opfer => true
  | .andere => false

/-- § 491 Abs 6: Das Ende der Frist von vier Wochen ab Zustellung (`Fristberechnung84.wochenfristEnde`, verschoben nach § 84 Abs 1 Z 5).
    @key p491/abs6 -/
def einspruchsfristEnde (k : Fristkalender) (zustellung : Tag) : Tag := wochenfristEnde k zustellung 4

/-- § 491 Abs 6: Gegen die Strafverfügung können die Staatsanwaltschaft, der Angeklagte und das Opfer binnen vier Wochen ab Zustellung schriftlich Einspruch erheben, wobei es genügt, dass aus dem Schriftstück die Absicht, Einspruch zu erheben, deutlich hervorgeht: Ein Einspruch ist erhoben (besteht), wenn dem Werber der Einspruch zukommt und die Absicht deutlich hervorgeht (Wertung); sonst sagt der Absatz nichts.
    @key p491/abs6 -/
def einspruchErhoben (w : Einspruchswerber) (absichtDeutlich : Wertung) : Ausgang :=
  if einspruchKommtZu w then vonWertungHinreichend absichtDeutlich else .nichtGeregelt

/-- § 491 Abs 7 Satz 1: Das Gericht hat den Einspruch als unzulässig zurückzuweisen, wenn er verspätet ist oder von einer Person eingebracht wurde, der der Einspruch nicht zukommt oder die auf ihn verzichtet hat (besteht, wenn einer der drei Gründe vorliegt; sonst sagt der Satz nichts).
    @key p491/abs7/satz1 -/
def zurueckweisung (k : Fristkalender) (w : Einspruchswerber) (zustellung eingang : Tag) (verzichtet : Bool) : Ausgang :=
  if decide (einspruchsfristEnde k zustellung < eingang) || !einspruchKommtZu w || verzichtet then .besteht else .nichtGeregelt

/-- Die Beschwerde gegen den Beschluss nach Abs 7 Satz 1 und ihre Wirkung. -/
structure Beschwerdewirkung where
  /-- Die Beschwerde (§ 87) an das Rechtsmittelgericht steht zu. -/
  beschwerde : Ausgang
  /-- Der Beschwerde kommt aufschiebende Wirkung zu. -/
  aufschiebendeWirkung : Ausgang
  deriving DecidableEq, Repr

/-- § 491 Abs 7 Satz 2: Gegen den Zurückweisungsbeschluss steht die Beschwerde zu, ihr kommt aufschiebende Wirkung zu; für andere Beschlüsse sagt der Satz nichts.
    @key p491/abs7/satz2 -/
def beschwerdeGegen (zurueckweisungsbeschluss : Bool) : Beschwerdewirkung :=
  if zurueckweisungsbeschluss then ⟨.besteht, .besteht⟩ else ⟨.nichtGeregelt, .nichtGeregelt⟩

/-- § 491 Abs 8 Satz 1: Im Falle eines zulässigen Einspruchs ist die Hauptverhandlung anzuordnen (§§ 455, 488): besteht, wenn der Einspruch erhoben und keiner der Gründe für die Zurückweisung gegeben ist; ausgeschlossen, wenn er zurückzuweisen ist; sonst nicht geregelt (kein Einspruch) oder offen.
    @key p491/abs8/satz1 -/
def hauptverhandlungAnzuordnen (k : Fristkalender) (w : Einspruchswerber) (zustellung eingang : Tag) (verzichtet : Bool) (absichtDeutlich : Wertung) : Ausgang :=
  match zurueckweisung k w zustellung eingang verzichtet with
  | .besteht => .ausgeschlossen
  | _ => einspruchErhoben w absichtDeutlich

/-- § 491 Abs 8 Satz 2: § 43 Abs 2 gilt sinngemäß: Der Richter ist von der Hauptverhandlung ausgeschlossen, wenn er die Strafverfügung erlassen hat (RS0133590) oder eine der Vortätigkeiten des § 43 Abs 2 vorliegt (Brücke `AusschliessungBefangenheit.ausschlussAbs2`).
    @key p491/abs8/satz2 -/
def richterAusgeschlossen (hatStrafverfuegungErlassen : Bool) (andereVortaetigkeiten : List Vortaetigkeit) : Wertung :=
  Wertung.oder (Wertung.ofBool hatStrafverfuegungErlassen) (ausschlussAbs2 andereVortaetigkeiten)

/-- Rechtsprechung (RS0132382, RS0101040) zu § 491 Abs 8: Die Strafverfügung wirkt ab ihrer Erlassung, vor der formellen Rechtskraft, als Sperre: Die neuerliche Verfolgung wegen derselben Straftat ist (vorläufig) unzulässig (ausgeschlossen).
    * Rechtsprechung zu § 491. -/
def neuerlicheVerfolgungUnzulaessig (strafverfuegungErlassen wegenDerselbenStraftat : Bool) : Ausgang :=
  if strafverfuegungErlassen && wegenDerselbenStraftat then .ausgeschlossen else .nichtGeregelt

/-- § 491 Abs 9: Wird ein Einspruch nicht erhoben oder als unzulässig zurückgewiesen, so steht die Strafverfügung einem rechtskräftigen Urteil gleich und ist nach den Bestimmungen des 19. Hauptstückes zu vollstrecken (besteht): bei wirksamer Zurückweisung (nach der Beschwerde, Abs 7 Satz 2) oder wenn kein Einspruch erhoben wurde und die Einspruchsfristen aller Berechtigten abgelaufen sind (die Zustellungstage sind Eingaben, je Berechtigtem der Tag der Zustellung nach Abs 5; keine Zustellung: nicht geregelt); sonst nicht geregelt. Ist nur ein Teil der Fristen abgelaufen, sagt der Text nicht, ob die Gleichstellung schon eintritt: Lesart (Eingabe: ja heißt erst nach der letzten Frist, dann nicht geregelt; nein heißt schon mit der abgelaufenen, ungenutzten Frist, dann besteht; offen heißt offen).
    @key p491/abs9 -/
def strafverfuegungWieUrteil (k : Fristkalender) (zustellungen : List Tag) (heute : Tag) (einspruchWurdeErhoben zurueckweisungWirksam : Bool)
    (erstNachDerLetztenFrist : Wertung) : Ausgang :=
  let abgelaufen := fun z => decide (einspruchsfristEnde k z < heute)
  if zurueckweisungWirksam then .besteht
  else if einspruchWurdeErhoben || zustellungen.isEmpty then .nichtGeregelt
  else if zustellungen.all abgelaufen then .besteht
  else if zustellungen.any abgelaufen then
    (match erstNachDerLetztenFrist with
      | .ja => .nichtGeregelt
      | .nein => .besteht
      | .offen => .offen)
  else .nichtGeregelt

/-- Beispiele zu § 491 Abs 6 bis 9: Frist vier Wochen mit Verschiebung (Zustellung am Freitag, 27. November 2026: Ende am Montag, 28. Dezember 2026; Zustellung am Donnerstag, 26. November 2026: Ende am 24. Dezember 2026), Zurückweisung nach Grund, Beschwerde, Hauptverhandlung, Rechtskraft. -/
theorem einspruch_beispiele :
    einspruchsfristEnde (argKalender .offen) (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    einspruchsfristEnde (argKalender .offen) (tagNr 2026 11 26) = tagNr 2026 12 24 ∧
    einspruchErhoben .angeklagter .ja = .besteht ∧ einspruchErhoben .opfer .nein = .nichtGeregelt ∧
    einspruchErhoben .staatsanwaltschaft .offen = .offen ∧ einspruchErhoben .andere .ja = .nichtGeregelt ∧
    zurueckweisung (argKalender .offen) .angeklagter (tagNr 2026 11 27) (tagNr 2026 12 28) false = .nichtGeregelt ∧
    zurueckweisung (argKalender .offen) .angeklagter (tagNr 2026 11 27) (tagNr 2026 12 29) false = .besteht ∧
    zurueckweisung (argKalender .offen) .andere (tagNr 2026 11 27) (tagNr 2026 12 1) false = .besteht ∧
    zurueckweisung (argKalender .offen) .opfer (tagNr 2026 11 27) (tagNr 2026 12 1) true = .besteht ∧
    beschwerdeGegen true = ⟨.besteht, .besteht⟩ ∧ beschwerdeGegen false = ⟨.nichtGeregelt, .nichtGeregelt⟩ ∧
    hauptverhandlungAnzuordnen (argKalender .offen) .angeklagter (tagNr 2026 11 27) (tagNr 2026 12 1) false .ja = .besteht ∧
    hauptverhandlungAnzuordnen (argKalender .offen) .angeklagter (tagNr 2026 11 27) (tagNr 2026 12 29) false .ja = .ausgeschlossen ∧
    hauptverhandlungAnzuordnen (argKalender .offen) .angeklagter (tagNr 2026 11 27) (tagNr 2026 12 1) false .nein = .nichtGeregelt ∧
    hauptverhandlungAnzuordnen (argKalender .offen) .angeklagter (tagNr 2026 11 27) (tagNr 2026 12 1) false .offen = .offen := by
  decide +kernel

/-- Beispiele zu § 491 Abs 8 und 9: Der Richter der Strafverfügung ist ausgeschlossen, andere Richter nur bei Vortätigkeit; Sperre; die Strafverfügung steht nach Ablauf der Fristen ohne Einspruch dem Urteil gleich, vorher und bei Einspruch nicht; bei mehreren Berechtigten (Zustellung am 27. November und am 1. Dezember 2026, Fristenden am 28. und 29. Dezember) entscheidet am 29. Dezember die Lesart. -/
theorem folgen_beispiele :
    richterAusgeschlossen true [] = .ja ∧ richterAusgeschlossen false [] = .nein ∧
    richterAusgeschlossen false [.beweisaufnahme] = .ja ∧ richterAusgeschlossen false [.urteilMitgewirkt false] = .nein ∧
    neuerlicheVerfolgungUnzulaessig true true = .ausgeschlossen ∧ neuerlicheVerfolgungUnzulaessig true false = .nichtGeregelt ∧
    neuerlicheVerfolgungUnzulaessig false true = .nichtGeregelt ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27] (tagNr 2026 12 29) false false .nein = .besteht ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27] (tagNr 2026 12 28) false false .nein = .nichtGeregelt ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27] (tagNr 2026 12 29) true false .nein = .nichtGeregelt ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27] (tagNr 2026 12 1) true true .nein = .besteht ∧
    strafverfuegungWieUrteil (argKalender .offen) [] (tagNr 2026 12 29) false false .nein = .nichtGeregelt ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 30) false false .ja = .besteht ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 30) false false .nein = .besteht ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 29) false false .ja = .nichtGeregelt ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 29) false false .nein = .besteht ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 29) false false .offen = .offen ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 28) false false .nein = .nichtGeregelt ∧
    strafverfuegungWieUrteil (argKalender .offen) [tagNr 2026 11 27, tagNr 2026 12 1] (tagNr 2026 12 29) true false .nein = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.StPO.Mandatsverfahren

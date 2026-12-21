import AustrianLawLean.StPO.VerfahrenGegenAbwesende
import AustrianLawLean.StPO.HauptverfahrenBezirksgericht

/-!
# Einspruch gegen das Abwesenheitsurteil des Bezirksgerichts, Rechtsmittel und Wiederaufnahme (§§ 478 bis 480 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 478 (`NOR40093580`), § 479 (`NOR40093581`), § 480 (`NOR40138172`).

Das Modul rechnet, **wer gegen ein in Abwesenheit verkündetes Urteil des Bezirksgerichts binnen welcher Frist Einspruch erheben kann** (§ 478 Abs 1: Frist von 14 Tagen, nicht gehörig zugestellte Vorladung oder unabwendbares Hindernis), **wie darüber entschieden wird** (Abs 2: nach vorläufiger Vernehmung des Anklägers; Beschwerde an das Landesgericht binnen 14 Tagen, verbunden mit der Berufung), **was nach dem begründeten Einspruch folgt** (Abs 3: neue Verhandlung wie nach § 457), **dass gegen die Berufungsurteile der Landesgerichte kein weiteres Rechtsmittel zulässig ist** (§ 479) und **welche Vorschriften für Wiederaufnahme, Erneuerung und Wiedereinsetzung gelten** (§ 480). Brücken: Die Frist rechnet wie § 427 Abs 3 über `VerfahrenGegenAbwesende.einspruchRechtzeitig` und `Fristberechnung84.fristende` (`fristen_478_beispiele`, `beschwerdefrist_nie_kuerzer_als_vierzehn_tage`); die neue Verhandlung rechnet über `HauptverfahrenBezirksgericht.rechteDesVerteidigersSelbstWahrnehmen` (§ 457); die Fristen der Berufungsfunktionen (`berufungsfristEnde`, `berufungsanmeldungRechtzeitig`) rechnen über dieselben Bausteine und haben Beispiele mit Verschiebung. Das Verfahren über die verbundene Berufung nach §§ 469 bis 474 ist hier nicht gerechnet (Modul zum Berufungsverfahren vor dem Landesgericht).

Zitate:
* **§ 478 StPO:**
  * § 478 Abs 1: „Gegen ein Urteil des Bezirksgerichtes, das gemäß § 427 in Abwesenheit des Angeklagten verkündet wurde, kann dieser binnen vierzehn Tagen von der Zustellung des Urteiles beim erkennenden Bezirksgericht Einspruch erheben, wenn ihm die Vorladung nicht gehörig zugestellt worden ist oder er nachweisen kann, daß er durch ein unabwendbares Hindernis abgehalten worden sei.“
  * § 478 Abs 2 Satz 1: „Über diesen Einspruch hat das Bezirksgericht nach vorläufiger Vernehmung des Anklägers zu erkennen.“
  * § 478 Abs 2 Satz 2: „Verwirft es den Einspruch, so steht dem Angeklagten das Rechtsmittel der Beschwerde an das Landesgericht (§ 31 Abs. 5 Z 1) binnen vierzehn Tagen zu.“
  * § 478 Abs 2 Satz 3: „Der Angeklagte ist in diesem Falle berechtigt, mit diesem Rechtsmittel für den Fall der Verwerfung die Berufung zu verbinden, mit der nach den Bestimmungen der §§ 469 bis 474 zu verfahren ist.“
  * § 478 Abs 3: „Findet das Bezirksgericht oder infolge der Beschwerde das Landesgericht den Einspruch begründet, so ist eine neue Verhandlung vor dem Bezirksgericht anzuordnen, bei der, wenn der Angeklagte erscheint, die Sache so verhandelt wird, wie im § 457 vorgeschrieben ist.“
* **§ 479 StPO:**
  * § 479: „Gegen die Urteile der Landesgerichte über eine gemäß den §§ 463, 464 und 478 an sie gelangte Berufung ist ein weiteres Rechtsmittel nicht zulässig.“
* **§ 480 StPO:**
  * § 480 Satz 1: „Für die Wiederaufnahme und die Erneuerung des Strafverfahrens sowie für die Wiedereinsetzung in den vorigen Stand gelten die im 16. Hauptstück enthaltenen Bestimmungen.“
  * § 480 Satz 2: „In den Fällen der §§ 352 bis 356 entscheidet das Bezirksgericht über die Bewilligung der Wiederaufnahme.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 478: 21 (gelesen: 10), § 479: 2, § 480: 1. **Die weiteren Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* § 478, OGH **RS0059446** (`ECLI:AT:OGH0002:1969:RS0059446`, 12Os15/69 (12Os16/69); 10Os7/72; 11Os20/77; 12Os18/88; 14Os194/94; 13Os83/97; 11Os133/06b; 14Os79/20d (14Os80/20a; 14Os81/20y); 13Os19/22a (13Os20/22y); 15Os93/22y (15Os97/22m); 11Os89/23g (11Os90/23d; 11Os91/23a; 11Os92/23y); 15Os70/24v (15Os71/24s); 12Os24/26k (12Os25/26g; 12Os26/26d; 12Os27/26a; 12Os28/26y); 12Os72/26v (12Os73/26s; 12Os74/26p; 12Os75/26k); 2026-08-05): »Nur die Zustellung einer richtigen Rechtsmittelbelehrung entspricht der Vorschrift des § 152 Abs 2 Geo. Der Richter (Vorsitzende) hat durch ausdrückliche Zustellverfügung vorzusorgen, daß diesem Erfordernis von der Geschäftsstelle auch wirklich entsprochen wird.« Gerechnet in `schriftlicheRechtsmittelbelehrung` (nur die Zustellung einer richtigen Rechtsmittelbelehrung entspricht der Vorschrift, bei Abwesenheitsurteilen stets schriftlich).
* § 478, OGH **RS0096533** (`ECLI:AT:OGH0002:1995:RS0096533`, 14Os194/94; 11Os133/06b; 15Os170/15m (15Os171/15h; 15Os172/15f; 15Os173/15b; 15Os174/15z); 14Os79/20d (14Os80/20a; 14Os81/20y); 13Os19/22a (13Os20/22y); 15Os93/22y (15Os97/22m); 11Os89/23g (11Os90/23d; 11Os91/23a; 11Os92/23y); 15Os131/23p (15Os132/23k; 15Os133/23g); 15Os70/24v (15Os71/24s); 12Os24/26k (12Os25/26g; 12Os26/26d; 12Os27/26a; 12Os28/26y); 12Os72/26v (12Os73/26s; 12Os74/26p; 12Os75/26k); 2026-08-05): »Nach der Vorschrift des § 3 StPO ist das Gericht verpflichtet, den Beschuldigten auch dort, wo es nicht ausdrücklich vorgeschrieben ist, über seine Rechte zu belehren. Da bei einem Abwesenheitsurteil eine mündliche Rechtsmittelbelehrung im Anschluß an die Urteilsverkündung nicht in Betracht kommt, bestimmt § 152 Abs 3 Geo, daß mit dem Abwesenheitsurteil stets eine (schriftliche) Rechtsmittelbelehrung zuzustellen und dies vom Richter in der Zustellungverfügung ausdrücklich anzuordnen ist.« Gerechnet in `schriftlicheRechtsmittelbelehrung` (bei einem Abwesenheitsurteil ist stets eine schriftliche Rechtsmittelbelehrung zuzustellen).
* § 478, OGH **RS0101837** (`ECLI:AT:OGH0002:1955:RS0101837`, 5Os500/55; 8Os400/60; 10Os261/69 (10Os262/69; 10Os263/69); 13Os109/78 (13Os110/78); 9Os158/78; 13Os171/79 (13Os172/79); 14Os194/94; 11Os133/06b; 11Os81/08h (11Os82/08f); 13Os80/10d (13Os81/10a; 13Os82/10y; 13Os83/10w; 13Os84/10t); 11Os35/13a (11Os36/13y; 11Os37/13w; 11Os38/13t); 11Os120/17g; 15Os131/23p (15Os132/23k; 15Os133/23g); 2023-12-14): »Die Berufung kann schon mit dem Einspruch verbunden werden. - Der Ehegatte ist zur Erhebung des Einspruchs nicht berechtigt.« Gerechnet in `einspruchErhebbar` (der Ehegatte ist zur Erhebung des Einspruchs nicht berechtigt, ausgeschlossen; die Berufung kann mit dem Einspruch verbunden werden, `berufungsanmeldungRechtzeitig`).
* § 478, OGH **RS0101844** (`ECLI:AT:OGH0002:1932:RS0101844`, 5Os1063/32; 10Os35/63 (10Os36/63, 10Os37/63, 10Os38/63, 10Os39/63); 12Os191/64 (12Os192/64, 12Os193/64); 12Os141/89 (12Os142/89); 1989-11-09): »Ist der Angeklagte bei der über seinen Einspruch angeordneten Verhandlung nicht erschienen, so hat dies nur dann die Rechtskraft des angefochtenen Urteils zur Folge, wenn der Angeklagte bei der Ladung zur Einspruchsverhandlung über diese Rechtsfolge belehrt worden ist.« Gerechnet in `rechtskraftBeiNichterscheinen` (das Nichterscheinen bei der Einspruchsverhandlung hat die Rechtskraft nur zur Folge, wenn bei der Ladung über diese Rechtsfolge belehrt wurde).
* § 478, OGH **RS0101870** (`ECLI:AT:OGH0002:1983:RS0101870`, 12Os125/83 (12Os126/83); 1983-10-13): »Wird mit dem Einspruch die Berufung verbunden, so ist die Frist für die Anmeldung der Berufung die gleiche wie für die Erhebung des Einspruches.« Gerechnet in `berufungsanmeldungRechtzeitig` (bei verbundener Berufung ist die Anmeldefrist die Einspruchsfrist).
* § 478, OGH **RS0105878** (`ECLI:AT:OGH0002:1996:RS0105878`, 13Os134/96; 11Os81/98; 9Bkd2/08; 15Bkd3/08; 28Ds9/18i; 2019-12-19): »Ein Abwesenheitsurteil in der Bedeutung der §§ 459 und 478 StPO, welches mit Berufung aber auch mit Einspruch angefochten werden kann, liegt immer dann vor, wenn das Urteil in Abwesenheit des Beschuldigten gefällt und verkündet wird, soweit dies nicht auf einer sitzungspolizeilichen Maßnahme (§ 234 StPO) beruht.« Gerechnet in `istAbwesenheitsurteil` (ein Abwesenheitsurteil liegt vor, wenn das Urteil in Abwesenheit gefällt und verkündet wird, soweit dies nicht auf einer sitzungspolizeilichen Maßnahme beruht).
* § 478, OGH **RS0111018** (`ECLI:AT:OGH0002:1998:RS0111018`, 14Os140/98; 1998-11-03): »Die Berufungsfrist betreffend ein im bezirksgerichtlichen Verfahren ergangenes Abwesenheitsurteil endet für den Angeklagten in allen Fällen, in denen ein Einspruch erhoben wurde (gleichgültig, ob eine Beschwerde gegen die Einspruchsentscheidung eingebracht wird oder nicht), erst mit dem 14. Tag nach der Zustellung des den Einspruch verwerfenden Beschlusses.« Gerechnet in `berufungsfristEnde` (die Berufungsfrist endet bei erhobenem Einspruch erst mit dem 14. Tag nach der Zustellung des verwerfenden Beschlusses).
* § 478, OGH **RS0119963** (`ECLI:AT:OGH0002:2005:RS0119963`, 14Os37/05f; 2005-05-10): »Wurde das angemeldete Rechtsmittel gegen ein Abwesenheitsurteil vom Verteidiger ausgeführt, erwirbt der Angeklagte auch dann kein Recht zur neuerlichen Ausführung dieses Rechtsmittels, wenn das Abwesenheitsurteil ihm erst danach gemäß den §§ 447, 79 Abs 4 zweiter Satz StPO zugestellt wurde. Denn nicht anders als § 294 Abs 2 StPO sieht auch § 467 Abs 1 StPO nur eine einzige Ausführung des Rechtsmittels vor. Wird das Rechtsmittel mehrfach ausgeführt, ist nur die Ausführung des Verteidigers beachtlich, wenn die Urteilsabschrift nach § 79 Abs 4 erster Satz (§ 447) StPO diesem zuzustellen war. Über eine bereits ergriffene Berufung darf das Berufungsgericht allerdings nicht vor Ablauf der Einspruchsfrist oder einem - erst nach Urteilszustellung gemäß §§ 447, 79 Abs 4 zweiter Satz StPO zulässigen - Einspruchsverzicht entscheiden.« Gerechnet in `ausfuehrungBeachtlich` (bei mehrfacher Ausführung ist nur die des Verteidigers beachtlich, wenn ihm die Abschrift zuzustellen war).

Gelesen und nicht übernommen:
* **§ 478:** RS0121343 (zur Jugendstrafsache (§ 32 Abs 1, § 46a Abs 2 JGG): gerechnet in `VerfahrenGegenAbwesende.abwesenheitsverfahrenZulaessig` (Eingabe zum Jugendstrafverfahren)); RS0101565 (zur Anwendung des § 427 Abs 1 ohne Zustimmung: gerechnet im Modul `VerfahrenGegenAbwesende`).
* **§ 479:** RS0101877 (Einzelfall der Zurückweisung einer unzulässigen Beschwerde gegen ein Urteil des Oberlandesgerichts als Berufungsgericht; die Aussage des § 479 steht in `weiteresRechtsmittel`); RS0101880 (Einzelfall der Zurückweisung einer „Nichtigkeitsbeschwerde nach § 479“ unter Hinweis auf § 33 Abs 2: keine Aussage über eine Bedingung).
* **§ 480:** RS0097174 (Rechtssatz zu früherer Fassung (§ 90 und § 38 Abs 3 in der Fassung vor der Strafprozessreform) über die formlose Wiederaufnahme; § 480 verweist nur auf das 16. Hauptstück).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚unabwendbares Hindernis‘ (§ 478 Abs 1) gegen ‚unabweisbares Hindernis‘ (§ 427 Abs 3):** Die beiden Vorschriften verwenden verschiedene Wörter; das Modell rechnet § 478 für sich (Wertungen als Eingaben) und verknüpft nur die Frist mit § 427.
* **Beginn der Fristen:** Der Text nennt für den Einspruch die Zustellung des Urteils, für die Beschwerde keinen Beginn; das Modell nimmt den vom Aufrufer gemeldeten Tag (Zustellung).
* **‚diesen Rechtsmittel‘ (Abs 2 Satz 3):** „mit diesem Rechtsmittel für den Fall der Verwerfung die Berufung zu verbinden“: gemeint ist die Beschwerde.
* **§ 480 Satz 2:** Der Satz nennt nur die Zuständigkeit des Bezirksgerichts für die Bewilligung in den Fällen der §§ 352 bis 356.

## Befunde

* **Einspruch (`einspruch_478_beispiele`, `fristen_478_beispiele`, `beschwerdefrist_nie_kuerzer_als_vierzehn_tage`):** Frist von 14 Tagen mit der Verschiebung nach § 84; Ehegatte ausgeschlossen; vorläufige Vernehmung des Anklägers als Bedingung; Beschwerde an das Landesgericht.
* **Folgen (`einspruch_478_beispiele`):** neue Verhandlung bei begründetem Einspruch, wie nach § 457; Rechtskraft bei Nichterscheinen nur nach Belehrung; die Berufungsfrist nach dem Einspruch.
* **§§ 479 und 480 (`sonstige_479_480_beispiele`):** kein weiteres Rechtsmittel gegen das Berufungsurteil des Landesgerichts; das Bezirksgericht bewilligt die Wiederaufnahme in den Fällen der §§ 352 bis 356.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur offen). Tage sind Nat-Tage des Fristkalenders (`Fristende.Fristkalender`).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 69 Mutanten, 66 gültig, 64 getötet, 2 überlebt, 3 ungültig. Beide Überlebenden sind gleichwertig: die Operanden von `Wertung.oder` in `einspruchErhebbar` vertauscht, und Ereignis und Tage in `berufungsfristEnde` vertauscht (`Fristberechnung84.fristende` bildet zuerst die Summe). Keine Sätze ohne brechenden Mutanten (0 von 4). Für `neueVerhandlungAnzuordnen` und `sechzehntesHauptstueckGilt` hat das Werkzeug keinen gültigen Mutanten; je ein Mutant von Hand wurde getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-17.md`).

Nach dem Fix der Review-Befunde (21. Dezember 2026, gezielter Lauf von `berufungsfristEnde`, `berufungsanmeldungRechtzeitig` und `sechzehntesHauptstueckGilt`, `-j 2`): 9 Mutanten, 9 gültig, 8 getötet, 1 überlebt, gleichwertig (Ereignis und Tage in `berufungsfristEnde` vertauscht). Die beiden Mutanten des Reviews (die Summe mit 14 statt `Fristberechnung84.fristende` in `berufungsfristEnde`, der Vergleich mit dem Beginn plus 14 statt `VerfahrenGegenAbwesende.einspruchRechtzeitig` in `berufungsanmeldungRechtzeitig`) wurden von Hand geprüft und sind jetzt getötet (Beispiele mit Beginn am 11. Dezember). Für `sechzehntesHauptstueckGilt` bildet das Werkzeug keinen gültigen Mutanten; zwei Mutanten von Hand (Ergebnis für ein anderes Verfahren, Ergebnis für die drei Verfahren) wurden getötet.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht gerechnet: der Inhalt des 16. Hauptstücks (Modul `WiederaufnahmeGruende` und `WiedereinsetzungVorigerStand`) und der Inhalt der Vorschriften der §§ 469 bis 474.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 478 StPO, § 479 StPO, § 480 StPO, § 427 StPO, § 457 StPO, OGH RS0105878, RS0101837, RS0111018, RS0101844, RS0101870 | `einspruch_478_beispiele`, `fristen_478_beispiele`, `beschwerdefrist_nie_kuerzer_als_vierzehn_tage`, `sonstige_479_480_beispiele`

namespace AustrianLawLean.StPO.EinspruchBezirksgericht

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.VerfahrenGegenAbwesende (einspruchsfristEnde einspruchRechtzeitig)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 478: Einspruch gegen das Abwesenheitsurteil des Bezirksgerichts -/

/-- Rechtsprechung (RS0105878) zu § 478: Ein Abwesenheitsurteil im Sinn des § 478 (das mit Berufung, aber auch mit Einspruch angefochten werden kann) liegt immer dann vor, wenn das Urteil in Abwesenheit des Beschuldigten gefällt und verkündet wird, soweit dies nicht auf einer sitzungspolizeilichen Maßnahme (§ 234) beruht. Beruht es darauf, liegt keines vor (ausgeschlossen); sonst `besteht`, wenn es in Abwesenheit gefällt und verkündet wurde.
    * Rechtsprechung zu § 478. -/
def istAbwesenheitsurteil (inAbwesenheitGefaelltUndVerkuendet beruhtAufSitzungspolizeilicherMassnahme : Bool) : Ausgang :=
  if beruhtAufSitzungspolizeilicherMassnahme then .ausgeschlossen
  else if inAbwesenheitGefaelltUndVerkuendet then .besteht else .nichtGeregelt

/-- Wer den Einspruch erheben will. -/
inductive Einspruchswerber where
  /-- Der Angeklagte. -/
  | angeklagter
  /-- Der Ehegatte des Angeklagten. -/
  | ehegatte
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 478 Abs 1 mit RS0101837: Gegen ein Urteil des Bezirksgerichts, das nach § 427 in Abwesenheit des Angeklagten verkündet wurde, kann dieser binnen 14 Tagen von der Zustellung des Urteils Einspruch erheben, wenn ihm die Vorladung nicht gehörig zugestellt worden ist oder er nachweisen kann, dass er durch ein unabwendbares Hindernis abgehalten worden sei. Die Frist rechnet `VerfahrenGegenAbwesende.einspruchRechtzeitig` (mit dem Beginn, den der Aufrufer als Zustellung meldet): Nach ihrem Ende ist der Einspruch ausgeschlossen. Der Ehegatte ist zum Einspruch nicht berechtigt (RS0101837: ausgeschlossen). Ist das Urteil auf einer sitzungspolizeilichen Maßnahme beruhend kein Abwesenheitsurteil (`istAbwesenheitsurteil` ist ausgeschlossen), ist der Einspruch ausgeschlossen; steht das Abwesenheitsurteil nicht fest (`nichtGeregelt`), sagt der Absatz nichts, ist es offen, bleibt das Ergebnis offen, außer der Einspruch ist aus einem anderen Grund ausgeschlossen (Feststehend schlägt offen). Der Angeklagte kann ihn erheben (`besteht`), wenn eine der beiden Voraussetzungen vorliegt (Wertungen); sonst sagt der Absatz nichts.
    * @key p478/abs1 -/
def einspruchErhebbar (k : Fristkalender) (w : Einspruchswerber) (abwesenheitsurteil : Ausgang) (beginn eingang : Tag)
    (vorladungNichtGehoerigZugestellt unabwendbaresHindernisNachweisbar : Wertung) : Ausgang :=
  let sonst : Ausgang :=
    if !einspruchRechtzeitig k beginn eingang then .ausgeschlossen
    else
      match w with
      | .ehegatte => .ausgeschlossen
      | .angeklagter => vonWertungHinreichend (Wertung.oder vorladungNichtGehoerigZugestellt unabwendbaresHindernisNachweisbar)
      | .andere => .nichtGeregelt
  match abwesenheitsurteil with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => if sonst = .ausgeschlossen then .ausgeschlossen else .offen
  | .nichtGeregelt => if sonst = .ausgeschlossen then .ausgeschlossen else .nichtGeregelt
  | .besteht => sonst

/-- § 478 Abs 1: Der Einspruch wird beim erkennenden Bezirksgericht erhoben; bei einem anderen Gericht sagt der Absatz nichts. -/
def einspruchEinzubringenBei (g : Gerichtsstufe) : Ausgang :=
  if g = .bezirksgericht then .besteht else .nichtGeregelt

/-- § 478 Abs 2 Satz 1: Über den Einspruch hat das Bezirksgericht „nach vorläufiger Vernehmung des Anklägers“ zu erkennen. Die vorläufige Vernehmung ist Voraussetzung: Ohne sie ist die Entscheidung ausgeschlossen; mit ihr sagt der Satz sonst nichts (`nichtGeregelt`).
    * @key p478/abs2/satz1 -/
def entscheidungUeberDenEinspruch (anklaegerVorlaeufigVernommen : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool anklaegerVorlaeufigVernommen)

/-- § 478 Abs 2 Satz 2: Verwirft das Bezirksgericht den Einspruch, steht dem Angeklagten die Beschwerde an das Landesgericht binnen 14 Tagen zu (`besteht`); sonst sagt der Satz nichts.
    * @key p478/abs2/satz2 -/
def beschwerdeGegenVerwerfung (einspruchVerworfen : Bool) (g : Gerichtsstufe) : Ausgang :=
  if einspruchVerworfen && g = .landesgericht then .besteht else .nichtGeregelt

/-- § 478 Abs 2 Satz 2: Das Ende der Beschwerdefrist von 14 Tagen ab dem Beginn, den der Aufrufer meldet (der Text nennt keinen; die Annahme ist die Zustellung des Beschlusses), `Fristberechnung84.fristende`.
    * @key p478/abs2/satz2 -/
def beschwerdefristEnde (k : Fristkalender) (beginn : Tag) : Tag := fristende k beginn 14

/-- Die Beschwerdefrist ist nie kürzer als vierzehn Tage. -/
theorem beschwerdefrist_nie_kuerzer_als_vierzehn_tage (k : Fristkalender) (b : Tag) : b + 14 ≤ beschwerdefristEnde k b :=
  AustrianLawLean.StPO.VerfahrenGegenAbwesende.einspruchsfrist_nie_kuerzer_als_vierzehn_tage k b

/-- § 478 Abs 2 Satz 3: Der Angeklagte ist in diesem Fall berechtigt, mit der Beschwerde für den Fall der Verwerfung die Berufung zu verbinden (`besteht`, wenn der Einspruch verworfen wird; sonst sagt der Satz nichts). Dass mit der Berufung nach den §§ 469 bis 474 zu verfahren ist, wird hier nicht gerechnet.
    * @key p478/abs2/satz3 -/
def berufungMitBeschwerdeVerbinden (einspruchVerworfen : Bool) : Ausgang :=
  if einspruchVerworfen then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101870) zu § 478: Wird mit dem Einspruch die Berufung verbunden, ist die Frist für die Anmeldung der Berufung die gleiche wie für die Erhebung des Einspruchs: Bei der verbundenen Berufung rechnet die Rechtzeitigkeit der Einspruchsfrist (`VerfahrenGegenAbwesende.einspruchRechtzeitig`), sonst die Frist, die der Aufrufer als Ende meldet.
    * Rechtsprechung zu § 478. -/
def berufungsanmeldungRechtzeitig (k : Fristkalender) (mitEinspruchVerbunden : Bool) (beginn eingang fristEndeSonst : Tag) : Bool :=
  if mitEinspruchVerbunden then einspruchRechtzeitig k beginn eingang else decide (eingang ≤ fristEndeSonst)

/-- Rechtsprechung (RS0111018) zu § 478: Die Berufungsfrist gegen ein Abwesenheitsurteil des Bezirksgerichts endet für den Angeklagten in allen Fällen, in denen ein Einspruch erhoben wurde (gleichgültig, ob eine Beschwerde gegen die Einspruchsentscheidung eingebracht wird oder nicht), erst mit dem 14. Tag nach der Zustellung des den Einspruch verwerfenden Beschlusses (`Fristberechnung84.fristende`); ohne Einspruch gilt das Ende, das der Aufrufer meldet.
    * Rechtsprechung zu § 478. -/
def berufungsfristEnde (k : Fristkalender) (einspruchErhoben : Bool) (zustellungDesVerwerfungsbeschlusses fristEndeOhneEinspruch : Tag) : Tag :=
  if einspruchErhoben then fristende k zustellungDesVerwerfungsbeschlusses 14 else fristEndeOhneEinspruch

/-- Rechtsprechung (RS0119963) zu § 478: Wurde das angemeldete Rechtsmittel gegen ein Abwesenheitsurteil vom Verteidiger ausgeführt, erwirbt der Angeklagte kein Recht zur neuerlichen Ausführung; bei mehrfacher Ausführung ist nur die Ausführung des Verteidigers beachtlich, wenn ihm die Urteilsabschrift zuzustellen war (die des Angeklagten ist dann ausgeschlossen). Sonst sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 478. -/
def ausfuehrungBeachtlich (mehrfachAusgefuehrt abschriftAnVerteidigerZuzustellenWar vonVerteidigerAusgefuehrt : Bool) : Ausgang :=
  if mehrfachAusgefuehrt && abschriftAnVerteidigerZuzustellenWar && !vonVerteidigerAusgefuehrt then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RS0096533, RS0059446) zu § 478: Bei einem Abwesenheitsurteil ist mit dem Urteil stets eine (schriftliche) Rechtsmittelbelehrung zuzustellen (`besteht`); nur die Zustellung einer richtigen Belehrung entspricht der Vorschrift (§ 152 Geo, eine Verordnung des Bundesministers für Justiz). Bei anderen Urteilen sagen die Rechtssätze nichts.
    * Rechtsprechung zu § 478. -/
def schriftlicheRechtsmittelbelehrung (abwesenheitsurteil : Bool) : Ausgang :=
  if abwesenheitsurteil then .besteht else .nichtGeregelt

/-- § 478 Abs 3: Findet das Bezirksgericht oder infolge der Beschwerde das Landesgericht den Einspruch begründet, ist eine neue Verhandlung vor dem Bezirksgericht anzuordnen (`besteht`). Dass der Einspruch begründet ist, ist eine Wertung.
    * @key p478/abs3 -/
def neueVerhandlungAnzuordnen (einspruchBegruendet : Wertung) : Ausgang :=
  vonWertungHinreichend einspruchBegruendet

/-- § 478 Abs 3: In der neuen Verhandlung wird, wenn der Angeklagte erscheint, die Sache so verhandelt, wie im § 457 vorgeschrieben ist: Ohne Verteidiger nimmt der Angeklagte dessen Rechte selbst wahr (`HauptverfahrenBezirksgericht.rechteDesVerteidigersSelbstWahrnehmen`); erscheint er nicht, sagt der Absatz nichts.
    * @key p478/abs3 -/
def neueVerhandlungWieParagraph457 (angeklagterErscheint angeklagterHatVerteidiger : Bool) : Ausgang :=
  if angeklagterErscheint then AustrianLawLean.StPO.HauptverfahrenBezirksgericht.rechteDesVerteidigersSelbstWahrnehmen angeklagterHatVerteidiger else .nichtGeregelt

/-- Rechtsprechung (RS0101844) zu § 478: Ist der Angeklagte bei der über seinen Einspruch angeordneten Verhandlung nicht erschienen, hat dies „nur dann“ die Rechtskraft des angefochtenen Urteils zur Folge, wenn der Angeklagte bei der Ladung zur Einspruchsverhandlung über diese Rechtsfolge belehrt worden ist. Ohne Belehrung ist die Rechtskraft ausgeschlossen; mit ihr sagt der Rechtssatz nichts.
    * Rechtsprechung zu § 478. -/
def rechtskraftBeiNichterscheinen (belehrtBeiDerLadung : Bool) : Ausgang :=
  vonWertungNotwendig (Wertung.ofBool belehrtBeiDerLadung)

/-- Beispiele zu § 478: Das Abwesenheitsurteil, die Zuständigkeit, die vorläufige Vernehmung, die Beschwerde, die verbundene Berufung, die Verhandlung und die Rechtskraft. -/
theorem einspruch_478_beispiele :
    istAbwesenheitsurteil true false = .besteht ∧ istAbwesenheitsurteil true true = .ausgeschlossen ∧ istAbwesenheitsurteil false false = .nichtGeregelt ∧
    einspruchEinzubringenBei .bezirksgericht = .besteht ∧ einspruchEinzubringenBei .landesgericht = .nichtGeregelt ∧
    entscheidungUeberDenEinspruch false = .ausgeschlossen ∧ entscheidungUeberDenEinspruch true = .nichtGeregelt ∧
    beschwerdeGegenVerwerfung true .landesgericht = .besteht ∧ beschwerdeGegenVerwerfung false .landesgericht = .nichtGeregelt ∧
    beschwerdeGegenVerwerfung true .oberlandesgericht = .nichtGeregelt ∧
    berufungMitBeschwerdeVerbinden true = .besteht ∧ berufungMitBeschwerdeVerbinden false = .nichtGeregelt ∧
    ausfuehrungBeachtlich true true false = .ausgeschlossen ∧ ausfuehrungBeachtlich true true true = .nichtGeregelt ∧ ausfuehrungBeachtlich false true false = .nichtGeregelt ∧
    schriftlicheRechtsmittelbelehrung true = .besteht ∧ schriftlicheRechtsmittelbelehrung false = .nichtGeregelt ∧
    neueVerhandlungAnzuordnen .ja = .besteht ∧ neueVerhandlungAnzuordnen .nein = .nichtGeregelt ∧ neueVerhandlungAnzuordnen .offen = .offen ∧
    neueVerhandlungWieParagraph457 true false = .besteht ∧ neueVerhandlungWieParagraph457 true true = .nichtGeregelt ∧
    neueVerhandlungWieParagraph457 false false = .nichtGeregelt ∧
    rechtskraftBeiNichterscheinen false = .ausgeschlossen ∧ rechtskraftBeiNichterscheinen true = .nichtGeregelt := by decide

/-- Beispiele zu den Fristen des § 478 (Beginn Donnerstag, 10. Dezember 2026: Ende Donnerstag, 24. Dezember; Beginn Freitag, 11. Dezember: Ende Montag, 28. Dezember 2026 wegen des Feiertags und des Wochenendes): der Einspruch, die Beschwerdefrist, die verbundene Berufung und die Berufungsfrist nach dem Einspruch, je mit einem Beispiel, in dem die Verschiebung wirkt (Beginn am 11. Dezember: der 28. Dezember ist noch rechtzeitig, der 29. nicht, das Ende der Berufungsfrist ist der 28. Dezember und nicht der 25.). -/
theorem fristen_478_beispiele :
    einspruchErhebbar (argKalender .offen) .angeklagter .besteht (tagNr 2026 12 10) (tagNr 2026 12 24) .ja .nein = .besteht ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .besteht (tagNr 2026 12 10) (tagNr 2026 12 25) .ja .nein = .ausgeschlossen ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .besteht (tagNr 2026 12 11) (tagNr 2026 12 28) .nein .ja = .besteht ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .besteht (tagNr 2026 12 11) (tagNr 2026 12 28) .nein .nein = .nichtGeregelt ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .besteht (tagNr 2026 12 11) (tagNr 2026 12 28) .nein .offen = .offen ∧
    einspruchErhebbar (argKalender .offen) .ehegatte .besteht (tagNr 2026 12 10) (tagNr 2026 12 24) .ja .ja = .ausgeschlossen ∧
    einspruchErhebbar (argKalender .offen) .andere .besteht (tagNr 2026 12 10) (tagNr 2026 12 24) .ja .ja = .nichtGeregelt ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .ausgeschlossen (tagNr 2026 12 10) (tagNr 2026 12 24) .ja .ja = .ausgeschlossen ∧
    beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    beschwerdefristEnde (argKalender .offen) (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    berufungsanmeldungRechtzeitig (argKalender .offen) true (tagNr 2026 12 10) (tagNr 2026 12 24) (tagNr 2026 12 20) = true ∧
    berufungsanmeldungRechtzeitig (argKalender .offen) false (tagNr 2026 12 10) (tagNr 2026 12 24) (tagNr 2026 12 20) = false ∧
    berufungsanmeldungRechtzeitig (argKalender .offen) true (tagNr 2026 12 10) (tagNr 2026 12 25) (tagNr 2026 12 31) = false ∧
    berufungsanmeldungRechtzeitig (argKalender .offen) false (tagNr 2026 12 10) (tagNr 2026 12 25) (tagNr 2026 12 25) = true ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .offen (tagNr 2026 12 10) (tagNr 2026 12 25) .ja .nein = .ausgeschlossen ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .offen (tagNr 2026 12 10) (tagNr 2026 12 24) .ja .nein = .offen ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .nichtGeregelt (tagNr 2026 12 10) (tagNr 2026 12 25) .ja .nein = .ausgeschlossen ∧
    einspruchErhebbar (argKalender .offen) .angeklagter .nichtGeregelt (tagNr 2026 12 10) (tagNr 2026 12 24) .ja .nein = .nichtGeregelt ∧
    berufungsanmeldungRechtzeitig (argKalender .offen) true (tagNr 2026 12 11) (tagNr 2026 12 28) (tagNr 2026 12 20) = true ∧
    berufungsanmeldungRechtzeitig (argKalender .offen) true (tagNr 2026 12 11) (tagNr 2026 12 29) (tagNr 2026 12 20) = false ∧
    berufungsfristEnde (argKalender .offen) true (tagNr 2026 12 10) (tagNr 2026 12 15) = tagNr 2026 12 24 ∧
    berufungsfristEnde (argKalender .offen) true (tagNr 2026 12 11) (tagNr 2026 12 15) = tagNr 2026 12 28 ∧
    berufungsfristEnde (argKalender .offen) false (tagNr 2026 12 10) (tagNr 2026 12 15) = tagNr 2026 12 15 := by
  decide +kernel

/-! ## § 479: Kein weiteres Rechtsmittel -/

/-- § 479: Gegen die Urteile der Landesgerichte über eine gemäß den §§ 463, 464 und 478 an sie gelangte Berufung ist ein weiteres Rechtsmittel nicht zulässig (ausgeschlossen). Für andere Urteile und Berufungen sagt § 479 nichts.
    * @key p479/t1 -/
def weiteresRechtsmittel (g : Gerichtsstufe) (berufungGelangtNachParagraph : Nat) : Ausgang :=
  if g = .landesgericht && (berufungGelangtNachParagraph = 463 || berufungGelangtNachParagraph = 464 || berufungGelangtNachParagraph = 478) then .ausgeschlossen
  else .nichtGeregelt

/-! ## § 480: Wiederaufnahme, Erneuerung und Wiedereinsetzung -/

/-- Die Verfahren, auf die § 480 Satz 1 verweist. -/
inductive Verfahrensart480 where
  /-- Die Wiederaufnahme des Strafverfahrens. -/
  | wiederaufnahme
  /-- Die Erneuerung des Strafverfahrens. -/
  | erneuerung
  /-- Die Wiedereinsetzung in den vorigen Stand. -/
  | wiedereinsetzung
  /-- Ein anderes Verfahren. -/
  | andere
  deriving DecidableEq, Repr

/-- § 480 Satz 1: Für die Wiederaufnahme und die Erneuerung des Strafverfahrens sowie für die Wiedereinsetzung in den vorigen Stand gelten die im 16. Hauptstück enthaltenen Bestimmungen: Für diese drei Verfahren gelten sie (`besteht`; ihr Inhalt ist hier nicht gerechnet); für andere Verfahren sagt § 480 nichts.
    * @key p480/t1/satz1 -/
def sechzehntesHauptstueckGilt (v : Verfahrensart480) : Ausgang :=
  match v with
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- § 480 Satz 2: In den Fällen der §§ 352 bis 356 entscheidet das Bezirksgericht über die Bewilligung der Wiederaufnahme; für andere Paragraphen nennt der Satz kein Gericht.
    * @key p480/t1/satz2 -/
def gerichtFuerDieBewilligung (paragraph : Nat) : Option Gerichtsstufe :=
  if 352 ≤ paragraph && paragraph ≤ 356 then some .bezirksgericht else none

/-- Beispiele zu §§ 479 und 480. -/
theorem sonstige_479_480_beispiele :
    weiteresRechtsmittel .landesgericht 463 = .ausgeschlossen ∧ weiteresRechtsmittel .landesgericht 464 = .ausgeschlossen ∧
    weiteresRechtsmittel .landesgericht 478 = .ausgeschlossen ∧ weiteresRechtsmittel .landesgericht 470 = .nichtGeregelt ∧
    weiteresRechtsmittel .oberlandesgericht 464 = .nichtGeregelt ∧
    sechzehntesHauptstueckGilt .wiederaufnahme = .besteht ∧ sechzehntesHauptstueckGilt .wiedereinsetzung = .besteht ∧
    sechzehntesHauptstueckGilt .erneuerung = .besteht ∧ sechzehntesHauptstueckGilt .andere = .nichtGeregelt ∧
    gerichtFuerDieBewilligung 352 = some .bezirksgericht ∧ gerichtFuerDieBewilligung 356 = some .bezirksgericht ∧
    gerichtFuerDieBewilligung 357 = none ∧ gerichtFuerDieBewilligung 351 = none := by decide

end AustrianLawLean.StPO.EinspruchBezirksgericht

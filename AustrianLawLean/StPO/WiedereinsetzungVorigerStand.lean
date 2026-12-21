import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.AntragEinstellung
import AustrianLawLean.StPO.Nichtigkeitsgruende

/-!
# Wiedereinsetzung in den vorigen Stand (§ 364 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 364 (`NOR40093419`).

Das Modul rechnet, **wann gegen die Versäumung der Frist zur Anmeldung, Ausführung oder Erhebung eines Rechtsmittels oder Rechtsbehelfs die Wiedereinsetzung zu bewilligen ist**: § 364 Abs 1 (die drei Voraussetzungen: unabwendbares Ereignis ohne Versehen nicht bloß minderen Grades, Antrag binnen 14 Tagen nach Aufhören des Hindernisses, zugleich Nachholung), Abs 2 (Zuständigkeit), Abs 3 (Einbringung und Gegenäußerung binnen 14 Tagen), Abs 4 (keine aufschiebende Wirkung, Hemmung der Vollstreckung nach Ermessen, Beseitigung der Folgen) und Abs 6 (keine Wiedereinsetzung gegen die Versäumung der Antragsfrist). Die Fristen von 14 Tagen rechnet `Fristberechnung84.fristende`. Die Rechtsprechung betrifft vor allem die Beurteilung, was ein Wiedereinsetzungsgrund ist (unrichtiger Hinweis auf die Rechtsmittelfrist; Verschulden des Verteidigers; Versehen von Kanzleiangestellten), die Zuständigkeit und die Anfechtbarkeit des Beschlusses. Alle Wertungen und Tatsachen sind Eingaben.

Zitate:
* **§ 364 StPO:**
  * § 364 Abs 1 Satz 1: „Gegen die Versäumung der Frist zur Anmeldung, Ausführung oder Erhebung eines Rechtsmittels oder Rechtsbehelfs ist den Beteiligten des Verfahrens die Wiedereinsetzung in den vorigen Stand zu bewilligen, sofern sie“
  * § 364 Abs 1 Z 1: „nachweisen, daß es ihnen durch unvorhersehbare oder unabwendbare Ereignisse unmöglich war, die Frist einzuhalten oder die Verfahrenshandlung vorzunehmen, es sei denn, daß ihnen oder ihren Vertretern ein Versehen nicht bloß minderen Grades zur Last liegt,“
  * § 364 Abs 1 Z 2: „die Wiedereinsetzung innerhalb von vierzehn Tagen nach dem Aufhören des Hindernisses beantragen und“
  * § 364 Abs 1 Z 3: „die versäumte schriftliche Verfahrenshandlung zugleich mit dem Antrag nachholen.“
  * § 364 Abs 2 Satz 1: „Über die Wiedereinsetzung entscheidet:“
  * § 364 Abs 2 Z 2: „im Falle des Einspruchs gegen das Abwesenheitsurteil eines Bezirksgerichts das Bezirksgericht;“
  * § 364 Abs 2 Z 3: „in allen anderen Fällen das Gericht, dem die Entscheidung über das Rechtsmittel oder den Rechtsbehelf zusteht.“
  * § 364 Abs 3 Satz 1: „Der Antrag ist bei dem Gericht einzubringen, bei dem die Verfahrenshandlung versäumt wurde.“
  * § 364 Abs 3 Satz 2: „Das Gericht stellt ihn dem Gegner zur Äußerung binnen vierzehn Tagen zu und legt die Akten, sofern es nicht selbst zur Entscheidung berufen ist, nach Ablauf dieser Frist dem zuständigen Gericht vor.“
  * § 364 Abs 4 Satz 1: „Dem Antrag kommt aufschiebende Wirkung nicht zu; das Gericht, bei dem der Antrag einzubringen ist, kann aber die Vollstreckung hemmen, sofern dies nach den Umständen des Falles angemessen erscheint.“
  * § 364 Abs 4 Satz 2: „Wird die Wiedereinsetzung bewilligt, so sind die Folgen des Versäumnisses zu beseitigen und das Verfahren fortzusetzen.“
  * § 364 Abs 6: „Gegen die Versäumung der Frist für einen Wiedereinsetzungsantrag (Abs. 1 Z 2) ist eine Wiedereinsetzung in den vorigen Stand nicht zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 364: 137 Treffer, davon die ersten 10 gespeichert und gelesen (die übrigen 127 nicht gelesen). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0124618** (`ECLI:AT:OGH0002:2008:RS0124618`, 12Os119/08d; 12Os6/09p; 12Os20/09x; 14Os26/09v; 13Os56/09y; 14Os167/10f; 2026-09-07; zu § 364): »Ein vom Beschwerde- oder Berufungsgericht gefasster Beschluss über die Wiedereinsetzung in den vorigen Stand - mit dem im Fall der Abweisung des Antrags nach § 364 Abs 1 StPO das zugleich eingebrachte Rechtsmittel gegenstandslos wird - ist nicht weiter anfechtbar. Nichts anderes gilt für die Rechtsbehelfe eines Antrags auf Fortführung des Verfahrens nach § 195 Abs 1 StPO und für den Anklageeinspruch nach § 212 StPO, weil in beiden genannten Fällen das Oberlandesgericht in der Sache selbst zwar in erster Instanz, allerdings wiederum mit nicht weiter bekämpfbarem Beschluss entscheidet.« Gerechnet in `beschlussAnfechtbar` (Auszug).
* **OGH RS0098989** (`ECLI:AT:OGH0002:1990:RS0098989`, 13Os109/906 (13Os111/90); 11Os94/93; 13Os151/92 (13Os154/92; 13Os155/92); 15Os176/11p (15Os67/12k); 14Os17/13a; 2026-03-24; zu § 364): »Ein nach § 270 Abs 3 StPO in das Urteil aufgenommener, indes unrichtiger Hinweis auf die Verlängerung der Rechtsmittelfrist, der zur Eintragung einer falschen Rechtsmittelfrist im Fristenvormerk führte, bildet einen tauglichen Wiedereinsetzungsgrund.« Gerechnet in `wiedereinsetzungsgrund`.
* **OGH RS0101173** (`ECLI:AT:OGH0002:1946:RS0101173`, 2Os223/46; 13Os151/92 (13Os154/92; 13Os155/92); 11Os135/14h; 12Os10/16m (12Os11/16h); 12Os1/26b; 2026-03-24; zu § 364): »Gesetzesunkenntnis des Verteidigers ist kein Wiedereinsetzungsgrund.« Gerechnet in `wiedereinsetzungsgrund`.
* **OGH RS0103976** (`ECLI:AT:OGH0002:1996:RS0103976`, 11Os123/96; 12Os80/06s (12Os81/06p); 14Os31/20w (14Os32/20t; 14Os41/20s); 12Os86/20v (12Os87/20s; 12Os88/20p); 2025-10-15; zu § 364): »Die Strafprozeßordnung macht keinen Unterschied, ob ein zur Fristversäumung führendes Versehen nicht bloß minderen Grades, das eine Wiedereinsetzung ausschließt, dem Angeklagten oder seinem Verteidiger unterlaufen ist.« Gerechnet in `versehenZugerechnet`.
* **OGH RS0101272** (`ECLI:AT:OGH0002:1977:RS0101272`, 9Os57/77 (9Os58/77); 10Os132/79; 12Os152/79 (12Os153/79); 11Os152/80; 10Os71/81 (10Os72/81); 13Os90/84; 2025-10-15; zu § 364): »Ein Verschulden des Verteidigers ist dem Angeklagten zuzurechnen.« Gerechnet in `versehenZugerechnet`.
* **OGH RS0099993** (`ECLI:AT:OGH0002:1995:RS0099993`, 13Os157/95; 13Os2/08f; 14Os153/21p; 14Os5/22z; 15Os129/22t; 13Os42/25p; 2025-09-09; zu § 364): »Selbst eine nach Urteilsverkündung und Rechtsmittelbelehrung abgegebene allgemeine Erklärung "Rechtsmittel erheben zu wollen" (wie sie der Verteidiger behauptet) stellt eine nicht näher spezifizierte Absichtserklärung dar, die die Frist zur Rechtsmittelanmeldung offen lässt, wie etwa ebenso die Erklärung, auf Rechtsmittel nicht zu verzichten oder sich Bedenkzeit vorzubehalten. Tatsächlich wurde daher keine Frist versäumt sondern vom Angeklagten bewusst nicht genützt.« Gerechnet in `fristVersaeumt`.
* **OGH RS0101250** (`ECLI:AT:OGH0002:1991:RS0101250`, 14Os106/91 (14Os107/91); 13Os165/08a (13Os188/08h); 12Os119/08d; 15Os48/09m (15Os49/09h; 15Os82/09m); 12Os6/09p; 2025-06-04; zu § 364): »Gemäß § 364 Abs 2 StPO hat über die Wiedereinsetzung jenes Gericht zu entscheiden, das zur Entscheidung über das versäumte Rechtsmittel selbst berufen ist. Über eine Berufung gegen das Urteil eines Schöffengerichtes hat aber der Oberste Gerichtshof nur dann abzusprechen, wenn er auch über eine Nichtigkeitsbeschwerde zu befinden hat und nicht nach § 285i StPO vorzugehen ist (§ 296 Abs 1 StPO). Sonst entscheidet über ein solches Rechtsmittel der Gerichtshof zweiter Instanz (§§ 15, 280, 294 f StPO).« Gerechnet in `zustaendigBeiBerufungGegenSchoeffengerichtsurteil` (Auszug).
* **OGH RS0101310** (`ECLI:AT:OGH0002:1990:RS0101310`, 12Os19/90; 11Os66/03; 13Os120/07g; 11Os14/08f (11Os15/08b); 12Os83/08k (12Os107/08i); 12Os8/09g (12Os9/09d); 2025-03-26; zu § 364): »Als ein unabwendbarer, weder dem Wiedereinsetzungswerber noch dessen Verteidiger als Verschulden zurechenbarer Umstand wird nach ständiger Rechtsprechung das einmalige Versehen einer sonst verlässlichen Kanzleiangestellten angesehen, soferne der Anwalt der Pflicht zur Überprüfung seines Personals nicht nachkommen konnte oder sich nach den Umständen darauf verlassen durfte, dass seine Hilfskräfte den ihnen zur Vermeidung von Fristversäumnissen erteilten allgemeinen und besonderen Anweisungen nachkommen würden.« Gerechnet in `kanzleiversehenUnabwendbar`.
* **OGH RS0122717** (`ECLI:AT:OGH0002:2007:RS0122717`, 13Os120/07g; 12Os49/14v; 13Os37/15p; 13Os87/17v (113Os98/17m); 14Os93/18 (14Os94/18g); 11Os28/21h (11Os36/21k); 2025-03-26; zu § 364): »Der Rechtsanwalt darf grundsätzlich darauf vertrauen, dass der einem Kanzleiangestellten (oder einem bereits geprüften Rechtsanwaltsanwärter) für einen bestimmten Tag angeordnete, bloß manipulative Vorgang der Postaufgabe eines Schriftstückes tatsächlich erfolgt. Einer weiteren Kontrolle bedarf es nicht.« Gerechnet in `kanzleiversehenUnabwendbar`.

Gelesen und nicht übernommen:
* **§ 364:** RS0132694 (OGH; Recht des Angeklagten, der die Verfahrenssprache nicht versteht, auf schriftliche Übersetzung des Urteils und Zustellung gemeinsam mit dem Urteil; betrifft die Zustellung und nicht die Wiedereinsetzung).

## Spannungen

### § 364 Abs 1 Z 1: Verschulden des Verteidigers
**Art:** Ergänzung

**Wortlaut:** § 364 Abs 1 Z 1: „es sei denn, daß ihnen oder ihren Vertretern ein Versehen nicht bloß minderen Grades zur Last liegt“ (NOR40093419)

**Rechtsprechung:** OGH RS0101272 (`ECLI:AT:OGH0002:1977:RS0101272`): »Ein Verschulden des Verteidigers ist dem Angeklagten zuzurechnen.«

**Modell:** Der Wortlaut nennt ‚ihnen oder ihren Vertretern‘; der Verteidiger ist Vertreter des Angeklagten, das Verschulden ist ihm zuzurechnen (RS0101272, RS0103976). Für Kanzleiangestellte des Verteidigers nennt der Wortlaut nichts; die Rechtsprechung (RS0101310, RS0122717) beurteilt sie anders: Das Modell rechnet sie nicht als Vertreter (`versehenZugerechnet`), sondern ihr Versehen als unabwendbares Ereignis unter den Bedingungen von RS0101310 (`kanzleiversehenUnabwendbar`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Unvorhersehbare oder unabwendbare Ereignisse‘ (Abs 1 Z 1):** Die Beurteilung, ob ein Hindernis unabwendbar war, ist Wertung (Eingabe); die Rechtssätze rechnen einzelne Fälle (unrichtiger Hinweis, Gesetzesunkenntnis, Kanzleiversehen).
* **‚Nach dem Aufhören des Hindernisses‘ (Abs 1 Z 2):** Der Tag des Aufhörens zählt nicht (§ 84 Abs 1 Z 3); das Modell rechnet die Frist wie jede Tagesfrist (`WiedereinsetzungVorigerStand.wiedereinsetzungsfristEnde`).
* **‚Sofern es nach den Umständen des Falles angemessen erscheint‘ (Abs 4 Satz 1):** Wertung des Gerichts (Eingabe).

## Befunde

* **Voraussetzungen (`wiedereinsetzung_364_beispiele`):** Die Wiedereinsetzung ist zu bewilligen, wenn eine Frist versäumt wurde, das Hindernis unabwendbar war und kein zugerechnetes Versehen nicht bloß minderen Grades vorliegt, der Antrag binnen 14 Tagen eingebracht und die Handlung nachgeholt wurde; Gesetzesunkenntnis des Verteidigers ist kein Grund; ein unrichtiger Hinweis auf die Rechtsmittelfrist ist ein Grund; eine allgemeine Absichtserklärung versäumt keine Frist.
* **Frist und Zuständigkeit (`frist_und_zustaendigkeit_beispiele`):** Das Aufhören des Hindernisses am Freitag, dem 11. Dezember 2026, ergibt das Fristende am Montag, dem 28. Dezember 2026 (Christtag, Stefanitag und Sonntag zählen als freie Tage); die Äußerungsfrist von 14 Tagen ab Zustellung am Montag, dem 7. Dezember 2026, endet am Montag, dem 21. Dezember 2026; keine Wiedereinsetzung gegen die Versäumung dieser Frist; die Zuständigkeit je Versäumung.
* **Wirkung (`wirkung_364_beispiele`):** Keine aufschiebende Wirkung, Hemmung nach Ermessen, Beseitigung der Folgen bei Bewilligung; Aktenvorlage nach Ablauf der Äußerungsfrist.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Der Kalender ist `Grundlagen.Fristende.argKalender`. Das Gericht, dem die Entscheidung über das Rechtsmittel zusteht, ist Eingabe (`Gericht364`), seine Bestimmung rechnen die Module zu den Rechtsmittelgerichten (für die Berufung gegen ein Schöffengerichtsurteil `zustaendigBeiBerufungGegenSchoeffengerichtsurteil`). Das Versehen eines Kanzleiangestellten wirkt nur über das Ergebnis von `kanzleiversehenUnabwendbar`, sonst bleibt die Zurechnung offen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach dem Review): 49 Mutanten, 46 gültig, 39 getötet, 7 überlebt, 3 ungültig. Die 7 Überlebenden sind gleichwertig: In `kanzleiversehenUnabwendbar`, `WiedereinsetzungVorigerStand.z1Erfuellt`, `zustaendigBeiBerufungGegenSchoeffengerichtsurteil` und `wirkungDesAntrags` sind Operanden von `Wertung.und` vertauscht (kommutativ, assoziativ); in `WiedereinsetzungVorigerStand.wiedereinsetzungsfristEnde` und `aeusserungsfristEnde364` sind die Argumente von `Fristberechnung84.fristende` vertauscht (Ereignis und Tage werden addiert); in `WiedereinsetzungVorigerStand.aktenvorlage` ersetzt der Mutant `aeusserungsfristEnde364` durch `WiedereinsetzungVorigerStand.wiedereinsetzungsfristEnde` (beide rechnen 14 Tage nach § 84, gleichwertig). Sätze ohne brechenden Mutanten: `versehen_des_verteidigers_wie_des_angeklagten` (beide Fälle liegen in derselben Alternative von `versehenZugerechnet`; jeder Mutant dort ändert beide Seiten gleich, der Wert ist durch `wiedereinsetzung_364_beispiele` gebunden) und `ogh_und_olg_nicht_beide` (∀-Satz über `zustaendigBeiBerufungGegenSchoeffengerichtsurteil`; der einzige gültige Mutant ist die gleichwertige Vertauschung). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `wiedereinsetzungsgrund`.

## Nicht modelliert

* @nicht-modelliert p364/abs4/satz3: Anmerkung zur Aufhebung des Abs 5 durch BGBl. I Nr. 93/2007, ohne Rechtsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 364 StPO, OGH RS0124618, RS0098989, RS0101173, RS0103976, RS0101272, RS0099993, RS0101250, RS0101310, RS0122717 | `wiedereinsetzung_364_beispiele`, `frist_und_zustaendigkeit_beispiele`, `wirkung_364_beispiele`

namespace AustrianLawLean.StPO.WiedereinsetzungVorigerStand

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Fristberechnung84 (fristende)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Voraussetzungen -/

/-- Wer das Versehen begangen hat (§ 364 Abs 1 Z 1: „ihnen oder ihren Vertretern“; RS0101272, RS0103976, RS0101310). -/
inductive Handelnder364 where
  | beteiligter
  | verteidigerOderVertreter
  | kanzleiangestellter
  | niemand
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0103976, RS0101272) zu § 364 Abs 1 Z 1: Die StPO macht keinen Unterschied, ob ein zur Fristversäumung führendes Versehen nicht bloß minderen Grades dem Angeklagten oder seinem Verteidiger unterlaufen
    ist, und ein Verschulden des Verteidigers ist dem Angeklagten zuzurechnen. Das Versehen des Beteiligten und das des Verteidigers oder Vertreters wird zugerechnet (`ja`); ohne Versehen wird nichts zugerechnet (`nein`). Das Versehen eines Kanzleiangestellten
    wird nur dann nicht zugerechnet (`nein`), wenn es nach den Bedingungen von RS0101310 und RS0122717 als unabwendbar gilt (Ergebnis von `kanzleiversehenUnabwendbar` ist `besteht`); sonst sagt der Wortlaut nichts über Kanzleiangestellte, und die Zurechnung bleibt `offen`.
    * Rechtsprechung zu § 364. -/
def versehenZugerechnet (wer : Handelnder364) (kanzleiversehenUnabwendbar : Ausgang) : Wertung :=
  match wer with
  | .beteiligter | .verteidigerOderVertreter => .ja
  | .kanzleiangestellter => if kanzleiversehenUnabwendbar = .besteht then .nein else .offen
  | .niemand => .nein

/-- Rechtsprechung (RS0101310, RS0122717) zu § 364 Abs 1 Z 1: Als unabwendbarer, weder dem Wiedereinsetzungswerber noch dessen Verteidiger als Verschulden zurechenbarer Umstand wird das einmalige Versehen einer sonst
    verlässlichen Kanzleiangestellten angesehen, sofern der Anwalt der Pflicht zur Überprüfung seines Personals nicht nachkommen konnte oder sich nach den Umständen darauf verlassen durfte, dass seine Hilfskräfte den
    Anweisungen nachkommen würden; der Rechtsanwalt darf grundsätzlich darauf vertrauen, dass der angeordnete bloß manipulative Vorgang der Postaufgabe tatsächlich erfolgt (weitere Kontrolle nicht nötig). Sind das einmalige Versehen,
    die Verlässlichkeit und eine der zwei Bedingungen gegeben (Wertungen), `besteht` die Unabwendbarkeit; sonst sagt der Rechtssatz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * Rechtsprechung zu § 364. -/
def kanzleiversehenUnabwendbar (einmaligesVersehen sonstVerlaesslich anwaltKonnteNichtUeberpruefen anwaltDurfteVertrauen : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und einmaligesVersehen (Wertung.und sonstVerlaesslich (Wertung.oder anwaltKonnteNichtUeberpruefen anwaltDurfteVertrauen)))

/-- Gründe, die die Rechtsprechung als Wiedereinsetzungsgrund beurteilt (RS0098989, RS0101173). -/
inductive Grund364 where
  | unrichtigerHinweisAufDieRechtsmittelfristImUrteil
  | gesetzesunkenntnisDesVerteidigers
  | sonstigerGrund
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0098989, RS0101173) zu § 364 Abs 1 Z 1: Ein nach § 270 Abs 3 in das Urteil aufgenommener unrichtiger Hinweis auf die Verlängerung der Rechtsmittelfrist, der zur Eintragung einer falschen Rechtsmittelfrist im
    Fristenvormerk führte, bildet einen tauglichen Wiedereinsetzungsgrund (`besteht`); die Gesetzesunkenntnis des Verteidigers ist kein Wiedereinsetzungsgrund (`ausgeschlossen`); für jeden anderen Grund sagen die Rechtssätze nichts
    (`nichtGeregelt`).
    * Rechtsprechung zu § 364. -/
def wiedereinsetzungsgrund (g : Grund364) : Ausgang :=
  match g with
  | .unrichtigerHinweisAufDieRechtsmittelfristImUrteil => .besteht
  | .gesetzesunkenntnisDesVerteidigers => .ausgeschlossen
  | .sonstigerGrund => .nichtGeregelt

/-- Rechtsprechung (RS0099993) zu § 364 Abs 1: Eine nach Urteilsverkündung und Rechtsmittelbelehrung abgegebene allgemeine Erklärung, Rechtsmittel erheben zu wollen (oder auf Rechtsmittel nicht zu verzichten oder sich Bedenkzeit
    vorzubehalten), ist eine nicht näher spezifizierte Absichtserklärung, die die Frist zur Rechtsmittelanmeldung offen lässt; tatsächlich wurde keine Frist versäumt, sondern bewusst nicht genützt. Bei bloß einer allgemeinen
    Absichtserklärung ist die Fristversäumung `ausgeschlossen`; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 364. -/
def fristVersaeumt (nurAllgemeineAbsichtserklaerung : Bool) : Ausgang := if nurAllgemeineAbsichtserklaerung then .ausgeschlossen else .nichtGeregelt

/-- § 364 Abs 1 Satz 1, Z 1: Die Voraussetzung der Z 1 ist, dass die Beteiligten nachweisen, dass es ihnen durch unvorhersehbare oder unabwendbare Ereignisse unmöglich war, die Frist einzuhalten oder die Verfahrenshandlung vorzunehmen,
    es sei denn, dass ihnen oder ihren Vertretern ein Versehen nicht bloß minderen Grades zur Last liegt. Das Ergebnis ist eine Wertung: Das Ereignis (Eingabe, `ja`) und kein zugerechnetes Versehen nicht bloß minderen Grades (zugerechnet nach
    `versehenZugerechnet`, bei einem Kanzleiangestellten abhängig vom Ergebnis von `kanzleiversehenUnabwendbar`).
    * @key p364/abs1/z1 -/
def z1Erfuellt (ereignisUnabwendbarDargetan : Wertung) (wer : Handelnder364) (kanzleiversehenUnabwendbar : Ausgang) (versehenNichtBlossMinderenGrades : Wertung) : Wertung :=
  Wertung.und ereignisUnabwendbarDargetan (Wertung.nicht (Wertung.und (versehenZugerechnet wer kanzleiversehenUnabwendbar) versehenNichtBlossMinderenGrades))

/-- Das Ende der Frist von vierzehn Tagen nach dem Aufhören des Hindernisses (§ 364 Abs 1 Z 2): Tagesfrist nach § 84 Abs 1 Z 3 und Z 5 (der Tag des Aufhörens zählt nicht).
    * @key p364/abs1/z2 -/
def wiedereinsetzungsfristEnde (k : Fristkalender) (hindernisAufgehoertAm : Tag) : Tag := fristende k hindernisAufgehoertAm 14

/-- Der Antrag an einem Tag ist rechtzeitig, wenn er spätestens am Fristende eingeht (§ 364 Abs 1 Z 2, § 84 Abs 1 Z 5). -/
def antragRechtzeitig (k : Fristkalender) (hindernisAufgehoertAm tag : Tag) : Bool := decide (tag ≤ wiedereinsetzungsfristEnde k hindernisAufgehoertAm)

/-- § 364 Abs 1 Satz 1, Z 1 bis Z 3: Gegen die Versäumung der Frist zur Anmeldung, Ausführung oder Erhebung eines Rechtsmittels oder Rechtsbehelfs ist den Beteiligten des Verfahrens die Wiedereinsetzung zu bewilligen, sofern
    sie nachweisen, dass es ihnen durch unvorhersehbare oder unabwendbare Ereignisse unmöglich war, die Frist einzuhalten (Z 1, `z1Erfuellt`), die Wiedereinsetzung innerhalb von vierzehn Tagen nach dem Aufhören des Hindernisses beantragen
    (Z 2) und die versäumte schriftliche Verfahrenshandlung zugleich mit dem Antrag nachholen (Z 3). Sind die Frist versäumt und alle drei Voraussetzungen erfüllt, `besteht` die Pflicht; sonst sagt der Satz nichts (`nichtGeregelt`; ‚sofern‘ als
    hinreichende Voraussetzung); `offen` bleibt `offen`. Ob der Antrag innerhalb der Frist der Z 2 gestellt ist, rechnet `antragRechtzeitig` aus dem Tag des Aufhörens des Hindernisses und dem Tag des Antrags (Kalender als Eingabe). Die Sperre des Abs 6 (keine Wiedereinsetzung gegen die Versäumung der Antragsfrist) rechnet `wiedereinsetzungGegenWiedereinsetzungsfrist`.
    * @key p364/abs1/satz1
    * @key p364/abs1/z3 -/
def wiedereinsetzungZuBewilligen (k : Fristkalender) (hindernisAufgehoertAm antragstag : Tag) (fristVersaeumtTatsaechlich handlungNachgeholt : Bool) (z1 : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und (Wertung.ofBool (fristVersaeumtTatsaechlich && antragRechtzeitig k hindernisAufgehoertAm antragstag && handlungNachgeholt)) z1)

/-! ## Abs 2 bis 4 und 6: Zuständigkeit und Verfahren -/

/-- Die Gerichte der Zuständigkeitsregel des Abs 2. -/
inductive Gericht364 where
  | bezirksgericht
  | landesgericht
  | oberlandesgericht
  | oberstesGericht
  deriving DecidableEq, Repr

/-- Was versäumt wurde (§ 364 Abs 2 Z 2 und Z 3). -/
inductive Versaeumung364 where
  | einspruchGegenAbwesenheitsurteilEinesBezirksgerichts
  | anderesRechtsmittelOderRechtsbehelf
  deriving DecidableEq, Repr

/-- § 364 Abs 2 Satz 1, Z 2 und Z 3: Über die Wiedereinsetzung entscheidet im Fall des Einspruchs gegen das Abwesenheitsurteil eines Bezirksgerichts das Bezirksgericht (Z 2), in allen anderen Fällen das Gericht, dem die Entscheidung
    über das Rechtsmittel oder den Rechtsbehelf zusteht (Z 3; das Gericht, dem die Entscheidung über das Rechtsmittel zusteht, ist Eingabe). Das genannte Gericht ist zuständig (`besteht`); jedes andere Gericht nennt der Absatz nicht (`nichtGeregelt`). Die Z 1 ist durch
    BGBl. I Nr. 93/2007 aufgehoben (Anmerkung im Text).
    * @key p364/abs2/satz1
    * @key p364/abs2/z2
    * @key p364/abs2/z3 -/
def zustaendigFuerWiedereinsetzung (v : Versaeumung364) (g gerichtDasUeberDasRechtsmittelEntscheidet : Gericht364) : Ausgang :=
  match v with
  | .einspruchGegenAbwesenheitsurteilEinesBezirksgerichts => if g = .bezirksgericht then .besteht else .nichtGeregelt
  | .anderesRechtsmittelOderRechtsbehelf => if g = gerichtDasUeberDasRechtsmittelEntscheidet then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101250) zu § 364 Abs 2 Z 3 mit § 296 Abs 1 Satz 2: Über eine Berufung gegen das Urteil eines Schöffengerichts hat der Oberste Gerichtshof nur dann abzusprechen, wenn er auch über eine Nichtigkeitsbeschwerde zu befinden hat und nicht nach
    § 285i vorzugehen ist (RS0101250: notwendige Bedingung); in diesem Fall entscheidet er auch über die Berufung (§ 296 Abs 1 Satz 2: hinreichende Bedingung); sonst entscheidet der Gerichtshof zweiter Instanz (hier das Oberlandesgericht). Ob eine Nichtigkeitsbeschwerde zu entscheiden ist und ob nach § 285i vorzugehen ist, sind Eingaben (Wertungen; Wurde die Nichtigkeitsbeschwerde vor der Vorlage der Akten zurückgezogen, fehlt der Anknüpfungspunkt für die
    Zuständigkeit des Obersten Gerichtshofs). Für den Obersten Gerichtshof `besteht` die Zuständigkeit, wenn beide Bedingungen erfüllt sind; sonst ist sie `ausgeschlossen` und für das Oberlandesgericht `besteht` sie; ist eine Bedingung offen, ist es `offen`; für andere Gerichte sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 364. -/
def zustaendigBeiBerufungGegenSchoeffengerichtsurteil (g : Gericht364) (nichtigkeitsbeschwerdeVorOghZuEntscheiden vorgehenNach285i : Wertung) : Ausgang :=
  let oghEntscheidet := Wertung.und nichtigkeitsbeschwerdeVorOghZuEntscheiden (Wertung.nicht vorgehenNach285i)
  match g with
  | .oberstesGericht => vonWertungAusloesend oghEntscheidet
  | .oberlandesgericht => vonWertungAusloesend (Wertung.nicht oghEntscheidet)
  | _ => .nichtGeregelt

/-- § 364 Abs 3 Satz 1: Der Antrag ist bei dem Gericht einzubringen, bei dem die Verfahrenshandlung versäumt wurde (`besteht` für dieses Gericht); für jedes andere sagt der Satz nichts (`nichtGeregelt`).
    * @key p364/abs3/satz1 -/
def einzubringenBei364 (g gerichtBeiDemVersaeumtWurde : Gericht364) : Ausgang := if g = gerichtBeiDemVersaeumtWurde then .besteht else .nichtGeregelt

/-- § 364 Abs 3 Satz 2, erster Teil: Das Gericht stellt den Antrag dem Gegner zur Äußerung binnen vierzehn Tagen zu (`besteht` die Pflicht, wenn der Antrag eingebracht ist; sonst `nichtGeregelt`); das Ende der Äußerungsfrist ist die Tagesfrist
    nach § 84 (`aeusserungsfristEnde364`).
    * @key p364/abs3/satz2 -/
def zustellungAnGegner364 (antragEingebracht : Bool) : Ausgang := hinreichend antragEingebracht

/-- Das Ende der Äußerungsfrist von vierzehn Tagen ab der Zustellung (§ 364 Abs 3 Satz 2). -/
def aeusserungsfristEnde364 (k : Fristkalender) (zustellung : Tag) : Tag := fristende k zustellung 14

/-- § 364 Abs 3 Satz 2, zweiter Teil: Das Gericht legt die Akten, sofern es nicht selbst zur Entscheidung berufen ist, nach Ablauf der Frist dem zuständigen Gericht vor: `besteht` die Pflicht, wenn es nicht selbst zuständig ist und die Äußerungsfrist (Ende nach `aeusserungsfristEnde364` aus dem Tag der Zustellung) an einem Stichtag abgelaufen ist, also ihr Ende vor dem Stichtag liegt;
    sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p364/abs3/satz2 -/
def aktenvorlage (k : Fristkalender) (zustellungAnGegner stichtag : Tag) (selbstZurEntscheidungBerufen : Bool) : Ausgang :=
  hinreichend (!selbstZurEntscheidungBerufen && decide (aeusserungsfristEnde364 k zustellungAnGegner < stichtag))

/-- Rechtsprechung (RS0124618) zu § 364: Ein vom Beschwerde- oder Berufungsgericht gefasster Beschluss über die Wiedereinsetzung (mit dem im Fall der Abweisung das zugleich eingebrachte Rechtsmittel gegenstandslos wird) ist nicht weiter
    anfechtbar; ebenso bei den Rechtsbehelfen eines Antrags auf Fortführung nach § 195 Abs 1 und des Anklageeinspruchs nach § 212, weil dort das Oberlandesgericht in der Sache selbst entscheidet und die Rechtsmittelausschlüsse der §§ 196 Abs 1
    und 214 Abs 1 auch für den Beschluss nach § 364 Abs 1 gelten. Der Beschluss eines Beschwerde- oder Berufungsgerichts oder des Oberlandesgerichts in den zwei Rechtsbehelfen ist `ausgeschlossen` anfechtbar; sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 364. -/
def beschlussAnfechtbar (vomBeschwerdeOderBerufungsgerichtOderOberlandesgerichtInDenZweiRechtsbehelfen : Bool) : Ausgang :=
  if vomBeschwerdeOderBerufungsgerichtOderOberlandesgerichtInDenZweiRechtsbehelfen then .ausgeschlossen else .nichtGeregelt

/-- Was der Antrag bewirkt (§ 364 Abs 4 Satz 1). -/
inductive Wirkung364 where
  | aufschiebendeWirkung
  | hemmungDerVollstreckung
  deriving DecidableEq, Repr

/-- § 364 Abs 4 Satz 1: Dem Antrag kommt aufschiebende Wirkung nicht zu (`ausgeschlossen`); das Gericht, bei dem der Antrag einzubringen ist, kann aber die Vollstreckung hemmen, sofern dies nach den Umständen des Falles angemessen erscheint
    (Wertung): Ist es angemessen und ist es das Gericht der Einbringung, `besteht` die Befugnis; sonst sagt der Satz nichts (`nichtGeregelt`); `offen` bleibt `offen`.
    * @key p364/abs4/satz1 -/
def wirkungDesAntrags (w : Wirkung364) (gerichtDerEinbringung : Bool) (angemessen : Wertung) : Ausgang :=
  match w with
  | .aufschiebendeWirkung => .ausgeschlossen
  | .hemmungDerVollstreckung => vonWertungHinreichend (Wertung.und (Wertung.ofBool gerichtDerEinbringung) angemessen)

/-- § 364 Abs 4 Satz 2: Wird die Wiedereinsetzung bewilligt, so sind die Folgen des Versäumnisses zu beseitigen und das Verfahren fortzusetzen (`besteht` die Pflicht bei Bewilligung; sonst `nichtGeregelt`).
    * @key p364/abs4/satz2 -/
def folgenBeseitigen (bewilligt : Bool) : Ausgang := hinreichend bewilligt

/-- § 364 Abs 6: Gegen die Versäumung der Frist für einen Wiedereinsetzungsantrag (Abs 1 Z 2) ist eine Wiedereinsetzung in den vorigen Stand nicht zulässig (`ausgeschlossen`); gegen die Versäumung einer anderen Frist sagt der Absatz nichts
    (`nichtGeregelt`).
    * @key p364/abs6 -/
def wiedereinsetzungGegenWiedereinsetzungsfrist (versaeumtIstDieFristNachAbs1Z2 : Bool) : Ausgang := if versaeumtIstDieFristNachAbs1Z2 then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

/-- Das Versehen des Verteidigers wird dem Angeklagten zugerechnet: Für jede Eingabe ist die Voraussetzung der Z 1 nicht erfüllt (`nein`), wenn das Versehen nicht bloß minderen Grades ist, gleich, wer von beiden es beging. -/
theorem versehen_des_verteidigers_wie_des_angeklagten (e : Wertung) (a b : Ausgang) :
    z1Erfuellt e .verteidigerOderVertreter a .ja = z1Erfuellt e .beteiligter b .ja := by
  rfl

/-- Das Versehen einer Kanzleiangestellten wird nur dann nicht zugerechnet, wenn es nach RS0101310 und RS0122717 unabwendbar ist: Sonst bleibt die Zurechnung offen, und die Z 1 ist bei einem Versehen nicht bloß minderen Grades (nicht `nein`) nie erfüllt (für jede Beurteilung des Ereignisses). -/
theorem kanzleiversehen_ohne_bedingungen_nie_erfuellt (e v : Wertung) (a : Ausgang) (h : a ≠ .besteht) (hv : v ≠ .nein) :
    z1Erfuellt e .kanzleiangestellter a v ≠ .ja := by
  cases e <;> cases v <;> cases a <;> simp_all [z1Erfuellt, versehenZugerechnet, Wertung.und, Wertung.nicht]

/-- Ohne die Nachholung der Handlung `besteht` die Pflicht zur Wiedereinsetzung nie, für jede Beurteilung der Z 1. -/
theorem ohne_nachholung_nie_besteht (k : Fristkalender) (h t : Tag) (a : Bool) (z1 : Wertung) : wiedereinsetzungZuBewilligen k h t a false z1 ≠ .besteht := by
  cases a <;> cases z1 <;> simp [wiedereinsetzungZuBewilligen, vonWertungHinreichend, Wertung.ofBool, Wertung.und]

/-- Nach Ablauf der Frist der Z 2 `besteht` die Pflicht zur Wiedereinsetzung nie, für jeden Antragstag nach dem Fristende und jede Beurteilung der Z 1. -/
theorem verspaeteter_antrag_nie_besteht (k : Fristkalender) (h t : Tag) (ht : wiedereinsetzungsfristEnde k h < t) (a b : Bool) (z1 : Wertung) :
    wiedereinsetzungZuBewilligen k h t a b z1 ≠ .besteht := by
  have : antragRechtzeitig k h t = false := by
    simp [antragRechtzeitig]
    exact ht
  cases a <;> cases b <;> cases z1 <;> simp [wiedereinsetzungZuBewilligen, this, vonWertungHinreichend, Wertung.ofBool, Wertung.und]

/-- Beim Gericht, das über die Berufung gegen ein Schöffengerichtsurteil entscheidet, können Oberster Gerichtshof und Oberlandesgericht nicht beide zuständig sein, für jede Eingabe (RS0101250 mit § 296 Abs 1 Satz 2). -/
theorem ogh_und_olg_nicht_beide (n v : Wertung) :
    ¬ (zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberstesGericht n v = .besteht ∧ zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberlandesgericht n v = .besteht) := by
  cases n <;> cases v <;> decide

/-- Beispiele zu Abs 1: Alle Voraussetzungen erfüllt (Ereignis unabwendbar, kein Versehen): `besteht`; ein zugerechnetes Versehen nicht bloß minderen Grades macht die Z 1 unerfüllt, ein bloß geringes nicht; das Versehen einer Kanzleiangestellten
    wird nicht zugerechnet; die Frist der Z 2 versäumt oder die Handlung nicht nachgeholt: nichts; offen bleibt offen. Der unrichtige Hinweis ist ein Grund, die Gesetzesunkenntnis des Verteidigers nicht; das Kanzleiversehen mit den Bedingungen von RS0101310;
    die allgemeine Absichtserklärung versäumt keine Frist. -/
theorem wiedereinsetzung_364_beispiele :
    z1Erfuellt .ja .beteiligter .nichtGeregelt .nein = .ja ∧ z1Erfuellt .ja .verteidigerOderVertreter .nichtGeregelt .ja = .nein ∧ z1Erfuellt .ja .kanzleiangestellter .besteht .ja = .ja ∧
    z1Erfuellt .ja .kanzleiangestellter .nichtGeregelt .ja = .offen ∧ z1Erfuellt .ja .kanzleiangestellter .offen .ja = .offen ∧ z1Erfuellt .ja .kanzleiangestellter .nichtGeregelt .nein = .ja ∧
    z1Erfuellt .nein .niemand .nichtGeregelt .nein = .nein ∧
    z1Erfuellt .offen .niemand .nichtGeregelt .nein = .offen ∧ z1Erfuellt .ja .verteidigerOderVertreter .nichtGeregelt .offen = .offen ∧
    wiedereinsetzungZuBewilligen (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) true true .ja = .besteht ∧
    wiedereinsetzungZuBewilligen (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 29) true true .ja = .nichtGeregelt ∧
    wiedereinsetzungZuBewilligen (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) true false .ja = .nichtGeregelt ∧
    wiedereinsetzungZuBewilligen (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) false true .ja = .nichtGeregelt ∧
    wiedereinsetzungZuBewilligen (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) true true .nein = .nichtGeregelt ∧
    wiedereinsetzungZuBewilligen (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) true true .offen = .offen ∧
    versehenZugerechnet .beteiligter .nichtGeregelt = .ja ∧ versehenZugerechnet .verteidigerOderVertreter .nichtGeregelt = .ja ∧ versehenZugerechnet .kanzleiangestellter .besteht = .nein ∧
    versehenZugerechnet .kanzleiangestellter .nichtGeregelt = .offen ∧ versehenZugerechnet .kanzleiangestellter .offen = .offen ∧ versehenZugerechnet .niemand .besteht = .nein ∧
    wiedereinsetzungsgrund .unrichtigerHinweisAufDieRechtsmittelfristImUrteil = .besteht ∧ wiedereinsetzungsgrund .gesetzesunkenntnisDesVerteidigers = .ausgeschlossen ∧ wiedereinsetzungsgrund .sonstigerGrund = .nichtGeregelt ∧
    kanzleiversehenUnabwendbar .ja .ja .ja .nein = .besteht ∧ kanzleiversehenUnabwendbar .ja .ja .nein .ja = .besteht ∧ kanzleiversehenUnabwendbar .ja .ja .nein .nein = .nichtGeregelt ∧
    kanzleiversehenUnabwendbar .nein .ja .ja .ja = .nichtGeregelt ∧ kanzleiversehenUnabwendbar .ja .offen .ja .ja = .offen ∧
    fristVersaeumt true = .ausgeschlossen ∧ fristVersaeumt false = .nichtGeregelt := by
  decide

/-- Beispiele zur Frist und Zuständigkeit: Das Hindernis hört am Freitag, dem 11. Dezember 2026, auf: 14 Tage später ist Freitag, der 25. Dezember (Christtag), dann Samstag (Stefanitag), Sonntag, also Montag, der 28. Dezember 2026; der Antrag am
    28. Dezember ist rechtzeitig, am 29. Dezember nicht; Aufhören am Donnerstag, dem 10. Dezember: Fristende Donnerstag, der 24. Dezember. Die Zuständigkeit: Bezirksgericht beim Einspruch gegen das Abwesenheitsurteil, sonst das Rechtsmittelgericht; die Berufung
    gegen ein Schöffengerichtsurteil beim Obersten Gerichtshof nur bei zugleich zu entscheidender Nichtigkeitsbeschwerde ohne § 285i, sonst beim Oberlandesgericht, bei offener Bedingung offen; die Einbringung; die Aktenvorlage (die Äußerungsfrist nach Zustellung am Montag, dem 7. Dezember 2026, endet am Montag, dem 21. Dezember 2026: am 21. Dezember ist sie nicht abgelaufen, am 22. Dezember schon); die Anfechtbarkeit des Beschlusses; die Wirkung; Abs 6. -/
theorem frist_und_zustaendigkeit_beispiele :
    wiedereinsetzungsfristEnde (argKalender .offen) (tagNr 2026 12 11) = tagNr 2026 12 28 ∧ wiedereinsetzungsfristEnde (argKalender .offen) (tagNr 2026 12 10) = tagNr 2026 12 24 ∧
    antragRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 28) = true ∧ antragRechtzeitig (argKalender .offen) (tagNr 2026 12 11) (tagNr 2026 12 29) = false ∧
    aeusserungsfristEnde364 (argKalender .offen) (tagNr 2026 12 11) = tagNr 2026 12 28 ∧ aeusserungsfristEnde364 (argKalender .offen) (tagNr 2026 12 7) = tagNr 2026 12 21 ∧
    zustaendigFuerWiedereinsetzung .einspruchGegenAbwesenheitsurteilEinesBezirksgerichts .bezirksgericht .oberlandesgericht = .besteht ∧
    zustaendigFuerWiedereinsetzung .einspruchGegenAbwesenheitsurteilEinesBezirksgerichts .oberlandesgericht .oberlandesgericht = .nichtGeregelt ∧
    zustaendigFuerWiedereinsetzung .anderesRechtsmittelOderRechtsbehelf .oberlandesgericht .oberlandesgericht = .besteht ∧
    zustaendigFuerWiedereinsetzung .anderesRechtsmittelOderRechtsbehelf .landesgericht .oberlandesgericht = .nichtGeregelt ∧
    zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberstesGericht .ja .nein = .besteht ∧ zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberlandesgericht .ja .nein = .ausgeschlossen ∧
    zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberstesGericht .ja .ja = .ausgeschlossen ∧ zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberlandesgericht .ja .ja = .besteht ∧
    zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberstesGericht .nein .nein = .ausgeschlossen ∧ zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberlandesgericht .nein .nein = .besteht ∧
    zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberstesGericht .ja .offen = .offen ∧ zustaendigBeiBerufungGegenSchoeffengerichtsurteil .oberlandesgericht .offen .nein = .offen ∧
    zustaendigBeiBerufungGegenSchoeffengerichtsurteil .landesgericht .ja .nein = .nichtGeregelt ∧
    einzubringenBei364 .landesgericht .landesgericht = .besteht ∧ einzubringenBei364 .oberlandesgericht .landesgericht = .nichtGeregelt ∧
    zustellungAnGegner364 true = .besteht ∧ zustellungAnGegner364 false = .nichtGeregelt ∧
    aktenvorlage (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 22) false = .besteht ∧ aktenvorlage (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 22) true = .nichtGeregelt ∧
    aktenvorlage (argKalender .offen) (tagNr 2026 12 7) (tagNr 2026 12 21) false = .nichtGeregelt ∧
    beschlussAnfechtbar true = .ausgeschlossen ∧ beschlussAnfechtbar false = .nichtGeregelt ∧
    wiedereinsetzungGegenWiedereinsetzungsfrist true = .ausgeschlossen ∧ wiedereinsetzungGegenWiedereinsetzungsfrist false = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zur Wirkung: Die aufschiebende Wirkung ist ausgeschlossen, die Hemmung nur beim Gericht der Einbringung und nach Angemessenheit; offen bleibt offen; bei Bewilligung sind die Folgen zu beseitigen. -/
theorem wirkung_364_beispiele :
    wirkungDesAntrags .aufschiebendeWirkung true .ja = .ausgeschlossen ∧ wirkungDesAntrags .hemmungDerVollstreckung true .ja = .besteht ∧
    wirkungDesAntrags .hemmungDerVollstreckung false .ja = .nichtGeregelt ∧ wirkungDesAntrags .hemmungDerVollstreckung true .nein = .nichtGeregelt ∧
    wirkungDesAntrags .hemmungDerVollstreckung true .offen = .offen ∧
    folgenBeseitigen true = .besteht ∧ folgenBeseitigen false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.WiedereinsetzungVorigerStand

import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Vertragswidrigkeit: Abhilfe, Preisminderung und Schadenersatz (§§ 11, 12 PRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. PRG § 11 (`NOR40192816`), § 12
(`NOR40192817`).

Zitate:
* **§ 11 Abs 1 PRG:** „Der Reiseveranstalter ist für die Erbringung aller im Pauschalreisevertrag
  vereinbarten Reiseleistungen unabhängig davon verantwortlich, ob diese Leistungen nach dem Vertrag von
  ihm oder anderen Erbringern von Reiseleistungen zu bewerkstelligen sind.“
* **§ 11 Abs 2 PRG:** „Der Reisende hat dem Reiseveranstalter jede Vertragswidrigkeit, die er während der
  Erbringung der im Pauschalreisevertrag vereinbarten Reiseleistungen wahrnimmt, unter Berücksichtigung
  der jeweiligen Umstände unverzüglich mitzuteilen.“
* **§ 11 Abs 3 PRG:** „Wird eine vertraglich vereinbarte Reiseleistung nicht oder nur mangelhaft
  erbracht, so hat der Reiseveranstalter die Vertragswidrigkeit zu beheben, es sei denn, dass dies
  unmöglich ist oder unter Berücksichtigung des Ausmaßes der Vertragswidrigkeit und des Werts der
  betroffenen Reiseleistung mit unverhältnismäßigen Kosten verbunden wäre.“
* **§ 11 Abs 4 PRG:** „Behebt der Reiseveranstalter die Vertragswidrigkeit entgegen seiner Verpflichtung
  nach Abs. 3 innerhalb einer vom Reisenden gesetzten angemessenen Frist nicht, so kann der Reisende
  selbst Abhilfe schaffen und vom Reiseveranstalter den Ersatz der dafür erforderlichen Ausgaben
  verlangen. Eine Fristsetzung durch den Reisenden ist nicht erforderlich, wenn sich der Reiseveranstalter
  weigert, die Vertragswidrigkeit zu beheben, oder wenn unverzügliche Abhilfe notwendig ist.“
* **§ 11 Abs 6 Satz 1 PRG:** „Hat die Vertragswidrigkeit erhebliche Auswirkungen auf die Durchführung der
  Pauschalreise und behebt der Reiseveranstalter die Vertragswidrigkeit innerhalb einer vom Reisenden
  gesetzten angemessenen Frist nicht, so kann der Reisende ohne Zahlung einer Entschädigung vom
  Pauschalreisevertrag zurücktreten und gegebenenfalls Ansprüche gemäß § 12 erheben.“
* **§ 11 Abs 7 Satz 1 PRG:** „Ist die im Pauschalreisevertrag vereinbarte Rückbeförderung des Reisenden
  aufgrund unvermeidbarer und außergewöhnlicher Umstände nicht möglich, so hat der Reiseveranstalter die
  Kosten für die notwendige Unterbringung des Reisenden, nach Möglichkeit in einer gleichwertigen
  Kategorie, für einen Zeitraum von höchstens drei Nächten zu tragen.“
* **§ 11 Abs 7 Satz 2 PRG:** „Sind in unionsrechtlichen Vorschriften über Passagierrechte für das die
  Rückbeförderung des Reisenden betreffende Beförderungsmittel längere Unterbringungszeiträume
  vorgesehen, so gelten diese Zeiträume.“
* **§ 11 Abs 8 Satz 1 PRG:** „Die Kostenbeschränkung nach Abs. 7 gilt nicht für Personen mit
  eingeschränkter Mobilität gemäß Artikel 2 Buchstabe a der Verordnung (EG) Nr. 1107/2006 […] und deren
  Begleitpersonen, für Schwangere und unbegleitete Minderjährige sowie für Personen, die besondere
  medizinische Betreuung benötigen, sofern der Reiseveranstalter mindestens 48 Stunden vor Beginn der
  Pauschalreise von den besonderen Bedürfnissen dieser Personen in Kenntnis gesetzt wurde.“
* **§ 12 Abs 1 PRG:** „Der Reisende hat Anspruch auf eine angemessene Preisminderung für jeden von einer
  Vertragswidrigkeit betroffenen Zeitraum der Pauschalreise; dies gilt nicht, soweit der Reiseveranstalter
  nachweist, dass die Vertragswidrigkeit dem Reisenden zuzurechnen ist.“
* **§ 12 Abs 2 PRG:** „Der Reisende hat gegen den Reiseveranstalter Anspruch auf angemessenen Ersatz des
  Schadens, den er infolge der Vertragswidrigkeit erlitten hat. War die Vertragswidrigkeit erheblich, so
  umfasst der Schadenersatzanspruch auch den Anspruch auf angemessenen Ersatz der entgangenen
  Urlaubsfreude. Die Unterlassung einer nach § 11 Abs. 2 gebotenen Mitteilung einer wahrgenommenen
  Vertragswidrigkeit kann dem Reisenden als Mitverschulden angerechnet werden (§ 1304 ABGB). Der
  Schadenersatz ist unverzüglich zu leisten.“
* **§ 12 Abs 3 PRG:** „Der Reisende hat keinen Anspruch auf Schadenersatz, soweit der Reiseveranstalter
  nachweist, dass die Vertragswidrigkeit 1. dem Reisenden zuzurechnen ist, 2. einem Dritten zuzurechnen
  ist, der an der Erbringung der vom Pauschalreisevertrag umfassten Reiseleistungen nicht beteiligt ist,
  und die Vertragswidrigkeit weder vorhersehbar noch vermeidbar war oder 3. auf unvermeidbare und
  außergewöhnliche Umstände zurückzuführen ist.“
* **§ 12 Abs 4 Satz 2 PRG:** „Der vom Reiseveranstalter zu leistende Schadenersatz kann im Voraus
  vertraglich nicht eingeschränkt werden.“
* **§ 12 Abs 6 PRG:** „Vereinbarungen, durch die für Ansprüche des Reisenden auf Preisminderung oder
  Schadenersatz eine Verjährungsfrist von weniger als zwei Jahren vorgesehen wird, sind jedenfalls
  unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "PRG §12" --gericht Justiz` (ein Treffer):
* **RWH0000089** (Handelsgericht Wien 50 R 179/24s, Rechtssatz zu § 12 Abs 1): „Bei der Berechnung einer
  Preisminderung nach § 12 Abs 1 PRG ist der Pauschalpreis der Pauschalreise als Bemessungsgrundlage
  heranzuziehen auch wenn der Reisemangel den Transport nicht betraf.“ Das Modell rechnet daher mit dem
  Pauschalpreis (`preisminderung`); wie hoch die Minderung für einen betroffenen Tag ist, bleibt
  Wertung (`prozent`).

Materialien (ErläutRV 1513 BlgNR XXV. GP, Zu § 11 Z 3, Zu § 12 Z 2; Abfrage am 5. Dezember 2026,
parlament.gv.at): „Wenn der Reisende gegen diese Rügeobliegenheit verstößt, kann dies nach § 12 Abs. 2
dritter Satz bei dem dem Reisenden wegen einer Vertragswidrigkeit zustehenden Schadenersatz als
Mitverschulden des Reisenden berücksichtigt werden.“ Zur Preisminderung heißt es nur: „Dies gilt nicht
für Vertragswidrigkeiten, die ihre Ursache in der Sphäre des Reisenden haben.“ Eine Kürzung der
Preisminderung wegen unterlassener Mitteilung nennen die Materialien nicht.

**EuGH 12. Jänner 2023, C-396/21, FTI Touristik, ECLI:EU:C:2023:10** (EUR-Lex CELEX 62021CJ0396, deutsche
Fassung, abgefragt am 9. Dezember 2026; Auslegung von Art 14 Abs 1 der Richtlinie (EU) 2015/2302, auf dem
§ 12 Abs 1 PRG beruht). Rn 40: „Drittens muss der betreffende Reisende, wie sich aus dem 34. Erwägungsgrund
und Art. 13 Abs. 2 der Richtlinie 2015/2302 ergibt, dem Reiseveranstalter unverzüglich – unter
Berücksichtigung der Umstände des Falls – jede im Rahmen der Erbringung der Reiseleistungen des
Pauschalreisevertrags bemerkte Vertragswidrigkeit unverzüglich unter Berücksichtigung der jeweiligen
Umstände mitteilen. Tut er dies nicht, so kann dieses Versäumnis bei der Festlegung der Minderung des Preises
der Pauschalreise berücksichtigt werden, wenn eine solche Meldung die Dauer der festgestellten
Vertragswidrigkeit hätte begrenzen können.“ Rn 41: Waren die Vertragswidrigkeiten durch behördliche Maßnahmen
bedingt, „konnte die Meldung dieser Fälle durch die Kläger des Ausgangsverfahrens ihre Dauer nicht begrenzen.
Das Versäumnis einer Meldung kann daher bei der Festsetzung der Preisminderung nicht berücksichtigt werden.“
Issue #24 gelöst: Die unterlassene Mitteilung kann auch die Preisminderung kürzen, aber nur, soweit eine
Meldung die Dauer der Vertragswidrigkeit begrenzt hätte (`preisminderungMitMitteilung`). Eine Entscheidung
des OGH zu § 12 Abs 1 PRG und der Mitteilung (§ 11 Abs 2 PRG) gibt es im RIS nicht (Abfragen
„PRG“, „PRG §11“, „PRG §12“, „KSchG §31e“ und Volltext „Pauschalreise“, „Reisemangel“, „Reisemängel“,
„Reiseveranstaltungsvertrag“, Stand 9. Dezember 2026); zu § 31e KSchG alt stehen im RIS keine Entscheidungen
zu einer Rügepflicht oder Kürzung der Minderung. Die Rn 40 steht in den Gründen, nicht im Tenor.

Unionsrecht (Richtlinie (EU) 2015/2302, Erwägungsgrund 34, EUR-Lex CELEX 32015L2302, deutsche Fassung,
abgefragt am 6. Dezember 2026): „Tut er dies nicht, so kann dieses Versäumnis bei der Festlegung der
angemessenen Preisminderung oder eines angemessenen Schadenersatzes berücksichtigt werden, wenn eine
solche Meldung den Schaden verhindert oder verringert hätte.“ Ein Erwägungsgrund ist kein Normtext; er
nennt aber, anders als § 12 Abs 2 Satz 3 PRG, auch die Preisminderung (siehe Spannungen).

## Spannungen

### Die Richtlinie lässt die unterlassene Mitteilung auch bei der Preisminderung berücksichtigen, § 12 PRG nennt sie nur beim Schadenersatz
**Art:** Unionsrecht

**Wortlaut:** § 12 Abs 2 Satz 3 PRG (Abs 2 betrifft den Schadenersatz): „Die Unterlassung einer nach § 11 Abs. 2 gebotenen Mitteilung einer wahrgenommenen Vertragswidrigkeit kann dem Reisenden als Mitverschulden angerechnet werden (§ 1304 ABGB).“ Abs 1 (Preisminderung) nennt nur die Zurechnung der Vertragswidrigkeit an den Reisenden (`NOR40192817`).

**Rechtsprechung:** EuGH 12. 1. 2023, C-396/21, FTI Touristik, Rn 40 (zu Art 14 Abs 1 der Richtlinie, auf dem § 12 Abs 1 PRG beruht): „Tut er dies nicht, so kann dieses Versäumnis bei der Festlegung der Minderung des Preises der Pauschalreise berücksichtigt werden, wenn eine solche Meldung die Dauer der festgestellten Vertragswidrigkeit hätte begrenzen können.“ Eine Entscheidung des OGH dazu gibt es im RIS nicht. **Unionsrecht:** Richtlinie (EU) 2015/2302, Erwägungsgrund 34: „Tut er dies nicht, so kann dieses Versäumnis bei der Festlegung der angemessenen Preisminderung oder eines angemessenen Schadenersatzes berücksichtigt werden, wenn eine solche Meldung den Schaden verhindert oder verringert hätte.“ **Materialien:** ErläutRV 1513 BlgNR XXV. GP, Zu § 11 Z 3, nennen nur das Mitverschulden beim Schadenersatz.

**Modell (Lesart):** Der EuGH lässt die Berücksichtigung zu, wenn die Meldung die Dauer hätte begrenzen können, und sagt nichts dazu, wie sich das auf die Höhe auswirkt; die tageweise Kürzung ist eine Annahme des Modells. `preisminderungMitMitteilung` kürzt die Minderung um die Tage, die eine unverzügliche Mitteilung der Vertragswidrigkeit erspart hätte (Parameter vermeidbareTage, Wertung des Aufrufers); `preisminderung` selbst bleibt der Wortlaut ohne Mitteilung. `mitverschuldenAnrechenbar` betrifft weiter nur den Schadenersatz (Abs 2 Satz 3). Der Satz `mitteilung_kuerzt_preisminderung` zeigt den Unterschied an einem Beispiel (`preisminderungMitMitteilung 240000 8 4 30 false true 3 ≠ preisminderung 240000 8 4 30 false`), `mitteilung_unterlassen_ohne_wirkung` die Grenze (kann die Meldung die Dauer nicht begrenzen, keine Kürzung, Rn 41). Ob die Rechtsprechung dies über die Zurechnung in Abs 1 Satz 2 oder über § 1304 ABGB begründet, sagt der EuGH nicht und bildet das Modell nicht ab.

## Befunde

* **Preisminderung nie über dem Pauschalpreis** (`preisminderung_hoechstens_preis`) und **monoton** in
  der Zahl der betroffenen Tage und im Prozentsatz (`preisminderung_monoton`).
* **Unterlassene Mitteilung** (`mitverschuldenAnrechenbar`): Nach den Materialien wirkt sie als
  Mitverschulden beim Schadenersatz; die Preisminderung (`preisminderung`) wird im Modell deswegen nicht
  gekürzt. Erwägungsgrund 34 der Richtlinie (EU) 2015/2302 nennt die Berücksichtigung auch bei der
  angemessenen Preisminderung (siehe Spannungen). **EuGH C-396/21 Rn 40:** Die unterlassene Mitteilung
  kann auch bei der Preisminderung berücksichtigt werden, aber nur, wenn eine Meldung die Dauer der
  Vertragswidrigkeit hätte begrenzen können (`preisminderungMitMitteilung`, `mitteilung_kuerzt_preisminderung`,
  `mitteilung_unterlassen_ohne_wirkung`); eine Kürzung der Tage, an denen die Meldung nichts geändert hätte,
  gibt es im Modell nicht (die Bemessung entscheidet der EuGH nicht, die Tagesrechnung ist Lesart). Eine Entscheidung des OGH dazu gibt es nicht.
* **Schadenersatz und Urlaubsfreude** (`ersatz_urlaubsfreude_nur_bei_erheblichkeit`): Entgangene
  Urlaubsfreude gibt es nur bei erheblicher Vertragswidrigkeit und wenn nichts nach Abs 3 ausschließt.
* **Ausschlussgründe nach Abs 3** (`ausschluss_z1_z2_z3`): Zurechnung an den Reisenden, an einen nicht
  beteiligten Dritten (nur wenn weder vorhersehbar noch vermeidbar) oder unvermeidbare und
  außergewöhnliche Umstände schließen Schadenersatz aus.
* **Vorhersehbarkeit, Vermeidbarkeit und außergewöhnliche Umstände sind Wertungen** (`ersatz_wie_bisher`,
  `ersatz_monoton`, `ersatz_exakt`, `ersatz_offen_beispiele`): „Weder vorhersehbar noch vermeidbar“ (Z 2) und
  „unvermeidbare und außergewöhnliche Umstände“ (Z 3) beurteilt ein Gericht aus den Umständen; im Modell sind
  es Wertungen mit der Voreinstellung offen. Bleibt eine offen und steht kein anderer Ausschluss fest, ist der
  Schadenersatz dem Grunde nach offen (`ausschlussOffen`). Steht ein Ausschluss fest (Zurechnung an den
  Reisenden, Z 1), schlägt das Feststehende das Offene (`ersatz_feststehend_schlaegt_offen`); ebenso, wenn die
  Z 2 an der Tatsache scheitert, dass der Dritte an den Reiseleistungen beteiligt war.
* **Selbstabhilfe** (`selbstabhilfe_nur_bei_pflicht`): Der Reisende kann sich nur dann selbst helfen,
  wenn der Veranstalter zur Abhilfe verpflichtet ist.
* **Unterbringungskosten** (`unterbringung_drei_naechte`): Die Obergrenze der zu tragenden Nächte ist
  drei, außer bei den Personengruppen des Abs 8 (keine Obergrenze) oder bei längeren unionsrechtlichen
  Zeiträumen (dann gilt der längere Zeitraum). Wie viele Nächte tatsächlich zu tragen sind, hängt von
  der Notwendigkeit ab (ist die Rückbeförderung nur eine Nacht unmöglich, ist es eine Nacht).
* **Klauseln** (`verjaehrung_unter_zwei_jahren_unwirksam`, `haftungsbeschraenkung_unwirksam`).

**Annahmen:** (1) Die Angemessenheit der Preisminderung ist Parameter `prozent` je betroffenem Tag
(0 bis 100); gerechnet wird `preis * betroffeneTage * prozent / (dauer * 100)`, Rundung nach unten.
(2) Erheblichkeit der Vertragswidrigkeit, Zurechnung an den Reisenden und die Beteiligung des Dritten sind Parameter
(Beweislast beim Veranstalter, nicht modelliert); Vorhersehbarkeit, Vermeidbarkeit und außergewöhnliche Umstände
sind Wertungen (Voreinstellung offen), die der Aufrufer entscheidet. (3) Verjährung in Monaten, „weniger als zwei Jahre“
heißt weniger als 24 Monate.

## Nicht modelliert

* § 11 Abs 5 (andere Vorkehrungen und angemessene Preisminderung bei geringerer Qualität), Abs 6 Satz 2
  (Ansprüche nach § 12 neben der Vertragsbeendigung) und Satz 3 (Rückbeförderung), Abs 8 Satz 2 (keine Berufung auf Umstände, wenn sich der Beförderer nach
  Unionsrecht nicht darauf berufen kann).
* § 12 Abs 4 Satz 1 (völkerrechtliche Haftungsbeschränkungen) und Abs 5 (Verordnung (EG) Nr. 261/2004,
  Anrechnung); die Höhe des Schadenersatzes und der entgangenen Urlaubsfreude; das Mitverschulden nach
  § 1304 ABGB der Höhe nach (`mitverschuldenAnrechenbar` sagt nur, dass es möglich ist); welche Tage eine
  Meldung erspart hätte (`vermeidbareTage` ist ein Parameter, keine Berechnung).
* Verjährung im Einzelnen und die Pflicht zur unverzüglichen Mitteilung im Einzelnen (was „unverzüglich“
  ist).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PRG.Gewaehrleistung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abhilfe und Rücktritt (§ 11) -/

/-- § 11 Abs 3: Der Reiseveranstalter muss die Vertragswidrigkeit beheben, außer das ist unmöglich oder
    mit unverhältnismäßigen Kosten verbunden (Wertung: Ausmaß der Vertragswidrigkeit und Wert der
    betroffenen Reiseleistung). -/
def abhilfepflicht (unmoeglich unverhaeltnismaessig : Bool) : Bool := !unmoeglich && !unverhaeltnismaessig

/-- § 11 Abs 4: Der Reisende kann selbst Abhilfe schaffen und Ersatz der erforderlichen Ausgaben
    verlangen, wenn der Veranstalter trotz Pflicht (Abs 3) nicht innerhalb einer vom Reisenden gesetzten
    angemessenen Frist behebt; die Fristsetzung ist nicht nötig, wenn der Veranstalter sich weigert oder
    unverzügliche Abhilfe notwendig ist. -/
def selbstabhilfe (pflicht fristAbgelaufen weigerung dringend : Bool) : Bool :=
  pflicht && (fristAbgelaufen || weigerung || dringend)

/-- § 11 Abs 6 Satz 1: Rücktritt ohne Entschädigung, wenn die Vertragswidrigkeit erhebliche
    Auswirkungen auf die Durchführung der Pauschalreise hat und der Veranstalter innerhalb der vom
    Reisenden gesetzten angemessenen Frist nicht behebt. -/
def ruecktrittWegenVertragswidrigkeit (erheblicheAuswirkung fristAbgelaufen : Bool) : Bool :=
  erheblicheAuswirkung && fristAbgelaufen

/-- § 11 Abs 7 und 8: Zahl der Nächte, deren Unterbringung der Veranstalter bei nicht möglicher
    Rückbeförderung wegen unvermeidbarer und außergewöhnlicher Umstände höchstens zu tragen hat
    (Obergrenze, nicht Mindestdauer: Abs 7 Satz 1 verlangt nur die Kosten der notwendigen Unterbringung
    „für einen Zeitraum von höchstens drei Nächten“). `none` heißt
    keine Beschränkung (Personen nach Abs 8 Satz 1, wenn der Veranstalter mindestens 48 Stunden vor
    Beginn von den Bedürfnissen wusste). Sonst höchstens drei Nächte, oder der längere Zeitraum aus
    unionsrechtlichen Passagierrechten (Abs 7 Satz 2, `unionsNaechte`). -/
def unterbringungNaechte (besondererPersonenkreis mitgeteilt48h : Bool) (unionsNaechte : Nat) :
    Option Nat :=
  if besondererPersonenkreis && mitgeteilt48h then none else some (max 3 unionsNaechte)

/-! ## Preisminderung und Schadenersatz (§ 12) -/

/-- § 12 Abs 1: Preisminderung in Cent. Bemessungsgrundlage ist der Pauschalpreis (HG Wien RWH0000089);
    für jeden von der Vertragswidrigkeit betroffenen Tag der Reise (`betroffeneTage` von `dauerTage`)
    wird der Prozentsatz `prozent` (angemessene Minderung in vH, Wertung des Aufrufers) vom Tagesanteil
    gemindert. Ist die Vertragswidrigkeit dem Reisenden zuzurechnen, gibt es keine Preisminderung. -/
def preisminderung (preis dauerTage betroffeneTage prozent : Nat) (reisendenZuzurechnen : Bool) : Nat :=
  if reisendenZuzurechnen then 0 else preis * betroffeneTage * prozent / (dauerTage * 100)

/-- § 12 Abs 1 mit unterlassener Mitteilung nach § 11 Abs 2, angelehnt an EuGH 12. 1. 2023, C-396/21, Rn 40
    (Art 14 Abs 1 der Richtlinie (EU) 2015/2302); die Höhe der Kürzung ist Lesart des Modells: Hat der Reisende die Vertragswidrigkeit nicht
    mitgeteilt, kann das bei der Preisminderung berücksichtigt werden, „wenn eine solche Meldung die Dauer
    der festgestellten Vertragswidrigkeit hätte begrenzen können“. `vermeidbareTage` sind die betroffenen
    Tage, die eine unverzügliche Meldung erspart hätte (Wertung des Aufrufers); nur sie fallen weg, höchstens
    alle betroffenen Tage. Wurde mitgeteilt, bleibt es bei `preisminderung`. -/
def preisminderungMitMitteilung (preis dauerTage betroffeneTage prozent : Nat)
    (reisendenZuzurechnen mitteilungUnterlassen : Bool) (vermeidbareTage : Nat) : Nat :=
  preisminderung preis dauerTage
    (if mitteilungUnterlassen then betroffeneTage - vermeidbareTage else betroffeneTage) prozent
    reisendenZuzurechnen

/-- Ausgang der Prüfung des Schadenersatzes. -/
inductive Ersatz where
  /-- Kein Schadenersatz nach § 12 Abs 3. -/
  | ausgeschlossen
  /-- Schadenersatz ohne entgangene Urlaubsfreude (Abs 2 Satz 1). -/
  | ohneUrlaubsfreude
  /-- Schadenersatz einschließlich der entgangenen Urlaubsfreude (Abs 2 Satz 2). -/
  | mitUrlaubsfreude
  /-- Ob ein Ausschlussgrund nach Abs 3 vorliegt, hängt an einer offenen Wertung (Z 2 oder Z 3): Das Ergebnis ist offen. -/
  | ausschlussOffen
  deriving DecidableEq, Repr

/-- Umstände der Vertragswidrigkeit (Wertungen oder Beweisergebnisse des Aufrufers). -/
structure Vertragswidrigkeit where
  /-- Abs 2 Satz 2: erheblich. -/
  erheblich : Bool
  /-- Abs 3 Z 1: dem Reisenden zuzurechnen. -/
  reisendenZuzurechnen : Bool := false
  /-- Abs 3 Z 2: einem Dritten zuzurechnen, der an der Erbringung der Reiseleistungen nicht beteiligt
      ist. -/
  dritterNichtBeteiligt : Bool := false
  /-- Abs 3 Z 2: und weder vorhersehbar noch vermeidbar. Eine Wertung der Umstände; Voreinstellung offen. -/
  wederVorhersehbarNochVermeidbar : Wertung := .offen
  /-- Abs 3 Z 3: auf unvermeidbare und außergewöhnliche Umstände zurückzuführen. Eine Wertung der Umstände; Voreinstellung
      offen. -/
  unvermeidbarAussergewoehnlich : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 12 Abs 3: Liegt einer der Ausschlussgründe vor? Z 1 und die Beteiligung des Dritten (Z 2) sind Tatsachen, die beiden
    übrigen Merkmale Wertungen; verknüpft wird mit den Kleene-Operatoren. Steht Z 1 fest, ist das Ergebnis `ja`, auch bei
    offenen Wertungen; ist der Dritte beteiligt, fällt Z 2 fest weg. -/
def schadenersatzAusgeschlossenW (v : Vertragswidrigkeit) : Wertung :=
  Wertung.oder
    (Wertung.oder (Wertung.ofBool v.reisendenZuzurechnen)
      (Wertung.und (Wertung.ofBool v.dritterNichtBeteiligt) v.wederVorhersehbarNochVermeidbar))
    v.unvermeidbarAussergewoehnlich

/-- § 12 Abs 2 und 3: Schadenersatz dem Grunde nach. Bei offenem Ausschlussgrund ist das Ergebnis `ausschlussOffen`. -/
def ersatz (v : Vertragswidrigkeit) : Ersatz :=
  match schadenersatzAusgeschlossenW v with
  | .ja => .ausgeschlossen
  | .nein => if v.erheblich then .mitUrlaubsfreude else .ohneUrlaubsfreude
  | .offen => .ausschlussOffen

/-- § 12 Abs 2 Satz 3: Die Unterlassung der gebotenen Mitteilung (§ 11 Abs 2) kann als Mitverschulden
    angerechnet werden (§ 1304 ABGB). Nur die Möglichkeit, nicht die Höhe. -/
def mitverschuldenAnrechenbar (mitteilungUnterlassen : Bool) : Bool := mitteilungUnterlassen

/-- § 12 Abs 4 Satz 2: Eine vorherige vertragliche Einschränkung des Schadenersatzes ist nicht
    wirksam. -/
def haftungsbeschraenkungWirksam : Bool := false

/-- § 12 Abs 6: Eine Vereinbarung einer Verjährungsfrist für Preisminderung oder Schadenersatz ist nur
    dann nicht jedenfalls unwirksam, wenn die Frist mindestens zwei Jahre (24 Monate) beträgt. -/
def verjaehrungsklauselNichtJedenfallsUnwirksam (monate : Nat) : Bool := decide (24 ≤ monate)

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiele: Preis 2 400 Euro, 8 Tage, Baulärm an 4 Tagen, Minderung 30 vH: 2 400 * 4/8 * 30 vH =
    360 Euro; dem Reisenden zuzurechnen: 0. Schadenersatz in allen drei Ausgängen. -/
example :
    preisminderung 240000 8 4 30 false = 36000 ∧ preisminderung 240000 8 4 30 true = 0 ∧
    ersatz { erheblich := true, wederVorhersehbarNochVermeidbar := .nein, unvermeidbarAussergewoehnlich := .nein }
      = .mitUrlaubsfreude ∧
    ersatz { erheblich := false, wederVorhersehbarNochVermeidbar := .nein, unvermeidbarAussergewoehnlich := .nein }
      = .ohneUrlaubsfreude ∧
    ersatz { erheblich := true, wederVorhersehbarNochVermeidbar := .nein, unvermeidbarAussergewoehnlich := .ja }
      = .ausgeschlossen ∧
    ersatz { erheblich := true, dritterNichtBeteiligt := true, wederVorhersehbarNochVermeidbar := .nein,
             unvermeidbarAussergewoehnlich := .nein } = .mitUrlaubsfreude ∧
    ersatz { erheblich := true, dritterNichtBeteiligt := true, wederVorhersehbarNochVermeidbar := .ja,
             unvermeidbarAussergewoehnlich := .nein } = .ausgeschlossen := by
  decide

/-- Beispiele zur unterlassenen Mitteilung (EuGH C-396/21 Rn 40 und 41): Lärm an 4 von 8 Tagen, Preis
    2 400 Euro, 30 vH. Mitgeteilt: 360 Euro. Nicht mitgeteilt und die Meldung hätte 3 Tage erspart: nur
    1 Tag, 90 Euro. Nicht mitgeteilt, aber die Meldung hätte nichts begrenzt (0 Tage): unverändert 360
    Euro. Hätte die Meldung alle 4 Tage erspart: keine Minderung; mehr vermeidbare Tage als betroffene
    Tage verbrauchen nicht mehr als diese. Dem Reisenden zuzurechnen: weiterhin 0. -/
example :
    preisminderungMitMitteilung 240000 8 4 30 false false 3 = 36000 ∧
    preisminderungMitMitteilung 240000 8 4 30 false true 3 = 9000 ∧
    preisminderungMitMitteilung 240000 8 4 30 false true 0 = 36000 ∧
    preisminderungMitMitteilung 240000 8 4 30 false true 4 = 0 ∧
    preisminderungMitMitteilung 240000 8 4 30 false true 9 = 0 ∧
    preisminderungMitMitteilung 240000 8 4 30 true true 3 = 0 := by
  decide

/-- Beispiele zu § 11: Abhilfe, Selbstabhilfe, Rücktritt, Unterbringung. -/
example :
    abhilfepflicht false false = true ∧ abhilfepflicht true false = false ∧
    abhilfepflicht false true = false ∧
    selbstabhilfe true true false false = true ∧ selbstabhilfe true false true false = true ∧
    selbstabhilfe true false false false = false ∧ selbstabhilfe false true true true = false ∧
    ruecktrittWegenVertragswidrigkeit true true = true ∧
    ruecktrittWegenVertragswidrigkeit true false = false ∧
    unterbringungNaechte false false 0 = some 3 ∧ unterbringungNaechte true true 0 = none ∧
    unterbringungNaechte true false 0 = some 3 ∧ unterbringungNaechte false false 5 = some 5 := by
  decide

/-- Beispiele zu den Klauseln: 18 Monate Verjährung sind jedenfalls unwirksam, 24 nicht. -/
example : verjaehrungsklauselNichtJedenfallsUnwirksam 18 = false ∧
    verjaehrungsklauselNichtJedenfallsUnwirksam 24 = true := by
  decide

/-- Befund (§ 12 Abs 1): Die Preisminderung übersteigt nie den Pauschalpreis, wenn nicht mehr Tage
    betroffen sind, als die Reise dauert, und der Prozentsatz höchstens 100 beträgt. -/
theorem preisminderung_hoechstens_preis (preis dauer betroffen prozent : Nat) (z : Bool)
    (hb : betroffen ≤ dauer) (hp : prozent ≤ 100) :
    preisminderung preis dauer betroffen prozent z ≤ preis := by
  unfold preisminderung
  split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    have h1 : betroffen * prozent ≤ dauer * 100 := Nat.mul_le_mul hb hp
    calc preis * betroffen * prozent = preis * (betroffen * prozent) := Nat.mul_assoc _ _ _
      _ ≤ preis * (dauer * 100) := Nat.mul_le_mul_left _ h1
      _ = dauer * 100 * preis := Nat.mul_comm _ _

/-- Befund (EuGH C-396/21 Rn 40, Unterschied zum Wortlaut): Die unterlassene Mitteilung kann die
    Preisminderung kürzen, wenn die Meldung Tage erspart hätte: Beispiel mit 3 vermeidbaren Tagen. -/
theorem mitteilung_kuerzt_preisminderung :
    preisminderungMitMitteilung 240000 8 4 30 false true 3 <
      preisminderung 240000 8 4 30 false := by
  decide

/-- Befund (EuGH C-396/21 Rn 41, Grenze): Hätte die Meldung die Dauer nicht begrenzen können
    (`vermeidbareTage = 0`) oder wurde mitgeteilt, ändert die Mitteilung die Preisminderung nicht. -/
theorem mitteilung_unterlassen_ohne_wirkung (preis dauer betroffen prozent : Nat) (z m : Bool) :
    preisminderungMitMitteilung preis dauer betroffen prozent z m 0 =
      preisminderung preis dauer betroffen prozent z ∧
    preisminderungMitMitteilung preis dauer betroffen prozent z false 0 =
      preisminderung preis dauer betroffen prozent z := by
  constructor <;> simp [preisminderungMitMitteilung]

/-- Befund (§ 12 Abs 1): Je mehr Tage betroffen sind und je höher die angemessene Minderung, desto
    höher die Preisminderung (bei sonst gleichen Parametern). -/
theorem preisminderung_monoton (preis dauer b1 b2 p1 p2 : Nat) (z : Bool) (hb : b1 ≤ b2)
    (hp : p1 ≤ p2) :
    preisminderung preis dauer b1 p1 z ≤ preisminderung preis dauer b2 p2 z := by
  unfold preisminderung
  split
  · exact Nat.le_refl _
  · apply Nat.div_le_div_right
    exact Nat.mul_le_mul (Nat.mul_le_mul_left _ hb) hp

/-- Befund (EuGH C-396/21 Rn 40): Die Mitteilung kürzt die Preisminderung höchstens: Mit unterlassener
    Mitteilung ist die Minderung nie höher als ohne Berücksichtigung der Mitteilung. -/
theorem preisminderungMitMitteilung_le (preis dauer betroffen prozent : Nat) (z m : Bool) (v : Nat) :
    preisminderungMitMitteilung preis dauer betroffen prozent z m v ≤
      preisminderung preis dauer betroffen prozent z := by
  unfold preisminderungMitMitteilung
  split
  · exact preisminderung_monoton preis dauer _ betroffen prozent prozent z (Nat.sub_le _ _) (Nat.le_refl _)
  · exact Nat.le_refl _

/-- Befund (§ 12 Abs 2 Satz 2): Entgangene Urlaubsfreude wird nur bei erheblicher Vertragswidrigkeit
    ersetzt und nie, wenn ein Ausschlussgrund nach Abs 3 vorliegt oder offen ist: Es steht fest, dass keiner vorliegt. -/
theorem ersatz_urlaubsfreude_nur_bei_erheblichkeit (v : Vertragswidrigkeit)
    (h : ersatz v = .mitUrlaubsfreude) :
    v.erheblich = true ∧ schadenersatzAusgeschlossenW v = .nein := by
  unfold ersatz at h
  cases hw : schadenersatzAusgeschlossenW v <;> rw [hw] at h <;> simp at h
  exact ⟨by simpa using h, rfl⟩

/-- Befund (§ 12 Abs 3): Jeder der drei Ausschlussgründe schließt den Schadenersatz aus (Wertungen mit `ja`). -/
theorem ausschluss_z1_z2_z3 (v : Vertragswidrigkeit) :
    (v.reisendenZuzurechnen = true → ersatz v = .ausgeschlossen) ∧
    (v.dritterNichtBeteiligt = true → v.wederVorhersehbarNochVermeidbar = .ja →
      ersatz v = .ausgeschlossen) ∧
    (v.unvermeidbarAussergewoehnlich = .ja → ersatz v = .ausgeschlossen) := by
  refine ⟨?_, ?_, ?_⟩
  · intro h; simp [ersatz, schadenersatzAusgeschlossenW, h, Wertung.oder, Wertung.ofBool]
  · intro h1 h2
    simp only [ersatz, schadenersatzAusgeschlossenW, h1, h2, Wertung.ofBool, Wertung.und]
    cases v.reisendenZuzurechnen <;> cases v.unvermeidbarAussergewoehnlich <;> simp [Wertung.oder]
  · intro h; simp [ersatz, schadenersatzAusgeschlossenW, h, Wertung.oder]
    cases v.reisendenZuzurechnen <;> cases v.dritterNichtBeteiligt <;> cases v.wederVorhersehbarNochVermeidbar <;>
      simp [Wertung.und, Wertung.ofBool]

/-- Befund (§ 11 Abs 4): Selbstabhilfe setzt die Abhilfepflicht des Veranstalters voraus. -/
theorem selbstabhilfe_nur_bei_pflicht (a b c : Bool) : selbstabhilfe false a b c = false := by
  simp [selbstabhilfe]

/-- Befund (§ 11 Abs 7 und 8): Außer bei den Personen nach Abs 8 mit rechtzeitiger Mitteilung ist die
    **Obergrenze** der zu tragenden Nächte der größere Wert aus drei Nächten und dem unionsrechtlichen
    Zeitraum (sie liegt also nie unter drei). Das ist keine Mindestpflicht: wie viele Nächte tatsächlich
    zu tragen sind, hängt von der Notwendigkeit ab und liegt unter oder bei dieser Grenze. -/
theorem unterbringung_drei_naechte (b m : Bool) (u : Nat) (h : ¬ (b = true ∧ m = true)) :
    unterbringungNaechte b m u = some (max 3 u) ∧ 3 ≤ max 3 u := by
  refine ⟨?_, Nat.le_max_left _ _⟩
  unfold unterbringungNaechte
  have : (b && m) = false := by
    cases b <;> cases m <;> simp_all
  simp [this]

/-- Befund (§ 12 Abs 4 Satz 2): Vorweg vereinbarte Haftungsbeschränkungen sind unwirksam. -/
theorem haftungsbeschraenkung_unwirksam : haftungsbeschraenkungWirksam = false := rfl

/-- Befund (§ 12 Abs 6): Kürzere Verjährungsfristen als 24 Monate sind jedenfalls unwirksam. -/
theorem verjaehrung_unter_zwei_jahren_unwirksam (m : Nat) (h : m < 24) :
    verjaehrungsklauselNichtJedenfallsUnwirksam m = false := by
  simp [verjaehrungsklauselNichtJedenfallsUnwirksam, Nat.not_le.2 h]

/-! ## Offene Wertungen: Vorhersehbarkeit, Vermeidbarkeit, außergewöhnliche Umstände -/

/-- **Satz (Verhalten wie bisher):** Sind beide Wertungen entschieden, rechnet `ersatz` wie die frühere Bool-Fassung
    (`ja` als `true`): Ausgeschlossen bei Zurechnung an den Reisenden, bei einem nicht beteiligten Dritten und weder
    vorhersehbar noch vermeidbar oder bei unvermeidbaren außergewöhnlichen Umständen; sonst mit oder ohne Urlaubsfreude
    nach der Erheblichkeit. -/
theorem ersatz_wie_bisher (v : Vertragswidrigkeit) (h1 : v.wederVorhersehbarNochVermeidbar ≠ .offen)
    (h2 : v.unvermeidbarAussergewoehnlich ≠ .offen) :
    ersatz v =
      if v.reisendenZuzurechnen || (v.dritterNichtBeteiligt && decide (v.wederVorhersehbarNochVermeidbar = .ja)) ||
          decide (v.unvermeidbarAussergewoehnlich = .ja) then .ausgeschlossen
      else if v.erheblich then .mitUrlaubsfreude else .ohneUrlaubsfreude := by
  unfold ersatz schadenersatzAusgeschlossenW
  cases hw1 : v.wederVorhersehbarNochVermeidbar <;> cases hw2 : v.unvermeidbarAussergewoehnlich <;>
    cases hz : v.reisendenZuzurechnen <;> cases hd : v.dritterNichtBeteiligt <;> cases hx : v.erheblich <;>
    simp_all [Wertung.und, Wertung.oder, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen, § 12 Abs 3 Z 1 und Z 2):** Ist der Schadenersatz wegen Zurechnung an den Reisenden
    ausgeschlossen, ist er es, auch wenn Z 2 und Z 3 offen sind. Ebenso hängt Z 2 nicht an der offenen Wertung, wenn der
    Dritte an den Reiseleistungen beteiligt war: Dann entscheidet allein Z 3. -/
theorem ersatz_feststehend_schlaegt_offen (v : Vertragswidrigkeit) :
    (v.reisendenZuzurechnen = true → ersatz v = .ausgeschlossen) ∧
    (v.reisendenZuzurechnen = false → v.dritterNichtBeteiligt = false → v.unvermeidbarAussergewoehnlich = .nein →
      ersatz v = if v.erheblich then .mitUrlaubsfreude else .ohneUrlaubsfreude) := by
  refine ⟨(ausschluss_z1_z2_z3 v).1, ?_⟩
  intro h1 h2 h3
  simp [ersatz, schadenersatzAusgeschlossenW, h1, h2, h3, Wertung.und, Wertung.oder, Wertung.ofBool]

/-- Die Vertragswidrigkeit als Eingabe: `v'` verfeinert `v`, wenn es sich nur in den beiden Wertungen unterscheidet und diese
    verfeinert; entschieden heißt: keine der beiden Wertungen ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Vertragswidrigkeit :=
  ⟨fun v v' => ∃ a b, v' = { v with wederVorhersehbarNochVermeidbar := a, unvermeidbarAussergewoehnlich := b } ∧
      Wertung.Verfeinert v.wederVorhersehbarNochVermeidbar a ∧ Wertung.Verfeinert v.unvermeidbarAussergewoehnlich b,
   fun v => v.wederVorhersehbarNochVermeidbar ≠ .offen ∧ v.unvermeidbarAussergewoehnlich ≠ .offen⟩

/-- Der Schadenersatz als flacher Ergebnistyp mit dem Offen-Ausgang `Ersatz.ausschlussOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ersatz :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ersatz.ausschlussOffen

/-- Hilfssatz: Die Ausschlussprüfung ist exakt und monoton (aus den Kombinatoren: `Exakt.ofBool_oder`, `Exakt.ofBool_und`,
    `Exakt.prod_oder`, `Exakt.zerlegt`). -/
private theorem ausschluss_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton schadenersatzAusgeschlossenW ∧
    Grundlagen.WertungSchnittstelle.Exakt schadenersatzAusgeschlossenW := by
  have hfix : ∀ v v' : Vertragswidrigkeit, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert v v' →
      (fun p : Wertung × Wertung => Wertung.oder (Wertung.oder (Wertung.ofBool v'.reisendenZuzurechnen)
        (Wertung.und (Wertung.ofBool v'.dritterNichtBeteiligt) p.1)) p.2) =
      (fun p : Wertung × Wertung => Wertung.oder (Wertung.oder (Wertung.ofBool v.reisendenZuzurechnen)
        (Wertung.und (Wertung.ofBool v.dritterNichtBeteiligt) p.1)) p.2) := by
    rintro v _ ⟨a, b, rfl, _, _⟩; rfl
  refine ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (v : Vertragswidrigkeit) (p : Wertung × Wertung) => Wertung.oder (Wertung.oder
        (Wertung.ofBool v.reisendenZuzurechnen) (Wertung.und (Wertung.ofBool v.dritterNichtBeteiligt) p.1)) p.2)
      (r := fun (v : Vertragswidrigkeit) => (v.wederVorhersehbarNochVermeidbar, v.unvermeidbarAussergewoehnlich))
      (fun v p p' h => Wertung.oder_mono (Wertung.oder_mono (Wertung.verfeinert_refl _)
        (Wertung.und_mono (Wertung.verfeinert_refl _) h.1)) h.2)
      hfix (by rintro v _ ⟨a, b, rfl, ha, hb⟩; exact ⟨ha, hb⟩),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (v : Vertragswidrigkeit) (p : Wertung × Wertung) => Wertung.oder (Wertung.oder
        (Wertung.ofBool v.reisendenZuzurechnen) (Wertung.und (Wertung.ofBool v.dritterNichtBeteiligt) p.1)) p.2)
      (r := fun (v : Vertragswidrigkeit) => (v.wederVorhersehbarNochVermeidbar, v.unvermeidbarAussergewoehnlich))
      (fun v => Grundlagen.WertungSchnittstelle.Exakt.prod_oder Wertung.verfeinert_refl Wertung.verfeinert_refl
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _
          (Grundlagen.WertungSchnittstelle.Exakt.ofBool_und _ Grundlagen.WertungSchnittstelle.exakt_wertung))
        Grundlagen.WertungSchnittstelle.exakt_wertung)
      hfix (fun v c h => ⟨{ v with wederVorhersehbarNochVermeidbar := c.1, unvermeidbarAussergewoehnlich := c.2 },
        ⟨c.1, c.2, rfl, h.1, h.2⟩, rfl⟩)⟩

/-- **Satz (Monotonie und Exaktheit, `ersatz`, Schnittstelle):** Entscheidet man die beiden Wertungen, verfeinert sich der
    Schadenersatz: `ausschlussOffen` darf sich entscheiden, Entschiedenes bleibt. Und er ist genau dann offen, wenn zwei
    Verfeinerungen der Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). Der Beweis folgt aus
    `Grundlagen.WertungSchnittstelle.flach_monoton_exakt` und der Zerlegung der Ausschlussprüfung. -/
theorem ersatz_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ersatz ∧ Grundlagen.WertungSchnittstelle.Exakt ersatz := by
  obtain ⟨hm, he⟩ := ausschluss_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt Ersatz.ausschlussOffen schadenersatzAusgeschlossenW
    (fun _ => .ausgeschlossen) (fun v => if v.erheblich then .mitUrlaubsfreude else .ohneUrlaubsfreude)
    (fun v => by unfold ersatz; cases schadenersatzAusgeschlossenW v <;> rfl) hm he
    (fun _ _ _ => rfl) (by rintro v _ ⟨a, b, rfl, _, _⟩; rfl)
    (fun _ => by simp) (fun v => by split <;> simp)
    (fun v _ => by split <;> simp)

/-- **Satz (Monotonie, `ersatz`):** Aus `ersatz_monoton_exakt`. -/
theorem ersatz_monoton : Grundlagen.WertungSchnittstelle.Monoton ersatz := ersatz_monoton_exakt.1

/-- **Satz (Exaktheit, `ersatz`):** Aus `ersatz_monoton_exakt`. -/
theorem ersatz_exakt : Grundlagen.WertungSchnittstelle.Exakt ersatz := ersatz_monoton_exakt.2

/-- **Satz (Vollständigkeit, `ersatz`, Schnittstelle):** Sind beide Wertungen entschieden, ist der Schadenersatz nie
    `ausschlussOffen`. -/
theorem ersatz_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig ersatz :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro v _ ⟨h1, h2⟩ ⟨a, b, rfl, ha, hb⟩
        rw [← Wertung.gleich_wenn_bestimmt ha h1, ← Wertung.gleich_wenn_bestimmt hb h2])
    ersatz_exakt

/-- **Beispiel (offene Wertungen, AP 209c):** Bei der Voreinstellung (beide Wertungen offen) und ohne feststehenden Ausschluss
    ist der Schadenersatz offen. Zurechnung an den Reisenden schließt aus, auch bei offenen Wertungen. Ist der Dritte beteiligt,
    entscheidet allein Z 3. Ist er nicht beteiligt, entscheidet Z 2 (`ja`: ausgeschlossen; `nein`: Z 3 entscheidet). Jede
    Wertung allein kann ausschließen (`ja`), oder offen halten (`offen`), oder nicht ausschließen (`nein`). -/
theorem ersatz_offen_beispiele :
    ({ erheblich := true } : Vertragswidrigkeit).wederVorhersehbarNochVermeidbar = .offen ∧
    ({ erheblich := true } : Vertragswidrigkeit).unvermeidbarAussergewoehnlich = .offen ∧
    ersatz { erheblich := true } = .ausschlussOffen ∧
    ersatz { erheblich := true, reisendenZuzurechnen := true } = .ausgeschlossen ∧
    ersatz { erheblich := true, dritterNichtBeteiligt := true, unvermeidbarAussergewoehnlich := .nein } = .ausschlussOffen ∧
    ersatz { erheblich := true, dritterNichtBeteiligt := true, wederVorhersehbarNochVermeidbar := .ja } = .ausgeschlossen ∧
    ersatz { erheblich := true, dritterNichtBeteiligt := true, wederVorhersehbarNochVermeidbar := .nein,
             unvermeidbarAussergewoehnlich := .nein } = .mitUrlaubsfreude ∧
    ersatz { erheblich := false, dritterNichtBeteiligt := true, wederVorhersehbarNochVermeidbar := .nein,
             unvermeidbarAussergewoehnlich := .nein } = .ohneUrlaubsfreude ∧
    ersatz { erheblich := true, wederVorhersehbarNochVermeidbar := .offen, unvermeidbarAussergewoehnlich := .nein }
      = .mitUrlaubsfreude ∧
    ersatz { erheblich := true, wederVorhersehbarNochVermeidbar := .nein, unvermeidbarAussergewoehnlich := .offen }
      = .ausschlussOffen ∧
    ersatz { erheblich := true, wederVorhersehbarNochVermeidbar := .offen, unvermeidbarAussergewoehnlich := .ja }
      = .ausgeschlossen ∧
    ersatz { erheblich := true, reisendenZuzurechnen := true, unvermeidbarAussergewoehnlich := .offen }
      = .ausgeschlossen := by
  decide

end AustrianLawLean.PRG.Gewaehrleistung

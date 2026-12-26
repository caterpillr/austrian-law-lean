import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.UGB.RechnungslegungBegriffe
import AustrianLawLean.AktG.Grundzuege

/-!
# Aufsichtsrat: Pflicht zur Bestellung und Zahl der Mitglieder (§§ 29 und 30 GmbHG)

Das Modul erfasst, wann eine GmbH einen Aufsichtsrat bestellen muss (§ 29 Abs 1 Z 1 bis 6), die Ausnahmen (Abs 2), den Durchschnitt der Arbeitnehmer (Abs 3), den Rhythmus der Feststellung (Abs 4), die Auskunft im Konzern (Abs 5), den Aufsichtsrat nach dem Gesellschaftsvertrag (Abs 6), die Zahl der Mitglieder (§ 30 Satz 1 und 2) und den Mindestanteil von Frauen und Männern nach § 86 Abs 7 bis 9 AktG, den § 30 Satz 3 sinngemäß anwendet. Die Schwellen sind auf den Cent und die Person gesichert; Z 1 wird mit `Gruendung.mindestStammkapital`, Z 6 mit `UGB.RechnungslegungBegriffe.oeffentlichesInteresse`, § 30 mit `AktG.Grundzuege.aufsichtsratGroesseOk` verbunden; die Widerspruchsfrist des § 86 Abs 9 AktG rechnet rückwärts über `Grundlagen.Fristende`.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 29 (`NOR40181337`), § 30 (`NOR40194115`).

Zitate:
* **§ 29 GmbHG:**
  * § 29 Abs 1 Satz 1: „Ein Aufsichtsrat muß bestellt werden, wenn“
  * § 29 Abs 1 Z 1: „das Stammkapital 70 000 Euro und die Anzahl der Gesellschafter fünfzig übersteigen, oder“
  * § 29 Abs 1 Z 2: „die Anzahl der Arbeitnehmer im Durchschnitt dreihundert übersteigt, oder“
  * § 29 Abs 1 Z 3: „die Gesellschaft Aktiengesellschaften, aufsichtsratspflichtige Gesellschaften mit beschränkter Haftung oder Gesellschaften mit beschränkter Haftung im Sinn des Abs. 2 Z 1 einheitlich leitet (§ 15 Abs. 1 Aktiengesetz 1965) oder auf Grund einer unmittelbaren Beteiligung von mehr als 50 Prozent beherrscht und in beiden Fällen die Anzahl der Arbeitnehmer jener Gesellschaft und dieser Gesellschaften zusammen im Durchschnitt dreihundert übersteigt, oder“
  * § 29 Abs 1 Z 4: „die Gesellschaft persönlich haftender Gesellschafter einer Kommanditgesellschaft ist und die Anzahl der Arbeitnehmer in ihrem Unternehmen und im Unternehmen der Kommanditgesellschaft im Durchschnitt zusammen dreihundert übersteigt, oder“
  * § 29 Abs 1 Z 5 Satz 1: „aufgrund des VIII.“
  * § 29 Abs 1 Z 5 Satz 2: „Teils des Arbeitsverfassungsgesetzes die Organe zur Vertretung der Arbeitnehmer einer aus einer grenzüberschreitenden Verschmelzung hervorgehenden Gesellschaft das Recht haben, einen Teil der Mitglieder des Aufsichtsrates zu wählen oder zu bestellen oder deren Bestellung zu empfehlen oder abzulehnen oder“
  * § 29 Abs 1 Z 6: „die Gesellschaft die Merkmale des § 189a Z 1 lit. a oder lit. d UGB hat.“
  * § 29 Abs 2 Satz 1: „Keine Pflicht zur Bestellung eines Aufsichtsrats besteht“
  * § 29 Abs 2 Z 1: „im Fall des Abs. 1 Z 2, wenn die Gesellschaft unter einheitlicher Leitung einer aufsichtsratspflichtigen Kapitalgesellschaft steht oder von einer solchen auf Grund einer unmittelbaren Beteiligung von mehr als 50 Prozent beherrscht wird und in beiden Fällen die Anzahl der Arbeitnehmer der Gesellschaft im Durchschnitt fünfhundert nicht übersteigt, oder“
  * § 29 Abs 2 Z 2: „im Fall des Abs. 1 Z 4, wenn neben der Gesellschaft eine natürliche Person, die von der Vertretung der Kommanditgesellschaft nicht ausgeschlossen ist, persönlich haftender Gesellschafter der Kommanditgesellschaft ist.“
  * § 29 Abs 3: „Der jeweilige Durchschnitt der Arbeitnehmeranzahl (Abs. 1 und 2) bestimmt sich nach den Arbeitnehmeranzahlen an den jeweiligen Monatsletzten innerhalb des vorangegangenen Kalenderjahrs.“
  * § 29 Abs 4 Satz 1: „Die Geschäftsführer haben in den Fällen des Abs. 1 Z 2 bis 4 nach Maßgabe der folgenden Bestimmungen jeweils zum 1. Jänner den Durchschnitt der Arbeitnehmeranzahl der im vorangegangenen Jahr beschäftigten Arbeitnehmer festzustellen.“
  * § 29 Abs 4 Satz 2: „Übersteigt die Durchschnittszahl dreihundert bzw. fünfhundert, so haben sie dies dem Gericht unverzüglich mitzuteilen; die nächste Feststellung der Arbeitnehmeranzahl ist jeweils drei Jahre nach dem im ersten Satz genannten Stichtag zum 1. Jänner durchzuführen.“
  * § 29 Abs 4 Satz 3: „Eine Änderung der Arbeitnehmeranzahl innerhalb der jeweiligen drei Jahre ist auf die Notwendigkeit des Vorhandenseins eines Aufsichtsrats ohne Einfluß.“
  * § 29 Abs 4 Satz 4: „Wird bei einer der Feststellungen ermittelt, daß die Durchschnittszahl dreihundert bzw. fünfhundert nicht übersteigt, so ist die nächste Feststellung jeweils zum 1. Jänner der folgenden Jahre bis zur Feststellung der Überschreitung der Zahlen dreihundert bzw. fünfhundert zu wiederholen.“
  * § 29 Abs 5: „Im Fall des Abs. 1 Z 3 haben die vertretungsbefugten Organe der dort genannten Gesellschaften den Geschäftsführern der Gesellschaft auf deren Verlangen die für die Feststellung (Abs. 4) erforderlichen Auskünfte rechtzeitig zu erteilen.“
  * § 29 Abs 6: „In anderen als in den im Abs. 1 genannten Fällen kann die Bestellung eines Aufsichtsrats im Gesellschaftsvertrag festgesetzt werden.“
* **§ 30 GmbHG:**
  * § 30 Satz 1: „Der Aufsichtsrat besteht aus drei Mitgliedern.“
  * § 30 Satz 2: „Es können auch mehr Mitglieder bestellt werden, soweit dies nicht einer Regelung der Mitgliederzahl im Gesellschaftsvertrag widerspricht.“
  * § 30 Satz 3: „§ 86 Abs. 7 bis 9 AktG ist sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 29 (5 Treffer), § 30 (0 Treffer); alle Treffer gelesen. Rechtsprechung zu § 86 Abs 7 bis 9 AktG nicht abgefragt. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 29, OGH **RS0121278** (`ECLI:AT:OGH0002:2006:RS0121278`, 9ObA130/05s; 2006-09-27): »Wird für eine GmbH ohne gesetzliche Verpflichtung ein Aufsichtsrat bestellt, sind dennoch die zwingenden gesetzlichen Bestimmungen zu beachten, zu denen auch § 110 ArbVG über die Entsendung von Arbeitnehmervertretern zählt.« (der zweite Satz erstreckt das auf ein anders bezeichnetes Gremium mit den Kernkompetenzen eines Aufsichtsrats, hier ‚Verwaltungsrat‘) Einordnung: Auch für einen Aufsichtsrat ohne gesetzliche Pflicht gelten die zwingenden Bestimmungen, darunter § 110 ArbVG (Entsendung von Arbeitnehmervertretern); stützt die Gleichstellung (Spannung zum fakultativen Aufsichtsrat, `gesetzlicheRegeln29`). § 110 ArbVG selbst ist nicht modelliert.
* § 29, OGH **RS0116170** (`ECLI:AT:OGH0002:2002:RS0116170`, 1Ob144/01k; 2002-02-26): »Der fakultative und der obligatorische Aufsichtsrat ist von Gesetz wegen insoweit gleichgestellt, als die einmal bestellten Mitglieder eines fakultativen Aufsichtsrats im gleichen Umfang Pflichten und Rechte haben und von der Haftung betroffen sind wie die Mitglieder eines obligatorisch zu bestellenden Aufsichtsrats.« Einordnung: Fakultativer und obligatorischer Aufsichtsrat sind in Pflichten, Rechten und Haftung gleichgestellt; Lesart `Fakultativ29.gleichgestellt` (Spannung).
* § 29, OGH **RS0112165** (`ECLI:AT:OGH0002:1999:RS0112165`, 1Ob70/99x; 1999-06-29): »Wird von Mitgliedern einer Vorgründungsgesellschaft für die später zu gründende Gesellschaft mbH ein gegenseitiger Vertrag geschlossen, soll die Gesellschaft mit beschränkter Haftung - wie hier - damit auch Pflichten übernehmen, so bedarf es dazu einer ausdrücklichen vertraglichen Übernahme der Pflichten durch die Gesellschaft mit beschränkter Haftung.« Einordnung: Übernahme von Pflichten aus einem Vertrag der Vorgründungsgesellschaft; betrifft nicht die Pflicht zum Aufsichtsrat, nicht modelliert.
* § 29, OGH **RS0087465** (`ECLI:AT:OGH0002:1975:RS0087465`, 8Ob253/75; 1975-12-10): »Die im Gesellschaftsvertrag einer GmbH (mit durchschnittlich mehr als dreihundert Arbeitnehmern) enthaltene Bestimmung, wonach ein Aufsichtsrat bestellt werden kann, wenn die Gesellschafter die Bestellung eines solchen einstimmig beschließen, verstößt nicht gegen § 29 Abs 1 Z 2 GmbHG. Die Beschlüsse der Untergerichte, die die Eintragung der Änderung des Gesellschaftsvertrages unter Hinweis auf diese Gesetzesbestimmung ablehnten, sind offenbar gesetzwidrig, weil sie die Gesellschafter hindern, von der ihnen durch das GmbHG eingeräumten Vertragsfreiheit, die in Ansehung der vorliegenden Regelung insbesondere in den §§ 29 Abs 6, 30 und 32 leg cit ausdrücklich verankert ist, Gebrauch zu machen.« Einordnung: Eine Vertragsbestimmung, nach der ein Aufsichtsrat bei einstimmigem Beschluss bestellt werden kann, verstößt nicht gegen Abs 1 Z 2 (Entscheidung von 1975, ältere Fassung); das Modell entscheidet über die Gültigkeit solcher Klauseln nicht (`vertraglicherAufsichtsrat29` regelt bei bestehender Pflicht nichts).
* § 29, OGH **RS0059863** (`ECLI:AT:OGH0002:1938:RS0059863`, 3Ob459/38 (3Ob460/38); 1938-09-27): »Die Bestimmungen der §§ 32 und 33 sind nur dann anzuwenden, wenn nach dem § 29 ein Aufsichtsrat bestellt werden muß. In allen anderen Fällen richtet sich der Umfang des Wirkungskreises des Aufsichtsorganes nach dem zwischen der Gesellschaft und den zur Aufsicht bestellten Personen getroffenen Übereinkommen (entgegengesetzt ACI 3036 und 3108).« Einordnung: Die §§ 32 und 33 gelten nur für den Pflichtaufsichtsrat, sonst richtet sich der Wirkungskreis nach dem Übereinkommen (Entscheidung von 1938); Lesart `Fakultativ29.nachUebereinkommen` (Spannung).

## Spannungen

### Gelten für einen Aufsichtsrat ohne gesetzliche Pflicht die gesetzlichen Regeln?
**Art:** Gerichte

**Wortlaut:** § 29 Abs 6 GmbHG: „In anderen als in den im Abs. 1 genannten Fällen kann die Bestellung eines Aufsichtsrats im Gesellschaftsvertrag festgesetzt werden.“ (`NOR40181337`)

**Rechtsprechung:** OGH RS0059863, Entscheidung von 1938: »Die Bestimmungen der §§ 32 und 33 sind nur dann anzuwenden, wenn nach dem § 29 ein Aufsichtsrat bestellt werden muß.« OGH RS0116170, Entscheidung von 2002: »Der fakultative und der obligatorische Aufsichtsrat ist von Gesetz wegen insoweit gleichgestellt, als die einmal bestellten Mitglieder eines fakultativen Aufsichtsrats im gleichen Umfang Pflichten und Rechte haben und von der Haftung betroffen sind wie die Mitglieder eines obligatorisch zu bestellenden Aufsichtsrats.«

**Modell:** Die Lesart ist Eingabe (`Fakultativ29`); `gesetzlicheRegelnNach29` rechnet jede, `gesetzlicheRegeln29` beide zusammen: Beim Pflichtaufsichtsrat `besteht` nach beiden, beim fakultativen `offen` (`fakultativ29_lesarten`). RS0059863 betrifft nur §§ 32 und 33; dass die ältere Lesart alle gesetzlichen Regeln über den Aufsichtsrat erfasst, ist eine Analogie des Modells (für §§ 32 und 33 selbst: `Aufsichtsrat30k.anwendbarNach3233`). RS0121278 (2006) stützt die jüngere Lesart für § 110 ArbVG.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Durchschnitt (§ 29 Abs 3):** Der Text sagt nicht, ob der Durchschnitt gerundet wird; das Modell rechnet ohne Rundung (Summe der zwölf Monatsletzten größer als zwölfmal die Schwelle, `z2_grenze29`).
* **Mehrere Töchter mit offener Wertung (§ 29 Abs 1 Z 3):** Ist offen, ob eine Gesellschaft geleitet wird, rechnet `z3_29` mit den sicher erfassten (`ja`) und den möglicherweise erfassten Gesellschaften (`nein` nur, wenn auch dann die Zahl nicht übersteigt).
* **‚dreihundert bzw. fünfhundert‘ (§ 29 Abs 4):** Welche Zahl für die Feststellung maßgeblich ist, hängt vom Grund und der Ausnahme ab; das Modell nimmt je Stichtag ‚übersteigt‘ als Eingabe (`feststellung29_beispiele`).
* **Erste Feststellung (§ 29 Abs 4):** Ab wann der Rhythmus läuft, sagt der Text nicht; das erste Stichtagsjahr ist Eingabe, davor `none`.
* **Drei Mitglieder gegen eine Regelung, die mehr verlangt (§ 30 Satz 1 und 2):** Satz 2 regelt nur ‚mehr Mitglieder‘; ob der Vertrag eine höhere Mindestzahl festsetzen kann, sagt der Text nicht (`mitgliederzahl30` gibt `offen`).
* **Ausnahme und Abs 6 (§ 29 Abs 2 und 6):** Ob eine Gesellschaft, für die eine Ausnahme nach Abs 2 greift, ein ‚anderer Fall‘ im Sinn des Abs 6 ist, sagt der Text nicht; das Modell behandelt sie wie eine Gesellschaft ohne Grund (`vertraglicherAufsichtsrat29`).
* **‚sinngemäß‘ (§ 30 Satz 3):** § 86 Abs 7 AktG gilt für ‚nicht börsenotierte Gesellschaften‘; eine GmbH ist nie börsenotiert, darum rechnet das Modell nur die Merkmale der Arbeitnehmerzahl, der sechs Kapitalvertreter und der Belegschaft. Wahl ‚durch die Hauptversammlung‘ (Abs 8) ist sinngemäß die Wahl durch die Gesellschafter.
* **Rückwärtsfrist (§ 86 Abs 9 AktG):** ‚spätestens sechs Wochen vor einer Wahl‘ ist eine zurückberechnete Frist; fällt ihr Ende auf einen freien Tag, ist offen, ob der vorangehende Werktag gilt (`widerspruch30_feiertag`).

## Befunde

Das Modul `Aufsichtsrat29` bildet §§ 29 und 30 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Z 1 (`z1_grenze29`, `z1_nie_beim_mindestkapital29`):** 70 000 Euro genügen nicht, 70 000,01 Euro mit 51 Gesellschaftern schon; mit dem Mindeststammkapital des § 6 Abs 1 begründet Z 1 für jede Zahl von Gesellschaftern nie eine Pflicht.
* **Durchschnitt (`z2_grenze29`):** Zwölfmal 300 übersteigt nicht, einmal 301 und elfmal 300 schon; ebenso bei fünfhundert.
* **Konzern und KG (`beherrscht_grenze29`, `z3_beispiele29`, `z4_beispiele29`, `pflicht29_konzern`, `pflicht29_kg`):** Genau 50 Prozent beherrschen nicht, ein Cent mehr schon; Gesellschaften anderer Art zählen nicht; ohne erfasste Gesellschaft gilt Z 3 nicht. Die Ausnahme nach Abs 2 Z 2 greift nur bei einer vertretungsbefugten natürlichen Person.
* **Pflicht (`pflicht29_beispiele`, `befreiungZ1_beispiele29`):** Alle vier Ausgänge kommen vor; die Ausnahme nach Abs 2 Z 1 hilft bis zu durchschnittlich 500 Arbeitnehmern.
* **Z 6 und UGB (`z6_ist_oeffentliches_interesse29`, `z6_nicht_lit_b29`):** Z 6 ist für alle Eingaben ein Teil des Unternehmens von öffentlichem Interesse nach § 189a Z 1 UGB; Kreditinstitute (lit b) und Versicherungen (lit c) fallen nicht unter Z 6.
* **Feststellung (`feststellung29_beispiele`, `drei_jahre_ohne_einfluss29`):** Nach einer Überschreitung ist die nächste Feststellung drei Jahre später; ob die Zahl dazwischen übersteigt, ändert die Pflicht nicht.
* **Zahl der Mitglieder und AktG (`mitgliederzahl30_grenze`, `mitgliederzahl30_wie_aktg`, `mitgliederzahl30_ohne_hoechstzahl`):** Von drei bis zwanzig stimmen § 30 und `AktG.Grundzuege.aufsichtsratGroesseOk` für alle Zahlen überein; § 30 kennt keine Höchstzahl (21 Mitglieder: GmbH zulässig, AG nicht).
* **Mindestanteil (`mindestanteil30_rundung`, `quote30_anwendbar_grenze`, `quote30_beispiele`, `widerspruch30_feiertag`, `nichtig30_beispiele`):** 30 Prozent, bei einer Dezimalstelle ab fünf aufgerundet (4,5 wird 5, 4,2 wird 4); ab sechs Kapitalvertretern; Gesamterfüllung und getrennte Erfüllung gehen an Beispielen auseinander; Widerspruchsfrist bis zum Feiertag 8. 12. 2026 bei einer Wahl am 19. 1. 2027 `offen`.

**Annahmen:**

* Kodierung: Pflicht gegeben = `besteht`, durch Abs 2 ausgeschlossen = `ausgeschlossen`, ohne Grund ‚nicht geregelt‘ (kein Umkehrschluss); Nichtigkeit nach § 86 Abs 8 AktG = `besteht`.
* Beträge in Cent; Arbeitnehmer je Monatsletzten des vorangegangenen Kalenderjahrs, genau zwölf Werte, sonst `none`. Wer Arbeitnehmer ist, sagt der Aufrufer.
* Einheitliche Leitung (§ 15 Abs 1 AktG), ‚dauernd mehr als 1 000 Arbeitnehmer‘ und der Anteil der Belegschaft sind Wertungen; die Beherrschung rechnet aus unmittelbarem Anteil und Kapital. Ob eine Gesellschaft aufsichtsratspflichtig ist und ob Abs 1 Z 5 (VIII. Teil ArbVG) zutrifft, ist Tatsache der Eingabe.
* § 86 Abs 7 bis 9 AktG (`NOR40277158`) ist sinngemäß gerechnet: Mindestanteil, Anwendung, Gesamterfüllung oder getrennte Erfüllung, Frist des Widerspruchs (42 Tage, `Fristfunktion.rueckwaerts`), Verzicht und Aufrechterhalten des Widerspruchs (Abs 9 Satz 3, je eine Wertung; `verzicht30_widerspruch`), Nichtigkeit. Der Widerspruch steht für die Mehrheit einer Seite.

## Mutationstest

`python3 tools/mutiere.py` (Lauf am 19. Dezember 2026, `-j 1`, ohne die Muster `musterMonate29`, `musterNichtOeffentlich29`, `musterGesellschaft29`, `musterTochter29`, `musterKomplementaerin29`, `musterUebersteigt29` und `musterUebersteigtLaenger29`, Verzeichnis `~/scratch/mut/gmbhg/Aufsichtsrat29`): 194 Mutanten, 174 gültig, 166 getötet, 8 überlebt, 20 ungültig (Fehler in einer Definition). Ein erster Lauf ließ drei weitere Mutanten überleben (`beherrscht29` mit einem Cent Kapital, `feststellungFaellig29` im Jahr der ersten Feststellung, `erfuellt30` mit genau dem Mindestanteil an Männern); sie werden jetzt von `beherrscht_grenze29`, `feststellung29_beispiele` und `quote30_beispiele` getötet.

* **Überlebende (8), alle gleichwertig:** In `erfasst29`, `befreiungZ1_29`, `pflicht29`, `getrennt30` und `wahlNichtig30` sind die Argumente von `Wertung.und` bzw. `Wertung.oder` vertauscht; beide sind kommutativ (`Grundlagen.Wertung`). In `pflicht29` sind die Monatsletzten der Gesellschaft und der KG beim Aufruf von `z4_29` vertauscht; `z4_29` prüft beide Listen gleich und addiert die Summen. In `feststellungFaellig29` und `massgeblicheFeststellung29` ist der Vorrat an Feststellungsjahren um eins größer; die Jahre steigen streng, die zusätzlichen liegen nach dem gefragten Jahr und ändern weder die Suche noch die Auswahl.
* **Satz ohne brechenden Mutanten (1 von 24):** `z6_ist_oeffentliches_interesse29` ist ein Allsatz mit einer Annahme über `z6_29`; die Mutanten von `z6_29` tötet `z6_nicht_lit_b29`.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** drei Handmutanten (Kopien unter `~/scratch/gmbhg/tmp-aufsichtsrat29/hand`), alle getötet: `durchschnittUebersteigt29` (immer Schwelle dreihundert; `z2_grenze29`), `feststellungsjahre29` (Feststellung in jedem Jahr; `feststellung29_beispiele`, `drei_jahre_ohne_einfluss29`), `uebersteigtNachFeststellung29` (Zahl des laufenden Jahres statt der maßgeblichen Feststellung; `drei_jahre_ohne_einfluss29`).
* **Definitionen ohne Killer:** keine.
* **Nachlauf nach dem Review (19. Dezember 2026, `-j 2`, `--def getrennt30`, Verzeichnis `~/scratch/mut/gmbhg/p2review`):** 8 Mutanten, 7 gültig, 5 getötet, 2 überlebt, 1 ungültig. Beide Überlebenden vertauschen die Argumente von `Wertung.oder` (kommutativ).

## Nicht modelliert

Nicht abgebildet sind § 110 ArbVG (Entsendung der Arbeitnehmervertreter, RS0121278) und der VIII. Teil des ArbVG (Abs 1 Z 5 nur als Tatsache), § 15 AktG (einheitliche Leitung nur als Wertung), die Gültigkeit von Vertragsklauseln über den Aufsichtsrat (RS0087465), die Vorgründungsgesellschaft (RS0112165), die Folge einer aus anderen Gründen für nichtig erklärten Wahl (§ 86 Abs 8 Satz 2 AktG), die Fristen ‚unverzüglich‘ (Abs 4 Satz 2) und ‚rechtzeitig‘ (Abs 5).

Alle Stellen der §§ 29 und 30 sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30 GmbHG mit § 86 Abs 7 bis 9 AktG, OGH RS0059863, RS0116170, RS0121278 | `z1_nie_beim_mindestkapital29`, `z2_grenze29`, `pflicht29_beispiele`, `z6_ist_oeffentliches_interesse29`, `drei_jahre_ohne_einfluss29`, `mitgliederzahl30_wie_aktg`, `mindestanteil30_rundung`, `widerspruch30_feiertag`

namespace AustrianLawLean.GmbHG.Aufsichtsrat29

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.UGB.RechnungslegungBegriffe (OeffentlichesInteresse)

/-! ## Durchschnitt der Arbeitnehmer (§ 29 Abs 3) -/

/-- **§ 29 Abs 3:** Der Durchschnitt der Arbeitnehmeranzahl bestimmt sich nach den Arbeitnehmeranzahlen an den Monatsletzten des vorangegangenen Kalenderjahrs. Die Funktion gibt die Summe der zwölf Monatsletzten; eine Liste mit mehr oder weniger als zwölf Werten ist unmöglich (`none`).
    * @key p29/abs3 -/
def monatssumme29 (monatsletzte : List Nat) : Option Nat :=
  if monatsletzte.length = 12 then some (monatsletzte.foldl (· + ·) 0) else none

/-- Übersteigt der Durchschnitt aus einer Summe von zwölf Monatsletzten die Schwelle? Genau dann, wenn die Summe zwölfmal die Schwelle übersteigt (ohne Rundung des Durchschnitts). -/
def uebersteigt29 (summe schwelle : Nat) : Bool := decide (12 * schwelle < summe)

/-- **§ 29 Abs 3 mit Abs 1 Z 2:** Übersteigt der Durchschnitt der Monatsletzten die Schwelle? `none` wie bei `monatssumme29`.
    * @key p29/abs3 -/
def durchschnittUebersteigt29 (monatsletzte : List Nat) (schwelle : Nat) : Option Bool :=
  (monatssumme29 monatsletzte).map (uebersteigt29 · schwelle)

/-! ## Die Gründe des Abs 1 -/

/-- Die Schwelle des Stammkapitals nach Abs 1 Z 1: 70 000 Euro in Cent. -/
def stammkapitalSchwelle29 : Nat := 7000000

/-- **§ 29 Abs 1 Z 1:** Das Stammkapital übersteigt 70 000 Euro und die Zahl der Gesellschafter fünfzig (beides). Beträge in Cent.
    * @key p29/abs1/z1 -/
def z1_29 (stammkapital gesellschafter : Nat) : Bool :=
  decide (stammkapitalSchwelle29 < stammkapital) && decide (50 < gesellschafter)

/-- **§ 29 Abs 1 Z 2:** Die Zahl der Arbeitnehmer übersteigt im Durchschnitt dreihundert.
    * @key p29/abs1/z2 -/
def z2_29 (monatsletzte : List Nat) : Option Bool := durchschnittUebersteigt29 monatsletzte 300

/-- **Beherrschung auf Grund einer unmittelbaren Beteiligung von mehr als 50 Prozent (Abs 1 Z 3, Abs 2 Z 1):** Anteil und Kapital in Cent; genau die Hälfte genügt nicht. Ohne Kapital oder mit einem Anteil über dem Kapital unmöglich (`none`).
    * @key p29/abs1/z3 -/
def beherrscht29 (anteil kapital : Nat) : Option Bool :=
  if kapital = 0 ∨ kapital < anteil then none else some (decide (kapital < 2 * anteil))

/-- Die Art einer Gesellschaft, die die Gesellschaft nach Abs 1 Z 3 leitet oder beherrscht. -/
inductive Art29 where
  | aktiengesellschaft
  | aufsichtsratspflichtigeGmbH
  /-- Eine GmbH, die nach Abs 2 Z 1 trotz Abs 1 Z 2 keinen Aufsichtsrat braucht. -/
  | gmbhNachAbs2Z1
  | andere
  deriving DecidableEq, Repr

/-- Ist die Art in Abs 1 Z 3 genannt? -/
def Art29.genannt : Art29 → Bool
  | .andere => false
  | _ => true

/-- Eine Gesellschaft, die die Gesellschaft leitet oder an der sie beteiligt ist (Abs 1 Z 3). -/
structure Tochter29 where
  art : Art29
  /-- Wird sie einheitlich geleitet (§ 15 Abs 1 AktG)? Wertung des Aufrufers. -/
  einheitlichGeleitet : Wertung
  /-- Unmittelbare Beteiligung der Gesellschaft, in Cent. -/
  anteil : Nat
  /-- Kapital der Tochter, in Cent. -/
  kapital : Nat
  monatsletzte : List Nat
  deriving DecidableEq, Repr

/-- **§ 29 Abs 1 Z 3 (erfasste Gesellschaft):** Eine Gesellschaft der genannten Art, die die Gesellschaft einheitlich leitet oder auf Grund einer unmittelbaren Beteiligung von mehr als 50 Prozent beherrscht. `none` wie bei `beherrscht29`.
    * @key p29/abs1/z3 -/
def erfasst29 (t : Tochter29) : Option Wertung :=
  (beherrscht29 t.anteil t.kapital).map fun b =>
    Wertung.und (Wertung.ofBool t.art.genannt) (Wertung.oder t.einheitlichGeleitet (Wertung.ofBool b))

/-- **§ 29 Abs 1 Z 3:** Leitet oder beherrscht die Gesellschaft mindestens eine erfasste Gesellschaft und übersteigen die Arbeitnehmer der Gesellschaft und dieser Gesellschaften zusammen im Durchschnitt dreihundert? `ja`, wenn das schon mit den sicher erfassten Gesellschaften gilt; `nein`, wenn keine Gesellschaft erfasst sein kann oder auch mit allen möglicherweise erfassten die Zahl nicht übersteigt; sonst `offen`. `none` bei unmöglichen Eingaben einer Gesellschaft.
    * @key p29/abs1/z3 -/
def z3_29 (eigene : List Nat) (toechter : List Tochter29) : Option Wertung := do
  let s ← monatssumme29 eigene
  let ts ← toechter.mapM fun t => do
    let e ← erfasst29 t
    let m ← monatssumme29 t.monatsletzte
    pure (e, m)
  let sicher := (ts.filter (·.1 = .ja)).foldl (fun a p => a + p.2) s
  let moeglich := (ts.filter (·.1 ≠ .nein)).foldl (fun a p => a + p.2) s
  if ts.any (·.1 = .ja) && uebersteigt29 sicher 300 then pure .ja
  else if !ts.any (·.1 ≠ .nein) || !uebersteigt29 moeglich 300 then pure .nein
  else pure .offen

/-- **§ 29 Abs 1 Z 4:** Die Gesellschaft ist persönlich haftende Gesellschafterin einer Kommanditgesellschaft, und die Arbeitnehmer in ihrem Unternehmen und dem der Kommanditgesellschaft übersteigen zusammen im Durchschnitt dreihundert. Ohne Komplementärstellung `false` (die Zahlen sind dann gleichgültig).
    * @key p29/abs1/z4 -/
def z4_29 (komplementaer : Bool) (eigene kg : List Nat) : Option Bool :=
  if !komplementaer then some false
  else do
    let a ← monatssumme29 eigene
    let b ← monatssumme29 kg
    pure (uebersteigt29 (a + b) 300)

/-- **§ 29 Abs 1 Z 6:** Die Gesellschaft hat die Merkmale des § 189a Z 1 lit a (Wertpapiere an einem geregelten Markt) oder lit d UGB (durch Bundesgesetz unter Verweis bezeichnet). Die Tatsachen nimmt der Eingabetyp von `UGB.RechnungslegungBegriffe`; lit b und c zählen hier nicht.
    * @key p29/abs1/z6 -/
def z6_29 (o : OeffentlichesInteresse) : Bool := o.geregelterMarkt || o.gesetzlichBezeichnet

/-! ## Die Ausnahmen des Abs 2 -/

/-- **§ 29 Abs 2 Satz 1 und Z 1:** Keine Pflicht nach Abs 1 Z 2, wenn die Gesellschaft unter einheitlicher Leitung einer aufsichtsratspflichtigen Kapitalgesellschaft steht oder von ihr auf Grund einer unmittelbaren Beteiligung von mehr als 50 Prozent beherrscht wird und ihre Arbeitnehmer im Durchschnitt fünfhundert nicht übersteigen. Anteil der Mutter und Stammkapital in Cent; `none` wie bei `beherrscht29` und `monatssumme29`.
    * @key p29/abs2/satz1 p29/abs2/z1 -/
def befreiungZ1_29 (mutterAufsichtsratspflichtig : Bool) (vonMutterGeleitet : Wertung) (anteilDerMutter stammkapital : Nat)
    (monatsletzte : List Nat) : Option Wertung := do
  let b ← beherrscht29 anteilDerMutter stammkapital
  let s ← monatssumme29 monatsletzte
  pure (Wertung.und (Wertung.ofBool (mutterAufsichtsratspflichtig && !uebersteigt29 s 500))
    (Wertung.oder vonMutterGeleitet (Wertung.ofBool b)))

/-- **§ 29 Abs 2 Satz 1 und Z 2:** Keine Pflicht nach Abs 1 Z 4, wenn neben der Gesellschaft eine natürliche Person persönlich haftende Gesellschafterin der Kommanditgesellschaft ist, die von der Vertretung nicht ausgeschlossen ist.
    * @key p29/abs2/satz1 p29/abs2/z2 -/
def befreiungZ2_29 (natuerlichePersonKomplementaer vonVertretungAusgeschlossen : Bool) : Bool :=
  natuerlichePersonKomplementaer && !vonVertretungAusgeschlossen

/-! ## Die Pflicht zur Bestellung -/

/-- Die Tatsachen einer Gesellschaft zu § 29 Abs 1 und 2. Beträge in Cent, Arbeitnehmer je Monatsletzten des vorangegangenen Kalenderjahrs. -/
structure Gesellschaft29 where
  stammkapital : Nat
  gesellschafter : Nat
  monatsletzte : List Nat
  toechter : List Tochter29
  komplementaerEinerKG : Bool
  monatsletzteDerKG : List Nat
  /-- Haben die Organe der Arbeitnehmer nach dem VIII. Teil des ArbVG das Recht nach Abs 1 Z 5? Tatsache des Aufrufers. -/
  arbeitnehmerRechtNachArbVG : Bool
  oeffentlich : OeffentlichesInteresse
  mutterAufsichtsratspflichtig : Bool
  vonMutterGeleitet : Wertung
  anteilDerMutter : Nat
  natuerlichePersonKomplementaer : Bool
  diesePersonVonVertretungAusgeschlossen : Bool
  deriving DecidableEq, Repr

/-- **§ 29 Abs 1 und 2:** Muss ein Aufsichtsrat bestellt werden? `besteht`, wenn ein Grund nach Abs 1 Z 1 bis 6 vorliegt und für Z 2 und Z 4 keine Ausnahme nach Abs 2 greift; `ausgeschlossen`, wenn nur Z 2 oder Z 4 vorläge und die Ausnahme greift (‚Keine Pflicht … besteht‘); ‚nicht geregelt‘, wenn kein Grund vorliegt (Abs 6); `offen`, wenn eine Wertung (Leitung, Beherrschung der Töchter) offen ist und es darauf ankommt. Abs 1 Z 5 (VIII. Teil ArbVG, grenzüberschreitende Verschmelzung) ist eine Tatsache der Eingabe. `none` bei unmöglichen Eingaben.
    * @key p29/abs1/satz1 p29/abs1/z5/satz1 p29/abs1/z5/satz2 p29/abs2/satz1 -/
def pflicht29 (g : Gesellschaft29) : Option Ausgang := do
  let z2 ← z2_29 g.monatsletzte
  let z3 ← z3_29 g.monatsletzte g.toechter
  let z4 ← z4_29 g.komplementaerEinerKG g.monatsletzte g.monatsletzteDerKG
  let b1 ← befreiungZ1_29 g.mutterAufsichtsratspflichtig g.vonMutterGeleitet g.anteilDerMutter g.stammkapital g.monatsletzte
  let b2 := befreiungZ2_29 g.natuerlichePersonKomplementaer g.diesePersonVonVertretungAusgeschlossen
  let fest := z1_29 g.stammkapital g.gesellschafter || (z4 && !b2) || g.arbeitnehmerRechtNachArbVG || z6_29 g.oeffentlich
  let grund := Wertung.oder (Wertung.ofBool fest) (Wertung.oder (Wertung.und (Wertung.ofBool z2) (Wertung.nicht b1)) z3)
  pure (match grund with
    | .ja => .besteht
    | .offen => .offen
    | .nein => if z2 || z4 then .ausgeschlossen else .nichtGeregelt)

/-! ## Feststellung der Arbeitnehmeranzahl (§ 29 Abs 4) -/

/-- **§ 29 Abs 4 Satz 2 und 4:** Das Jahr der nächsten Feststellung (jeweils zum 1. Jänner): drei Jahre nach dem Stichtag, wenn die Durchschnittszahl übersteigt; sonst im folgenden Jahr. `uebersteigt` sagt je Stichtagsjahr, ob die Durchschnittszahl dreihundert bzw. fünfhundert übersteigt.
    * @key p29/abs4/satz2 p29/abs4/satz4 -/
def naechsteFeststellung29 (uebersteigt : Nat → Bool) (jahr : Nat) : Nat :=
  if uebersteigt jahr then jahr + 3 else jahr + 1

/-- Die ersten `n` Feststellungsjahre ab dem Jahr `jahr`. -/
def feststellungsjahre29 (uebersteigt : Nat → Bool) : Nat → Nat → List Nat
  | 0, _ => []
  | n + 1, jahr => jahr :: feststellungsjahre29 uebersteigt n (naechsteFeststellung29 uebersteigt jahr)

/-- **§ 29 Abs 4 Satz 1:** Ist zum 1. Jänner des Jahres eine Feststellung durchzuführen? Nur in den Fällen des Abs 1 Z 2 bis 4 (sonst ‚nicht geregelt‘). Ab der ersten Feststellung `besteht` in jedem Feststellungsjahr, dazwischen ‚nicht geregelt‘. Vor der ersten Feststellung `none`.
    * @key p29/abs4/satz1 -/
def feststellungFaellig29 (fallZ2bisZ4 : Bool) (erste : Nat) (uebersteigt : Nat → Bool) (jahr : Nat) : Option Ausgang :=
  if !fallZ2bisZ4 then some .nichtGeregelt
  else if jahr < erste then none
  else some (if (feststellungsjahre29 uebersteigt (jahr + 1 - erste) erste).contains jahr then .besteht else .nichtGeregelt)

/-- Die für das Jahr maßgebliche Feststellung: die letzte Feststellung bis zu diesem Jahr. Vor der ersten `none`. -/
def massgeblicheFeststellung29 (erste : Nat) (uebersteigt : Nat → Bool) (jahr : Nat) : Option Nat :=
  if jahr < erste then none
  else ((feststellungsjahre29 uebersteigt (jahr + 1 - erste) erste).filter (· ≤ jahr)).getLast?

/-- **§ 29 Abs 4 Satz 3:** Übersteigt die Zahl nach der maßgeblichen Feststellung? Eine Änderung innerhalb der drei Jahre nach einer Überschreitung ist ohne Einfluss, weil in diesen Jahren keine Feststellung stattfindet. `none` vor der ersten Feststellung.
    * @key p29/abs4/satz3 -/
def uebersteigtNachFeststellung29 (erste : Nat) (uebersteigt : Nat → Bool) (jahr : Nat) : Option Bool :=
  (massgeblicheFeststellung29 erste uebersteigt jahr).map uebersteigt

/-- **§ 29 Abs 4 Satz 2:** Mitteilung an das Gericht, wenn die festgestellte Durchschnittszahl dreihundert bzw. fünfhundert übersteigt; sonst ‚nicht geregelt‘. ‚unverzüglich‘ ist nicht gerechnet.
    * @key p29/abs4/satz2 -/
def mitteilungspflicht29 (festgestellt uebersteigt : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (festgestellt && uebersteigt))

/-- **§ 29 Abs 5:** Im Fall des Abs 1 Z 3 haben die vertretungsbefugten Organe der dort genannten Gesellschaften den Geschäftsführern auf Verlangen die Auskünfte für die Feststellung zu erteilen. ‚rechtzeitig‘ ist nicht gerechnet.
    * @key p29/abs5 -/
def auskunftspflicht29 (fallZ3 : Bool) (art : Art29) (verlangt : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (fallZ3 && art.genannt && verlangt))

/-- **§ 29 Abs 6:** In anderen als den Fällen des Abs 1 kann die Bestellung eines Aufsichtsrats im Gesellschaftsvertrag festgesetzt werden: `besteht`, wenn der Vertrag sie festsetzt und keine Pflicht nach Abs 1 besteht; ist die Pflicht `offen`, bleibt es `offen`; besteht die Pflicht, regelt Abs 6 nichts.
    * @key p29/abs6 -/
def vertraglicherAufsichtsrat29 (pflicht : Ausgang) (imVertragFestgesetzt : Bool) : Ausgang :=
  if !imVertragFestgesetzt then .nichtGeregelt
  else match pflicht with
    | .besteht => .nichtGeregelt
    | .offen => .offen
    | _ => .besteht

/-- Zwei Lesarten für einen Aufsichtsrat ohne gesetzliche Pflicht (siehe die Spannung im Kopf). -/
inductive Fakultativ29 where
  /-- Nach OGH 1938 (RS0059863): Der Rechtssatz betrifft nur §§ 32 und 33 (und den Wirkungskreis); dass ohne Pflicht auch die übrigen gesetzlichen Regeln über den Aufsichtsrat nicht gelten, ist eine Ausweitung des Modells (Analogie), nicht der Inhalt des Rechtssatzes. Für §§ 32 und 33 selbst rechnet `Aufsichtsrat30k.anwendbarNach3233`. -/
  | nachUebereinkommen
  /-- OGH 2002 (RS0116170): Pflichten, Rechte und Haftung wie beim obligatorischen Aufsichtsrat. -/
  | gleichgestellt
  deriving DecidableEq, Repr

/-- **§ 29 Abs 6 und Rechtsprechung:** Gelten die gesetzlichen Regeln über den Aufsichtsrat für einen bestellten Aufsichtsrat? Beim Pflichtaufsichtsrat `besteht`; beim fakultativen nach der Lesart; ohne Bestellung ‚nicht geregelt‘. Die Lesart `nachUebereinkommen` überträgt RS0059863 (zu §§ 32 und 33) per Analogie auf alle gesetzlichen Regeln über den Aufsichtsrat; die Lesart `gleichgestellt` folgt RS0116170, das ‚Pflichten und Rechte‘ und die Haftung allgemein nennt.
    * @key p29/abs6 -/
def gesetzlicheRegelnNach29 (l : Fakultativ29) (pflicht : Ausgang) (bestellt : Bool) : Ausgang :=
  if !bestellt then .nichtGeregelt
  else match pflicht with
    | .besteht => .besteht
    | .offen => .offen
    | _ => if l = .gleichgestellt then .besteht else .nichtGeregelt

/-- Beide Lesarten zusammen: gleich, so das Ergebnis; verschieden, so `offen`. -/
def gesetzlicheRegeln29 (pflicht : Ausgang) (bestellt : Bool) : Ausgang :=
  let a := gesetzlicheRegelnNach29 .nachUebereinkommen pflicht bestellt
  let b := gesetzlicheRegelnNach29 .gleichgestellt pflicht bestellt
  if a = b then a else .offen

/-! ## Zahl der Mitglieder (§ 30 Satz 1 und 2) -/

/-- **§ 30 Satz 1 und 2:** Ist eine Zahl von Mitgliedern zulässig? Weniger als drei `ausgeschlossen`; drei `besteht`; mehr als drei `besteht`, soweit es nicht einer Regelung der Mitgliederzahl im Gesellschaftsvertrag widerspricht (sonst `ausgeschlossen`). `vertragErlaubt` ist `none` ohne Regelung, sonst ob die Zahl ihr entspricht. Drei Mitglieder gegen eine Regelung, die mehr verlangt, sind `offen` (Wortlautfrage im Kopf).
    * @key p30/t1/satz1 p30/t1/satz2 -/
def mitgliederzahl30 (anzahl : Nat) (vertragErlaubt : Option Bool) : Ausgang :=
  if anzahl < 3 then .ausgeschlossen
  else if anzahl = 3 then (if vertragErlaubt = some false then .offen else .besteht)
  else if vertragErlaubt = some false then .ausgeschlossen else .besteht

/-! ## Mindestanteil von Frauen und Männern (§ 30 Satz 3 mit § 86 Abs 7 bis 9 AktG) -/

/-- **§ 30 Satz 3 mit § 86 Abs 7 AktG (Anwendung):** In einer Gesellschaft mit dauernd mehr als 1 000 Arbeitnehmern, wenn der Aufsichtsrat aus mindestens sechs Kapitalvertretern und die Belegschaft zu mindestens 20 Prozent aus Arbeitnehmerinnen bzw. Arbeitnehmern besteht. Die GmbH ist nie börsenotiert; ‚dauernd‘ und der Anteil der Belegschaft sind Wertungen.
    * @key p30/t1/satz3 -/
def quoteAnwendbar30 (dauerndMehrAls1000 : Wertung) (kapitalvertreter : Nat) (belegschaftJe20Prozent : Wertung) : Wertung :=
  Wertung.und dauerndMehrAls1000 (Wertung.und (Wertung.ofBool (decide (6 ≤ kapitalvertreter))) belegschaftJe20Prozent)

/-- **§ 30 Satz 3 mit § 86 Abs 7 Satz 2 AktG:** Mindestanteil von 30 Prozent, auf volle Personen gerundet; aufgerundet bei einer Dezimalstelle von zumindest fünf.
    * @key p30/t1/satz3 -/
def mindestanteil30 (mitglieder : Nat) : Nat := (3 * mitglieder + 5) / 10

/-- Eine Besetzung: Zahl der Mitglieder, davon Frauen und Männer. -/
structure Besetzung30 where
  mitglieder : Nat
  frauen : Nat
  maenner : Nat
  deriving DecidableEq, Repr

/-- Zwei Besetzungen zusammen (Kapitalvertreter und Arbeitnehmervertreter). -/
def Besetzung30.plus (a b : Besetzung30) : Besetzung30 :=
  ⟨a.mitglieder + b.mitglieder, a.frauen + b.frauen, a.maenner + b.maenner⟩

/-- **§ 30 Satz 3 mit § 86 Abs 7 AktG:** Erfüllt eine Besetzung den Mindestanteil für Frauen und für Männer? Mehr Frauen und Männer als Mitglieder sind unmöglich (`none`).
    * @key p30/t1/satz3 -/
def erfuellt30 (b : Besetzung30) : Option Bool :=
  if b.mitglieder < b.frauen + b.maenner then none
  else some (decide (mindestanteil30 b.mitglieder ≤ b.frauen) && decide (mindestanteil30 b.mitglieder ≤ b.maenner))

/-- **§ 30 Satz 3 mit § 86 Abs 9 AktG:** Der Mindestanteil ist vom Aufsichtsrat insgesamt zu erfüllen; nach einem rechtzeitigen Widerspruch getrennt von Kapital- und Arbeitnehmervertretern. `getrennt` ist die Wertung, ob rechtzeitig widersprochen wurde; ist sie offen und gehen beide Arten auseinander, `offen`.
    * @key p30/t1/satz3 -/
def quoteErfuellt30 (getrennt : Wertung) (kapital arbeitnehmer : Besetzung30) : Option Wertung := do
  let g ← erfuellt30 (kapital.plus arbeitnehmer)
  let k ← erfuellt30 kapital
  let a ← erfuellt30 arbeitnehmer
  pure (match getrennt with
    | .ja => Wertung.ofBool (k && a)
    | .nein => Wertung.ofBool g
    | .offen => if (k && a) = g then Wertung.ofBool g else .offen)

/-- **§ 30 Satz 3 mit § 86 Abs 9 AktG (Frist):** Der Widerspruch muss spätestens sechs Wochen vor der Wahl erhoben werden. Rückwärts gerechnete Frist: rechnerisches Ende 42 Tage vor der Wahl, auf einem freien Tag `offen` bis zum vorangehenden Werktag (`Fristfunktion.rueckwaerts`).
    * @key p30/t1/satz3 -/
def widerspruchsfristEnde30 (k : Fristkalender) (wahl : Datum) : Ende :=
  Fristfunktion.rueckwaerts.ende k (wahl.toTag - 42)

/-- **§ 30 Satz 3 mit § 86 Abs 9 Satz 2 und 3 AktG (sinngemäß):** Getrennte Erfüllung, wenn die Mehrheit der Kapitalvertreter oder die der Arbeitnehmervertreter der Gesamterfüllung widerspricht: rechtzeitig für diese Wahl (Tag des Widerspruchs je Seite, `none`: kein Widerspruch für diese Wahl) oder durch die Erklärung, einen Widerspruch für den Zeitraum der Wahl aufrechtzuerhalten (Satz 3, je Seite eine Wertung). Haben beide Seiten für den Zeitraum der Wahl einen Verzicht auf das Widerspruchsrecht vereinbart (Satz 3, Wertung), wirkt kein Widerspruch. Ob die Mitteilung an den Vorsitzenden erfolgt ist, gehört zu den Wertungen.
    * @key p30/t1/satz3 -/
def getrennt30 (k : Fristkalender) (wahl : Datum) (widerspruchKapital widerspruchArbeitnehmer : Option Datum)
    (aufrechtKapital aufrechtArbeitnehmer verzichtVereinbart : Wertung) : Wertung :=
  let w : Option Datum → Wertung := fun
    | none => .nein
    | some d => (widerspruchsfristEnde30 k wahl).rechtzeitig d.toTag
  Wertung.und (Wertung.nicht verzichtVereinbart)
    (Wertung.oder (Wertung.oder (w widerspruchKapital) aufrechtKapital) (Wertung.oder (w widerspruchArbeitnehmer) aufrechtArbeitnehmer))

/-- **§ 30 Satz 3 mit § 86 Abs 8 AktG:** Eine Wahl oder Entsendung unter Verstoß gegen das Mindestanteilsgebot ist nichtig: `besteht` (Nichtigkeit), wenn das Gebot anzuwenden ist und die Besetzung nach der Wahl es nicht erfüllt. Bei getrennter Erfüllung ist nur die betroffene Seite (Kapital- oder Arbeitnehmervertreter) als `erfuellt` zu übergeben.
    * @key p30/t1/satz3 -/
def wahlNichtig30 (anwendbar erfuellt : Wertung) : Ausgang :=
  folgeWenn (Wertung.und anwendbar (Wertung.nicht erfuellt))

/-! ## Sätze -/

/-- Zwölf gleiche Monatsletzte. -/
def musterMonate29 (n : Nat) : List Nat := List.replicate 12 n

/-- Keine Merkmale des § 189a Z 1 UGB. -/
def musterNichtOeffentlich29 : OeffentlichesInteresse :=
  { geregelterMarkt := false, kreditinstitutKapitalgesellschaft := false, ausnahmeArt2Abs5 := false,
    versicherungKapitalgesellschaft := false, gesetzlichBezeichnet := false }

/-- Eine Gesellschaft mit 35 000 Euro Stammkapital, drei Gesellschaftern und `n` Arbeitnehmern an jedem Monatsletzten, ohne Töchter, Kommanditgesellschaft, Mutter oder ArbVG-Recht. -/
def musterGesellschaft29 (n : Nat) : Gesellschaft29 :=
  { stammkapital := 3500000, gesellschafter := 3, monatsletzte := musterMonate29 n, toechter := [],
    komplementaerEinerKG := false, monatsletzteDerKG := musterMonate29 0, arbeitnehmerRechtNachArbVG := false,
    oeffentlich := musterNichtOeffentlich29, mutterAufsichtsratspflichtig := false, vonMutterGeleitet := .nein,
    anteilDerMutter := 0, natuerlichePersonKomplementaer := false, diesePersonVonVertretungAusgeschlossen := false }

/-- **Grenze (§ 29 Abs 1 Z 1, auf den Cent und die Person):** 70 000 Euro und 51 Gesellschafter genügen nicht, 70 000,01 Euro und 51 schon, 70 000,01 Euro und 50 nicht. -/
theorem z1_grenze29 :
    z1_29 7000000 51 = false ∧ z1_29 7000001 51 = true ∧ z1_29 7000001 50 = false ∧ z1_29 100000000 50 = false := by decide

/-- **Satz (§ 29 Abs 1 Z 1 und § 6 Abs 1, für alle Eingaben):** Mit dem Mindeststammkapital (`Gruendung.mindestStammkapital`, 10 000 Euro) begründet Z 1 nie eine Pflicht, gleich wie viele Gesellschafter es gibt. -/
theorem z1_nie_beim_mindestkapital29 (g : Nat) : z1_29 Gruendung.mindestStammkapital g = false := by
  simp [z1_29, stammkapitalSchwelle29, Gruendung.mindestStammkapital]

/-- **Grenze (§ 29 Abs 1 Z 2 und Abs 3, auf die Person):** Elfmal 300 und einmal 301 Arbeitnehmer ergeben einen Durchschnitt über dreihundert; zwölfmal 300 nicht; elf Monatsletzte sind unmöglich. -/
theorem z2_grenze29 :
    z2_29 (musterMonate29 300) = some false ∧ z2_29 (301 :: List.replicate 11 300) = some true ∧
    z2_29 (List.replicate 11 400) = none ∧ durchschnittUebersteigt29 (List.replicate 12 500) 500 = some false ∧
    durchschnittUebersteigt29 (501 :: List.replicate 11 500) 500 = some true := by decide

/-- **Grenze (Beherrschung, auf den Cent):** Genau die Hälfte beherrscht nicht, ein Cent mehr schon; ein Cent von einem Cent Kapital beherrscht; ohne Kapital und mit einem Anteil über dem Kapital unmöglich. -/
theorem beherrscht_grenze29 :
    beherrscht29 5000000 10000000 = some false ∧ beherrscht29 5000001 10000000 = some true ∧
    beherrscht29 1 0 = none ∧ beherrscht29 10000001 10000000 = none ∧ beherrscht29 1 1 = some true := by decide

/-- Eine Tochter-Aktiengesellschaft mit `n` Arbeitnehmern, an der die Gesellschaft `anteil` von 100 000 Euro hält, ohne einheitliche Leitung. -/
def musterTochter29 (art : Art29) (leitung : Wertung) (anteil n : Nat) : Tochter29 :=
  { art := art, einheitlichGeleitet := leitung, anteil := anteil, kapital := 10000000, monatsletzte := musterMonate29 n }

/-- § 29 Abs 1 Z 3: 200 eigene und 101 Arbeitnehmer einer zu 60 Prozent gehaltenen AG übersteigen zusammen dreihundert (`ja`), 100 nicht (`nein`). Bei genau 50 Prozent ohne Leitung ist die AG nicht erfasst; mit offener Leitung bleibt es `offen`; mit Leitung `ja`. Eine Gesellschaft anderer Art zählt nie; ohne erfasste Gesellschaft gilt Z 3 auch bei 400 eigenen Arbeitnehmern nicht. -/
theorem z3_beispiele29 :
    z3_29 (musterMonate29 200) [musterTochter29 .aktiengesellschaft .nein 6000000 101] = some .ja ∧
    z3_29 (musterMonate29 200) [musterTochter29 .aktiengesellschaft .nein 6000000 100] = some .nein ∧
    z3_29 (musterMonate29 200) [musterTochter29 .aktiengesellschaft .nein 5000000 101] = some .nein ∧
    z3_29 (musterMonate29 200) [musterTochter29 .aktiengesellschaft .offen 5000000 101] = some .offen ∧
    z3_29 (musterMonate29 200) [musterTochter29 .gmbhNachAbs2Z1 .ja 0 101] = some .ja ∧
    z3_29 (musterMonate29 200) [musterTochter29 .andere .ja 10000000 500] = some .nein ∧
    z3_29 (musterMonate29 400) [] = some .nein ∧
    z3_29 (musterMonate29 200) [musterTochter29 .aktiengesellschaft .nein 6000000 50,
      musterTochter29 .aufsichtsratspflichtigeGmbH .offen 0 51] = some .offen ∧
    z3_29 (musterMonate29 200) [musterTochter29 .aktiengesellschaft .nein 10000001 101] = none := by decide

/-- § 29 Abs 1 Z 4 und Abs 2 Z 2: 150 eigene und 151 Arbeitnehmer der KG übersteigen zusammen dreihundert, 150 nicht; ohne Komplementärstellung nie. Die Ausnahme greift nur bei einer natürlichen Person, die von der Vertretung nicht ausgeschlossen ist. -/
theorem z4_beispiele29 :
    z4_29 true (musterMonate29 150) (musterMonate29 151) = some true ∧ z4_29 true (musterMonate29 150) (musterMonate29 150) = some false ∧
    z4_29 false (musterMonate29 150) (musterMonate29 900) = some false ∧ z4_29 true (musterMonate29 150) [] = none ∧
    befreiungZ2_29 true false = true ∧ befreiungZ2_29 true true = false ∧ befreiungZ2_29 false false = false := by decide

/-- **Satz (§ 29 Abs 1 Z 6 ist ein Teil von § 189a Z 1 UGB, für alle Eingaben):** Hat die Gesellschaft die Merkmale der lit a oder lit d, ist sie ein Unternehmen von öffentlichem Interesse nach `UGB.RechnungslegungBegriffe.oeffentlichesInteresse`. -/
theorem z6_ist_oeffentliches_interesse29 (o : OeffentlichesInteresse) (h : z6_29 o = true) :
    UGB.RechnungslegungBegriffe.oeffentlichesInteresse o = true := by
  unfold z6_29 at h
  unfold UGB.RechnungslegungBegriffe.oeffentlichesInteresse
  cases hm : o.geregelterMarkt <;> cases hg : o.gesetzlichBezeichnet <;> simp_all

/-- **Abweichung (§ 29 Abs 1 Z 6 und § 189a Z 1 lit b UGB):** Ein Kreditinstitut in der Rechtsform einer Kapitalgesellschaft ist ein Unternehmen von öffentlichem Interesse, begründet aber nach Z 6 keine Pflicht. -/
theorem z6_nicht_lit_b29 :
    z6_29 { musterNichtOeffentlich29 with kreditinstitutKapitalgesellschaft := true } = false ∧
    UGB.RechnungslegungBegriffe.oeffentlichesInteresse { musterNichtOeffentlich29 with kreditinstitutKapitalgesellschaft := true } = true ∧
    z6_29 { musterNichtOeffentlich29 with gesetzlichBezeichnet := true } = true := by decide

/-- § 29 Abs 2 Z 1: Mutter aufsichtsratspflichtig, geleitet, 500 Arbeitnehmer: Ausnahme `ja`; 501 an einem Monatsletzten: `nein`; ohne Leitung, aber mit 50 Prozent und einem Cent der Mutter: `ja`; offene Leitung ohne Beherrschung: `offen`; ein Anteil über dem Stammkapital ist unmöglich (`none`). -/
theorem befreiungZ1_beispiele29 :
    befreiungZ1_29 true .ja 0 3500000 (musterMonate29 500) = some .ja ∧
    befreiungZ1_29 true .ja 0 3500000 (501 :: List.replicate 11 500) = some .nein ∧
    befreiungZ1_29 true .nein 1750001 3500000 (musterMonate29 400) = some .ja ∧
    befreiungZ1_29 true .nein 1750000 3500000 (musterMonate29 400) = some .nein ∧
    befreiungZ1_29 true .offen 0 3500000 (musterMonate29 400) = some .offen ∧
    befreiungZ1_29 false .ja 0 3500000 (musterMonate29 400) = some .nein ∧
    befreiungZ1_29 true .ja 3500001 3500000 (musterMonate29 400) = none := by decide

/-- **§ 29 Abs 1 und 2, alle Ausgänge:** 300 Arbeitnehmer: keine Pflicht (‚nicht geregelt‘); 301: `besteht`; 301 unter einer geleiteten aufsichtsratspflichtigen Mutter: `ausgeschlossen`; Leitung offen: `offen`; mit 501 hilft die Mutter nicht. Das ArbVG-Recht oder ein geregelter Markt begründen die Pflicht auch ohne Arbeitnehmer. -/
theorem pflicht29_beispiele :
    pflicht29 (musterGesellschaft29 300) = some .nichtGeregelt ∧
    pflicht29 (musterGesellschaft29 301) = some .besteht ∧
    pflicht29 { musterGesellschaft29 301 with mutterAufsichtsratspflichtig := true, vonMutterGeleitet := .ja } = some .ausgeschlossen ∧
    pflicht29 { musterGesellschaft29 301 with mutterAufsichtsratspflichtig := true, vonMutterGeleitet := .offen } = some .offen ∧
    pflicht29 { musterGesellschaft29 501 with mutterAufsichtsratspflichtig := true, vonMutterGeleitet := .ja } = some .besteht ∧
    pflicht29 { musterGesellschaft29 0 with arbeitnehmerRechtNachArbVG := true } = some .besteht ∧
    pflicht29 { musterGesellschaft29 0 with oeffentlich := { musterNichtOeffentlich29 with geregelterMarkt := true } } = some .besteht ∧
    pflicht29 { musterGesellschaft29 0 with stammkapital := 7000001, gesellschafter := 51 } = some .besteht ∧
    pflicht29 { musterGesellschaft29 300 with monatsletzte := [] } = none := by decide

/-- Komplementärin einer KG mit 150 eigenen und 151 Arbeitnehmern der KG; daneben eine natürliche Person als Komplementärin (`person`), von der Vertretung ausgeschlossen oder nicht. -/
def musterKomplementaerin29 (person ausgeschlossen : Bool) : Gesellschaft29 :=
  { musterGesellschaft29 150 with
    komplementaerEinerKG := true, monatsletzteDerKG := musterMonate29 151,
    natuerlichePersonKomplementaer := person, diesePersonVonVertretungAusgeschlossen := ausgeschlossen }

/-- § 29 Abs 1 Z 4 und Abs 2 Z 2 in der Pflicht: Komplementärin mit 150 eigenen und 151 Arbeitnehmern der KG: `besteht`; mit einer vertretungsbefugten natürlichen Person daneben: `ausgeschlossen`; ist sie von der Vertretung ausgeschlossen: `besteht`. -/
theorem pflicht29_kg :
    pflicht29 (musterKomplementaerin29 false false) = some .besteht ∧
    pflicht29 (musterKomplementaerin29 true false) = some .ausgeschlossen ∧
    pflicht29 (musterKomplementaerin29 true true) = some .besteht := by decide

/-- § 29 Abs 1 Z 3 in der Pflicht: 200 eigene und 101 Arbeitnehmer einer zu 60 Prozent gehaltenen AG: `besteht`; offene Leitung bei 50 Prozent: `offen`. -/
theorem pflicht29_konzern :
    pflicht29 { musterGesellschaft29 200 with toechter := [musterTochter29 .aktiengesellschaft .nein 6000000 101] } = some .besteht ∧
    pflicht29 { musterGesellschaft29 200 with toechter := [musterTochter29 .aktiengesellschaft .offen 5000000 101] } = some .offen := by
  decide

/-- Die Durchschnittszahl übersteigt nur zum Stichtag 2027 (Beispiel). -/
def musterUebersteigt29 (j : Nat) : Bool := j == 2027

/-- Wie `musterUebersteigt29`, aber auch 2028 und 2029 übersteigt die Zahl. -/
def musterUebersteigtLaenger29 (j : Nat) : Bool := j == 2027 || j == 2028 || j == 2029

/-- **§ 29 Abs 4:** Erste Feststellung 2026 (nicht übersteigt), 2027 übersteigt; nächste Feststellung erst 2030 (2028 und 2029 nicht fällig), Mitteilung 2027. Im Jahr der ersten Feststellung `besteht`, davor `none`; ohne Fall des Abs 1 Z 2 bis 4 ‚nicht geregelt‘. -/
theorem feststellung29_beispiele :
    naechsteFeststellung29 musterUebersteigt29 2026 = 2027 ∧ naechsteFeststellung29 musterUebersteigt29 2027 = 2030 ∧
    feststellungFaellig29 true 2026 musterUebersteigt29 2027 = some .besteht ∧
    feststellungFaellig29 true 2026 musterUebersteigt29 2028 = some .nichtGeregelt ∧
    feststellungFaellig29 true 2026 musterUebersteigt29 2029 = some .nichtGeregelt ∧
    feststellungFaellig29 true 2026 musterUebersteigt29 2030 = some .besteht ∧
    feststellungFaellig29 true 2026 musterUebersteigt29 2031 = some .besteht ∧
    feststellungFaellig29 true 2026 musterUebersteigt29 2025 = none ∧ feststellungFaellig29 true 2026 musterUebersteigt29 2026 = some .besteht ∧
    feststellungFaellig29 false 2026 musterUebersteigt29 2027 = some .nichtGeregelt ∧
    mitteilungspflicht29 true true = .besteht ∧ mitteilungspflicht29 true false = .nichtGeregelt := by decide

/-- **§ 29 Abs 4 Satz 3 (Änderung innerhalb der drei Jahre ohne Einfluss):** Ob die Zahl 2028 und 2029 übersteigt oder nicht, die maßgebliche Feststellung bleibt die von 2027, und die Pflicht ist dieselbe. Erst 2030 wird neu festgestellt. -/
theorem drei_jahre_ohne_einfluss29 :
    uebersteigtNachFeststellung29 2026 musterUebersteigt29 2028 = some true ∧
    uebersteigtNachFeststellung29 2026 musterUebersteigtLaenger29 2028 = some true ∧
    uebersteigtNachFeststellung29 2026 musterUebersteigt29 2029 = some true ∧
    uebersteigtNachFeststellung29 2026 musterUebersteigtLaenger29 2029 = some true ∧
    uebersteigtNachFeststellung29 2026 musterUebersteigt29 2030 = some false ∧
    uebersteigtNachFeststellung29 2026 musterUebersteigt29 2026 = some false ∧
    uebersteigtNachFeststellung29 2026 musterUebersteigt29 2025 = none ∧
    massgeblicheFeststellung29 2026 musterUebersteigt29 2029 = some 2027 := by decide

/-- § 29 Abs 5 und 6: Auskunft nur im Fall der Z 3, auf Verlangen, von einer genannten Gesellschaft; ein vertraglicher Aufsichtsrat ohne Pflicht. -/
theorem auskunft_und_vertrag29 :
    auskunftspflicht29 true .aktiengesellschaft true = .besteht ∧ auskunftspflicht29 true .aktiengesellschaft false = .nichtGeregelt ∧
    auskunftspflicht29 true .andere true = .nichtGeregelt ∧ auskunftspflicht29 false .aktiengesellschaft true = .nichtGeregelt ∧
    vertraglicherAufsichtsrat29 .nichtGeregelt true = .besteht ∧ vertraglicherAufsichtsrat29 .ausgeschlossen true = .besteht ∧
    vertraglicherAufsichtsrat29 .besteht true = .nichtGeregelt ∧ vertraglicherAufsichtsrat29 .offen true = .offen ∧
    vertraglicherAufsichtsrat29 .nichtGeregelt false = .nichtGeregelt := by decide

/-- **Die beiden Lesarten zum fakultativen Aufsichtsrat (RS0059863, RS0116170):** Beim Pflichtaufsichtsrat gelten die gesetzlichen Regeln nach beiden; beim fakultativen nach 1938 nur nach dem Übereinkommen, nach 2002 wie beim obligatorischen; zusammen `offen`. -/
theorem fakultativ29_lesarten :
    gesetzlicheRegeln29 .besteht true = .besteht ∧
    gesetzlicheRegelnNach29 .nachUebereinkommen .nichtGeregelt true = .nichtGeregelt ∧
    gesetzlicheRegelnNach29 .gleichgestellt .nichtGeregelt true = .besteht ∧
    gesetzlicheRegeln29 .nichtGeregelt true = .offen ∧ gesetzlicheRegeln29 .ausgeschlossen true = .offen ∧
    gesetzlicheRegeln29 .offen true = .offen ∧ gesetzlicheRegeln29 .besteht false = .nichtGeregelt := by decide

/-- **Grenze (§ 30 Satz 1 und 2, auf die Person):** Zwei Mitglieder `ausgeschlossen`, drei `besteht`; vier ohne Regelung oder mit passender Regelung `besteht`, gegen die Regelung `ausgeschlossen`; drei gegen eine Regelung, die mehr verlangt, `offen`. -/
theorem mitgliederzahl30_grenze :
    mitgliederzahl30 2 none = .ausgeschlossen ∧ mitgliederzahl30 3 none = .besteht ∧ mitgliederzahl30 3 (some true) = .besteht ∧
    mitgliederzahl30 3 (some false) = .offen ∧ mitgliederzahl30 4 none = .besteht ∧ mitgliederzahl30 4 (some true) = .besteht ∧
    mitgliederzahl30 4 (some false) = .ausgeschlossen ∧ mitgliederzahl30 2 (some true) = .ausgeschlossen := by decide

/-- **Abgleich mit `AktG.Grundzuege` (für alle Zahlen von drei bis zwanzig):** Ohne Regelung im Gesellschaftsvertrag ist jede Zahl von drei bis zwanzig nach § 30 zulässig, wie nach `AktG.Grundzuege.aufsichtsratGroesseOk` (§ 86 Abs 1 AktG). -/
theorem mitgliederzahl30_wie_aktg (n : Nat) (h1 : 3 ≤ n) (h2 : n ≤ 20) :
    mitgliederzahl30 n none = .besteht ∧ AktG.Grundzuege.aufsichtsratGroesseOk n = true := by
  constructor
  · unfold mitgliederzahl30
    have : ¬ n < 3 := by omega
    by_cases h : n = 3 <;> simp [this, h]
  · simp [AktG.Grundzuege.aufsichtsratGroesseOk]; omega

/-- **Abweichung von `AktG.Grundzuege`:** § 30 kennt keine Höchstzahl: 21 Mitglieder sind in der GmbH ohne Regelung zulässig, in der AG nicht; zwei sind in beiden unzulässig. -/
theorem mitgliederzahl30_ohne_hoechstzahl :
    mitgliederzahl30 21 none = .besteht ∧ AktG.Grundzuege.aufsichtsratGroesseOk 21 = false ∧
    mitgliederzahl30 2 none = .ausgeschlossen ∧ AktG.Grundzuege.aufsichtsratGroesseOk 2 = false := by decide

/-- **Grenze (§ 86 Abs 7 Satz 2 AktG, Rundung):** 30 Prozent von 5 sind 1,5 (aufgerundet 2), von 6 sind 1,8 (2), von 7 sind 2,1 (2), von 8 sind 2,4 (2), von 9 sind 2,7 (3), von 15 sind 4,5 (5), von 14 sind 4,2 (4). -/
theorem mindestanteil30_rundung :
    mindestanteil30 5 = 2 ∧ mindestanteil30 6 = 2 ∧ mindestanteil30 7 = 2 ∧ mindestanteil30 8 = 2 ∧ mindestanteil30 9 = 3 ∧
    mindestanteil30 14 = 4 ∧ mindestanteil30 15 = 5 ∧ mindestanteil30 3 = 1 := by decide

/-- **Grenze (§ 86 Abs 7 Satz 1 AktG, auf die Person):** Fünf Kapitalvertreter: nicht anzuwenden; sechs: `ja`, wenn die Wertungen `ja` sind. -/
theorem quote30_anwendbar_grenze :
    quoteAnwendbar30 .ja 5 .ja = .nein ∧ quoteAnwendbar30 .ja 6 .ja = .ja ∧ quoteAnwendbar30 .offen 6 .ja = .offen ∧
    quoteAnwendbar30 .ja 6 .nein = .nein := by decide

/-- § 86 Abs 7 und 9 AktG: Sechs Kapitalvertreter (zwei Frauen, vier Männer) und drei Arbeitnehmervertreter (drei Männer): insgesamt neun, Mindestanteil 3, nur zwei Frauen: nicht erfüllt; getrennt auch nicht (keine Frau unter den Arbeitnehmervertretern). Mit einer Frau unter den Arbeitnehmervertretern: insgesamt (3 von 9) und getrennt (2 von 6, 1 von 3) erfüllt. Eine Frau unter sechs Kapitalvertretern und zwei unter drei Arbeitnehmervertretern: insgesamt erfüllt, getrennt nicht; bei offener Wertung `offen`. Genau drei Männer unter neun Mitgliedern genügen, zwei nicht. Unmögliche Besetzung `none`. -/
theorem quote30_beispiele :
    quoteErfuellt30 .nein ⟨6, 2, 4⟩ ⟨3, 0, 3⟩ = some .nein ∧ quoteErfuellt30 .ja ⟨6, 2, 4⟩ ⟨3, 0, 3⟩ = some .nein ∧
    quoteErfuellt30 .nein ⟨6, 2, 4⟩ ⟨3, 1, 2⟩ = some .ja ∧ quoteErfuellt30 .ja ⟨6, 2, 4⟩ ⟨3, 1, 2⟩ = some .ja ∧
    quoteErfuellt30 .nein ⟨6, 1, 5⟩ ⟨3, 2, 1⟩ = some .ja ∧ quoteErfuellt30 .ja ⟨6, 1, 5⟩ ⟨3, 2, 1⟩ = some .nein ∧
    quoteErfuellt30 .offen ⟨6, 1, 5⟩ ⟨3, 2, 1⟩ = some .offen ∧ quoteErfuellt30 .offen ⟨6, 2, 4⟩ ⟨3, 1, 2⟩ = some .ja ∧
    quoteErfuellt30 .nein ⟨6, 4, 4⟩ ⟨3, 1, 2⟩ = none ∧ quoteErfuellt30 .nein ⟨6, 4, 2⟩ ⟨3, 2, 1⟩ = some .ja ∧
    quoteErfuellt30 .nein ⟨6, 4, 2⟩ ⟨3, 3, 0⟩ = some .nein := by decide

/-- **§ 86 Abs 9 AktG, Widerspruchsfrist auf einem Feiertag:** Wahl am Dienstag, 19. 1. 2027; rechnerisches Ende sechs Wochen davor ist der Feiertag Dienstag, 8. 12. 2026; rückwärts `offen` bis zum vorangehenden Werktag, Montag, 7. 12. Widerspruch am 7. 12. rechtzeitig, am 8. 12. `offen`, am 9. 12. nicht. Wahl am Dienstag, 26. 1. 2027: Ende am Dienstag, 15. 12. 2026. -/
theorem widerspruch30_feiertag :
    widerspruchsfristEnde30 kalender2026 ⟨2027, 1, 19⟩ = .offen (tagNr 2026 12 7) (tagNr 2026 12 8) ∧
    getrennt30 kalender2026 ⟨2027, 1, 19⟩ (some ⟨2026, 12, 7⟩) none .nein .nein .nein = .ja ∧
    getrennt30 kalender2026 ⟨2027, 1, 19⟩ (some ⟨2026, 12, 8⟩) none .nein .nein .nein = .offen ∧
    getrennt30 kalender2026 ⟨2027, 1, 19⟩ none (some ⟨2026, 12, 9⟩) .nein .nein .nein = .nein ∧
    getrennt30 kalender2026 ⟨2027, 1, 19⟩ (some ⟨2026, 12, 9⟩) (some ⟨2026, 12, 7⟩) .nein .nein .nein = .ja ∧
    getrennt30 kalender2026 ⟨2027, 1, 19⟩ none none .nein .nein .nein = .nein ∧
    widerspruchsfristEnde30 kalender2026 ⟨2027, 1, 26⟩ = .am (tagNr 2026 12 15) := by decide

/-- **§ 86 Abs 9 Satz 3 AktG (sinngemäß), Verzicht und Aufrechterhalten:** Ein vereinbarter Verzicht nimmt auch einem rechtzeitigen Widerspruch jede Wirkung, für alle Eingaben; ein aufrechterhaltener Widerspruch wirkt ohne neuen Widerspruch vor der Wahl; ist der Verzicht offen, bleibt es bei `offen`. -/
theorem verzicht30_widerspruch (k : Fristkalender) (wahl : Datum) (a b : Option Datum) (x y : Wertung) :
    getrennt30 k wahl a b x y .ja = .nein ∧
    getrennt30 k wahl none none .ja .nein .nein = .ja ∧
    getrennt30 k wahl none none .nein .nein .nein = .nein ∧
    getrennt30 k wahl none none .nein .ja .offen = .offen := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [getrennt30]
  generalize (match a with | none => Wertung.nein | some d => (widerspruchsfristEnde30 k wahl).rechtzeitig d.toTag) = p
  generalize (match b with | none => Wertung.nein | some d => (widerspruchsfristEnde30 k wahl).rechtzeitig d.toTag) = q
  cases p <;> cases q <;> cases x <;> cases y <;> rfl

/-- § 86 Abs 8 AktG: Nichtig, wenn das Gebot anzuwenden und nicht erfüllt ist. -/
theorem nichtig30_beispiele :
    wahlNichtig30 .ja .nein = .besteht ∧ wahlNichtig30 .ja .ja = .nichtGeregelt ∧ wahlNichtig30 .nein .nein = .nichtGeregelt ∧
    wahlNichtig30 .offen .nein = .offen := by decide

end AustrianLawLean.GmbHG.Aufsichtsrat29

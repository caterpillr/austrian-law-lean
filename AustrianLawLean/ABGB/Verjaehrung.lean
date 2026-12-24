import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verjährung: Fristen, Anerkenntnis, Klage, Hemmung (§§ 1451, 1478 bis 1480, 1486, 1487, 1489, 1494, 1497, 1501, 1502 ABGB)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Wortlaut § 1497 und RS0034849 erneut geprüft am
11. Dezember 2026). ABGB § 1451 (`NOR12019197`), § 1478
(`NOR12019224`), § 1479 (`NOR12019225`), § 1480 (`NOR12019226`), § 1486 (`NOR40108842`), § 1487
(`NOR40173066`), § 1489 (`NOR12019236`), § 1494 (`NOR40217803`), § 1497 (`NOR12019245`), § 1501
(`NOR12019253`), § 1502 (`NOR12019255`), § 902 (`NOR12018626`), § 903 (`NOR12018627`). Eine Abfrage mit
`--datum 2029-01-01` liefert für §§ 1480, 1486, 1489 und 1497 dieselben Dokumentnummern; eine
angekündigte Änderung gibt es im RIS nicht.

Zitate:
* **§ 1451 ABGB:** „Die Verjährung ist der Verlust eines Rechtes, welches während der von dem Gesetze
  bestimmten Zeit nicht ausgeübt worden ist.“
* **§ 1478 ABGB:** „Zur eigentlichen Verjährung aber ist der bloße Nichtgebrauch eines Rechtes, das an
  sich schon hätte ausgeübt werden können, durch dreyßig Jahre hinlänglich.“
* **§ 1479 ABGB:** „Alle Rechte gegen einen Dritten, sie mögen den öffentlichen Büchern einverleibt seyn
  oder nicht, erlöschen also in der Regel längstens durch den dreyßigjährigen Nichtgebrauch, oder durch
  ein so lange Zeit beobachtetes Stillschweigen.“
* **§ 1480 ABGB:** „Forderungen von rückständigen jährlichen Leistungen, insbesondere Zinsen, Renten,
  Unterhaltsbeiträgen, Ausgedingsleistungen, sowie zur Kapitalstilgung vereinbarten Annuitäten erlöschen
  in drei Jahren; das Recht selbst wird durch einen Nichtgebrauch von dreißig Jahren verjährt.“
* **§ 1486 Z 1 ABGB:** „In drei Jahren sind verjährt: die Forderungen 1. für Lieferung von Sachen oder
  Ausführung von Arbeiten oder sonstige Leistungen in einem gewerblichen, kaufmännischen oder sonstigen
  geschäftlichen Betriebe; […]“ (weiter Z 2 bis 7: land- und forstwirtschaftliche Erzeugnisse,
  Beköstigung und Unterricht, Miet- und Pachtzinsen, Dienstnehmerentgelt von Hilfsarbeitern, Honorare
  der Ärzte und Rechtsanwälte, Ausstattungen).
* **§ 1487 ABGB (Auszug):** „Die Rechte, eine Schenkung wegen Undankbarkeit des Beschenkten zu
  widerrufen einen entgeltlichen Vertrag wegen Verletzung über die Hälfte aufzuheben, […] müssen binnen
  drei Jahren geltend gemacht werden. Nach Verlauf dieser Zeit sind sie verjährt.“
* **§ 1489 ABGB:** „Jede Entschädigungsklage ist in drei Jahren von der Zeit an verjährt, zu welcher der
  Schade und die Person des Beschädigers dem Beschädigten bekannt wurde, der Schade mag durch
  Übertretung einer Vertragspflicht oder ohne Beziehung auf einen Vertrag verursacht worden sein. Ist
  dem Beschädigten der Schade oder die Person des Beschädigers nicht bekannt geworden oder ist der Schade
  aus einer oder mehreren gerichtlich strafbaren Handlungen, die nur vorsätzlich begangen werden können
  und mit mehr als einjähriger Freiheitsstrafe bedroht sind, entstanden, so erlischt das Klagerecht nur
  nach dreißig Jahren.“
* **§ 1494 Abs 3 ABGB:** „Die einmal angefangene Ersitzungs- oder Verjährungszeit läuft zwar fort; sie
  kann aber nie früher als zwei Jahre nach Wegfall der Hindernisse enden.“ (Abs 1 und 2: Beginn der
  Frist läuft nicht, solange eine volljährige Person wegen einer psychischen Krankheit oder einer
  vergleichbaren Beeinträchtigung ihrer Entscheidungsfähigkeit an der Durchsetzung ihrer Rechte gehindert
  ist, und gegen eine minderjährige Person nicht, solange sie keinen gesetzlichen Vertreter hat oder
  dieser verhindert ist.)
* **§ 1497 ABGB:** „Die Ersitzung sowohl, als die Verjährung wird unterbrochen, wenn derjenige, welcher
  sich auf dieselbe berufen will, vor dem Verlaufe der Verjährungszeit entweder ausdrücklich oder
  stillschweigend das Recht des Andern anerkannt hat; oder wenn er von dem Berechtigten belangt, und die
  Klage gehörig fortgesetzt wird. Wird aber die Klage durch einen rechtskräftigen Spruch für unstatthaft
  erklärt; so ist die Verjährung für ununterbrochen zu halten.“
* **§ 1501 ABGB:** „Auf die Verjährung ist, ohne Einwendung der Parteyen, von Amts wegen kein Bedacht zu
  nehmen.“
* **§ 1502 ABGB:** „Der Verjährung kann weder im voraus entsagt, noch kann eine längere
  Verjährungsfrist, als durch die Gesetze bestimmt ist, bedungen werden.“
* **§ 902 Abs 2 ABGB:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf
  denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem
  Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem
  letzten Monat fehlt, auf den letzten Tag dieses Monats.“
* **§ 903 Satz 2 ABGB:** „Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines
  Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` beim OGH (Justiz) zu ABGB § 1486, § 1497 und § 1497 II (Anerkenntnis).
Abgefragt am 24. Dezember 2026 (Suche im RIS nach Norm § 1497 mit ‚Anerkenntnis‘, 55 Treffer, und nach § 903 mit
‚Verjährung‘, zwei Treffer; gelesen sind nur die Trefferlisten, die lange Rechtssätze kürzen, nicht die Entscheidungstexte; Suchen
mit mehreren Wörtern ergaben keine Treffer und sind nicht verlässlich): In den Trefferlisten sagt kein Eintrag, ob ein Anerkenntnis
nach dem rechnerischen, aber vor dem verschobenen Ende die Verjährung unterbricht.

* **OGH RS0034206** (Norm § 1486 Z 1): »Die Verjährung einer Forderung für den Werklohn in einem
  geschäftlichen Betrieb - wenn keine anderen Vereinbarungen vorliegen - beginnt grundsätzlich in dem
  Zeitpunkt zu laufen, in dem die Rechnungslegung objektiv möglich ist. Dieser Zeitpunkt fällt praktisch
  mit der Vollendung des Werkes zusammen.« Im Modell ist der Beginn ein Parameter (`beginn`).
* **OGH RS0034205** (Norm § 1486): »Für die kurze Verjährungszeit ist allein die Aufzählung der
  konkreten Forderung im Gesetz maßgebend.«
* **OGH RS0034477** (Norm § 1497 II): »‚Anerkennung‘ im Sinne des § 1497 ABGB ist jede Rechtshandlung
  des Schuldners, die eine Anerkennung des Rechts des Gläubigers denknotwendig voraussetzt oder seine
  Absicht, die Schuld anzuerkennen, deutlich erkennen lässt.« Dazu **RS0034516**: »Für die Unterbrechung
  der Verjährung genügt jede Handlung des Schuldners, die in irgend einer Weise sein Bewusstsein, aus dem
  betreffenden Schuldverhältnis dem Gläubiger verpflichtet zu sein, zum Ausdruck bringt […]«. Ob eine
  Ratenzahlung ein solches Anerkenntnis ist, ist **Anwendung** dieser Sätze; das Modell nimmt es mit
  dem Parameter `anerkenntnisse` als gegeben.
* **OGH RS0032394** (Norm § 1497 II): »Ein Anerkenntnis unterbricht zwar den Lauf der Verjährung, doch
  beginnt nach der Unterbrechung nur wieder eine dreijährige Verjährung zu laufen.« Das Modell lässt nach
  einem Anerkenntnis die Frist derselben Länge neu beginnen; für die dreijährigen Fristen deckt sich das
  mit diesem Satz, für die dreißigjährigen ist es **nicht** abgesichert.
* **OGH RS0032386** (Norm § 1497 II): »Die Anerkennung der Rechte des anderen bedeutet in der Regel den
  Verzicht des Schuldners auf die Einrede der Verjährung […]«; **RS0032401**: »Zusage, eine Schuld zu
  bezahlen, wenn sie noch offen sein sollte, ist zwar nicht Anerkenntnis, wohl aber Verzicht auf
  Verjährungseinrede. Sie ist nach Eintritt der Verjährung abgegeben wirksam […]« (Parameter
  `verzichtNachEintritt`).
* **OGH RS0034849** (`ECLI:AT:OGH0002:1984:RS0034849`, Normen § 1497 IVF, IVG): »Eine gehörige Fortsetzung
  ist nicht anzunehmen, wenn der Kläger eine ungewöhnliche Untätigkeit an den Tag legt und damit zum
  Ausdruck bringt, dass ihm an der Erreichung seines Prozesszieles nichts gelegen ist. Dabei ist nicht nur
  auf die Dauer der Untätigkeit, sondern vor allem auf die Gründe Bedacht zu nehmen.« Im Modell
  Wertungsfeld `Sachverhalt.klageGehoerigFortgesetzt` (`Wertung`, Voreinstellung `offen`).
* **OGH RS0034911** (Norm § 1497 IVG): Eine in der mündlichen Streitverhandlung erklärte Einschränkung
  des Klagebegehrens scheidet das Begehren aus dem Prozessrechtsverhältnis aus; eine spätere
  Wiederausdehnung ist eine neue Geltendmachung. Nicht modelliert.
* **Hemmung bei Vergleichsgesprächen:** Unter der Norm § 1494 steht **OGH RS0034636** (Norm auch § 1497 IVB): »Die Dauer der Vergleichsverhandlungen ist nicht, wie bei der Hemmung der Verjährung, in die
  Verjährungsfrist eingerechnet.« Das verneint nur eine Fortlaufshemmung; für Verhandlungen bis zum Fristende
  nimmt der OGH eine Ablaufhemmung an (RS0034518, RS0034501), siehe `ABGB.VerjaehrungHemmung`. Hier nicht
  modelliert.

## Befunde

* **Endet die Frist an einem freien Tag, reicht der nächste Werktag (`letzterTag_nie_vor_rechnerisch`,
  `samstag_klage_am_montag`):** `ende` ist das rechnerische Ende nach § 902 Abs 2; `klageWirkt`, `stand` und `ausgang`
  rechnen mit `letzterTag`: Samstag, Sonntag und Feiertag schieben ihn auf den nächsten Werktag (Art 5 EuFrÜb neben
  § 903 Satz 3 ABGB, Belege im Kopf von `Grundlagen.Fristende`). Beginn am 5. Dezember 2023: Das Ende ist Samstag,
  5. Dezember 2026, die Klage am Montag, 7. Dezember, ist noch rechtzeitig. Am Karfreitag bleiben zwei Enden
  (`karfreitag_ende_offen`), dazwischen ist das Ergebnis offen (`Stand.fristendeOffen`).
* **Anerkenntnis bis zum verschobenen Ende (`anerkenntnis_bis_zum_verschobenen_ende`):** Endet die Frist an einem
  freien Tag, unterbricht auch ein Anerkenntnis bis zum nächsten Werktag, danach nicht mehr. Beginn 5. Dezember 2023:
  Sonntag, 6., und Montag, 7. Dezember 2026, unterbrechen, Dienstag, 8. Dezember, nicht. Das ist eine **Lesart**
  (Anwendung von Art 5 EuFrÜb auf § 1497; eine Entscheidung dazu ist nicht belegt). Gegenlesart: Art 5 verlängert nur
  für eine Handlung des Berechtigten; dann wirkte das Anerkenntnis des Schuldners nach dem rechnerischen Ende nicht.
  Ebenso zählt nach weggefallenem Hindernis ein Anerkenntnis während der Ablaufhemmung nach § 1494 Abs 3
  (`anerkenntnis_waehrend_ablaufhemmung`).
* **AHG und PHG: gleiche Dreijahresfrist, nicht dieselbe Frist ohne Kenntnis
  (`ahg_ohne_hemmung_ist_1489`):** Ohne Aufforderung, ohne Rechtskraft, ohne strafbare Handlung, ab Kenntnis
  seit dem 30. April 2020 (davor verlängert § 2 1. COVID-19-JuBG) und solange die drei Jahre nicht nach den zehn enden, endet die Frist des § 6 AHG rechnerisch mit der des § 1489 Satz 1:
  drei Jahre nach Kenntnis. § 6 AHG begrenzt sie aber mit zehn Jahren ab der Entstehung des Schadens
  (auch bei später Kenntnis, RS0130160), § 1489 Satz 2 mit dreißig Jahren. Das PHG verweist über § 14 nur
  für die Verjährung auf § 1489 (zusätzlich erlischt der Anspruch nach zehn Jahren, § 13 PHG).
* **Anerkenntnis verlängert, wenn rechtzeitig (`anerkenntnis_nach_ablauf_wirkungslos`,
  `anerkenntnis_beispiele`):** Ein Anerkenntnis, solange die Frist läuft (bis zum verschobenen Ende), lässt sie neu beginnen; ein
  späteres belebt die verjährte Forderung nach dem Modell nicht (es ist höchstens ein Verzicht auf die
  Einrede, `verzichtNachEintritt`).
* **Klage hält die Verjährung nur rechtzeitig und gehörig fortgesetzt auf (`klage_wirkt_nur_rechtzeitig`):**
  Eine Klage nach dem letzten Tag der Frist (`letzterTag`) wirkt nicht, eine nicht gehörig fortgesetzte oder rechtskräftig als
  unstatthaft erklärte Klage hält nichts auf.
* **Nur auf Einwendung (`ohne_einwendung_nie_abgewiesen`, § 1501):** Ohne Einwendung des Schuldners wird
  auch eine längst verjährte Forderung nicht abgewiesen.
* **Hemmung kürzt nie (`hemmung_nie_verkuerzt`, § 1494 Abs 3):** Die Ablaufhemmung (zwei Jahre nach Wegfall
  des Hindernisses) lässt die Frist nie früher enden.
* **Fortdauerndes Hindernis ist nie verjährt (`dauertAn_nie_verjaehrt`, § 1494 Abs 3):** Besteht das Hindernis
  noch (`Hindernis.dauertAn`), steht kein Fristende fest (`ende = none`); nach der Grundfrist ist der Stand
  `hindernisDauertAn`, nie `verjaehrt`.
* **Verlängerung im Voraus unwirksam (`verlaengerung_nie_wirksam`, § 1502):** Eine längere Frist als die
  gesetzliche kann nie wirksam vereinbart werden; ein Verzicht im Voraus ebenso nicht. Die Vereinbarung
  einer kürzeren Frist ist vom Wortlaut des § 1502 nicht erfasst (Ergebnis `nichtErfasst`, nicht
  „erlaubt“).

**Annahmen:** (0) Der Rahmen der Verschiebung ist das Feld `Sachverhalt.regel` (Voreinstellung `Regel.zivilrecht`,
also Art 5 EuFrÜb; eine abweichende Vereinbarung oder ein abweichendes Gesetz wählt der Aufrufer mit `.keine` oder
`.abgb903`). Feiertage sind die des § 7 Abs 2 ARG (`argKalender`), der Karfreitag ist offen. Daten ab dem Jahr 2000. (1) Der Fristbeginn (`beginn`) ist ein Datum, das der Aufrufer nach § 1486 (Rechnungslegung
möglich, RS0034206) oder § 1489 (Kenntnis) bestimmt. (2) Die Frist endet nach § 902 Abs 2 mit demselben
Tag des Monats; dieselbe Regel steht in § 32 Abs 2 AVG, und die Datumsarithmetik `plusJahre` des
Repos setzt sie um (Beispiele und Februar 29: `fristende_beispiele`). (3) Die Rechtsfolgen treten nach § 903
Satz 2 mit Ablauf des letzten Tages ein: eine Klage am letzten Tag (`letzterTag`) ist rechtzeitig. (4) Anerkenntnisse sind in
zeitlicher Reihenfolge angegeben. (5) § 1494 Abs 3 wird als Untergrenze für das Fristende
(Wegfalltag plus zwei Jahre) modelliert; angenommen ist, dass das Hindernis während der laufenden Frist
bestand. Ein Anerkenntnis während des Hindernisses lässt die Frist sofort neu beginnen, das Ende ist dann der spätere
der beiden Tage (**Lesart**; Gegenlesart: der Neubeginn ist bis zum Wegfall gehemmt und die neue Frist läuft ab dem
Wegfall; den Unterschied zeigt ein Beispiel nach `anerkenntnis_waehrend_ablaufhemmung`). Besteht das Hindernis noch
(`Hindernis.dauertAn`), steht das Ende
nicht fest (`ende = none`); der verschobene Beginn nach Abs 1 und 2 ist Sache des Aufrufers
(Datum des Wegfalls als `beginn`).

## Wertungen (AP 177)

Das Wertungsfeld `Sachverhalt.klageGehoerigFortgesetzt` (§ 1497 ABGB: „die Klage gehörig fortgesetzt
wird“; nach OGH RS0034849 ist eine gehörige Fortsetzung „nicht anzunehmen, wenn der Kläger eine
ungewöhnliche Untätigkeit an den Tag legt“, wobei „vor allem auf die Gründe Bedacht zu nehmen“ ist;
früher `Bool := true`, eine stille Annahme der
gehörigen Fortsetzung) hat jetzt den Typ `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`.

`klageWirkt` liefert `Grundlagen.Wertung.Wertung`: Ohne Klage (`klage = none`), nach Fristende
(feststehendes Fristende `letzterTag v = some e` mit `e.spaet < k`) oder bei rechtskräftiger Unstatthaftigkeit (`klageUnstatthaft = true`) steht `nein` auch bei
offenem `klageGehoerigFortgesetzt` fest; sonst entscheidet `klageGehoerigFortgesetzt` (Kleene-„und“).
`Stand` und `Ausgang` tragen jeweils den eigenen Offen-Ausgang `klageFortsetzungOffen`: In `stand` liefert
ein offenes `klageWirkt` stets `klageFortsetzungOffen` (da `durchKlageUnterbrochen` gegen `laeuft` bzw.
`verjaehrt` steht); in `ausgang` steht bei noch laufender Frist (`heute` nicht nach dem frühen Ende `e.frueh` bzw. bei `dauertAn` nicht
nach der Grundfrist) `nichtVerjaehrt` bereits fest, und nach einem feststehenden Fristende (`some e` mit
`e.spaet < heute`) ergibt ein offenes `klageWirkt` `klageFortsetzungOffen`, nie
`nichtVerjaehrt` und nie `verjaehrtUndEingewendet` (`klageWirkt_mono`, `klageWirkt_bestimmt_bleibt`,
`klageWirkt_offen_nie_ja`, `stand_mono`, `stand_bestimmt_bleibt`, `stand_offen_nie_unterbrochen`,
`ausgang_mono`, `ausgang_bestimmt_bleibt`). Nach der Grundfrist bei fortdauerndem Hindernis tragen beide den
Ausgang `hindernisDauertAn` (`dauertAn_nie_verjaehrt`). Liegt der Tag zwischen den beiden Enden
von `letzterTag` (Karfreitag), tragen beide bei verneinter Klagewirkung den Ausgang `fristendeOffen`.

**Verbleibende `Bool`-Parameter und ihre Einordnung:**
* `Sachverhalt.klageUnstatthaft : Bool := false` (Verfahrensparameter zu § 1497 Satz 2: „durch einen
  rechtskräftigen Spruch für unstatthaft erklärt“; Voreinstellung `false` = permissiv für die Unterbrechung,
  keine rechtskräftige Unstatthaftigkeit angenommen).
* Funktionsparameter ohne Voreinstellung: `ausgang` (`eingewendet` als Verfahrensparameter zu § 1501;
  `verzichtNachEintritt` als Tatbestands- und Auslegungsparameter zu RS0032386 und RS0032401 — enthält bei
  stillschweigendem Verzicht einen wertenden Anteil, als Pflicht-`Bool` belassen), `vereinbarung`
  (`verzichtImVoraus` als Tatsachen- und Vertragsparameter zu § 1502).

## Nicht modelliert

* Die inhaltliche Beurteilung, ob eine Klage gehörig fortgesetzt wurde (§ 1497, OGH RS0034849:
  Wertungsfeld, vom Aufrufer zu entscheiden).
* § 1495 (Ehegatten, gesetzliche Vertreter), § 1496 (Stillstand der Rechtspflege) und die Hemmung durch
  Vergleichsgespräche stehen in `ABGB.VerjaehrungHemmung`; hier: Verjährung bei Ratenvereinbarung mit Terminverlust, Ersitzung (§§ 1452 ff).
* Welche Forderungen unter § 1486 Z 1 bis 7 fallen (nur Z 1 im Fall, Parameter über `Frist`),
  Beginn bei Teilleistungen, Verbraucher und Verjährung nach Gewährleistungsrecht, § 1489 im Einzelnen
  (Kenntnis der Ursache und Erkundigung: `ABGB.VerjaehrungSchadenersatz`), Verjährung vollstreckbarer
  Forderungen (30 Jahre nach rechtskräftigem Urteil, § 1478: `ABGB.VerjaehrungHemmung`), Rückständige Annuitäten im Einzelnen (§ 1480: im
  Modell wie die kurzen Fristen).
* Die Verschiebung des Endtags bei den übrigen Funktionen, die mit `endeNach` rechnen (`ABGB.VerjaehrungHemmung`:
  Hemmung, Judikatschuld, Gewährleistung), Zustellung und Einlangen der Klage (Rechtshängigkeit), Streitverkündung.
* Fortlaufshemmung durch die COVID-19-Gesetze (§ 2 1. COVID-19-JuBG, 22. März bis 30. April 2020) für die Fristen dieses
  Moduls (für § 6 AHG: `AHG.Haftung`; für eine Klage nach einem gegebenen rechnerischen Ende: `ABGB.VerjaehrungKlage`).
* Karfreitag bis 2011: Bis zur Aufhebung des Hemmungsgesetzes BGBl Nr 37/1961 (31. Dezember 2011) verschob auch der
  Karfreitag das Ende (Kopf von `ABGB.VerjaehrungHemmung`). Das Modell antwortet für solche Enden `offen`.
* Fortdauerndes Hindernis (`Hindernis.dauertAn`): Ein Anerkenntnis nach der Grundfrist wird nicht berücksichtigt; die
  Antwort bleibt offen, auch wo das Anerkenntnis die Rechtzeitigkeit sichern würde.
* Mehrere Schuldner, Solidarität, Bürgschaft; Verzicht nach Eintritt der Verjährung nur als Bool.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1451, 1478 bis 1480, 1486, 1487, 1489, 1494, 1497, 1501, 1502 ABGB, §§ 902, 903, Art 5 EuFrÜb, OGH RS0034206, RS0032394, RS0034477, RS0032401, RS0034849 | `ahg_ohne_hemmung_ist_1489`, `klage_wirkt_nur_rechtzeitig`, `ohne_einwendung_nie_abgewiesen`, `ABGB.Verjaehrung.hemmung_nie_verkuerzt`, `anerkenntnis_nach_ablauf_wirkungslos`, `letzterTag_nie_vor_rechnerisch`, `samstag_klage_am_montag`, `anerkenntnis_bis_zum_verschobenen_ende`, `verlaengerung_nie_wirksam`, `klageWirkt_bestimmt_bleibt`, `klageWirkt_offen_nie_ja`, `stand_bestimmt_bleibt`, `ABGB.Verjaehrung.ausgang_bestimmt_bleibt`, `dauertAn_nie_verjaehrt` (verbleibendes `Bool` mit Voreinstellung: Verfahrensparameter `ABGB.Verjaehrung.Sachverhalt.klageUnstatthaft` `false` = permissiv für die Unterbrechung)

namespace AustrianLawLean.ABGB.Verjaehrung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender verschiebe_nie_frueher)

/-! ## Fristen und Fristende -/

/-- Verjährungsfristen dieses Moduls, mit der Norm, aus der sie stammen. -/
inductive Frist where
  /-- § 1478, § 1479: allgemein dreißig Jahre Nichtgebrauch. -/
  | dreissig
  /-- § 1480: Forderungen von rückständigen jährlichen Leistungen (Zinsen, Renten, Unterhaltsbeiträge,
      Annuitäten): drei Jahre (das Gesetz sagt „erlöschen“). -/
  | rueckstaendig
  /-- § 1486 Z 1 bis 7: Forderungen aus geschäftlichen Leistungen u. a.: drei Jahre. -/
  | geschaeftlicheForderung
  /-- § 1487: Anfechtungsrechte (Schenkung, Verkürzung über die Hälfte, Irrtum): drei Jahre. -/
  | anfechtung
  /-- § 1489 Satz 1: Entschädigungsklage: drei Jahre ab Kenntnis. -/
  | schadenersatz
  deriving DecidableEq, Repr

/-- Länge der Frist in Jahren. -/
def Frist.jahre : Frist → Nat
  | .dreissig => 30
  | _ => 3

/-- Ende der Frist von `n` Jahren, die am Datum `d` zu laufen beginnt: § 902 Abs 2 ABGB (gleicher Tag des
    Monats, sonst letzter Tag des Monats), gerechnet mit `plusJahre`. -/
def endeNach (n : Nat) (d : Datum) : Tag := (plusJahre d n).toTag

/-- Beispiele zu § 902 Abs 2: Beginn am 20. November 2023 und drei Jahre ergeben den 20. November 2026;
    vom 29. Februar 2024 an drei Jahre den 28. Februar 2027 (der 29. fehlt im Februar 2027), vier Jahre
    den 29. Februar 2028; dreißig Jahre ab 5. Dezember 2026 enden am 5. Dezember 2056. -/
theorem fristende_beispiele :
    endeNach 3 ⟨2023, 11, 20⟩ = tagNr 2026 11 20 ∧ endeNach 3 ⟨2024, 2, 29⟩ = tagNr 2027 2 28 ∧
    endeNach 4 ⟨2024, 2, 29⟩ = tagNr 2028 2 29 ∧ endeNach 30 ⟨2026, 12, 5⟩ = tagNr 2056 12 5 := by
  decide

/-! ## Der Lauf der Frist: Anerkenntnis, Hemmung, Klage -/

/-- Ablaufhemmung nach § 1494 Abs 3 ABGB („kann aber nie früher als zwei Jahre nach Wegfall der
    Hindernisse enden“): kein Hindernis, fortdauerndes Hindernis (Wegfall noch nicht eingetreten)
    oder weggefallenes Hindernis am Datum `d`. -/
inductive Hindernis where
  /-- Es bestand kein Hindernis nach § 1494 Abs 3. -/
  | keines
  /-- Ein Hindernis nach § 1494 Abs 3 besteht noch (es ist noch nicht weggefallen). -/
  | dauertAn
  /-- Das Hindernis nach § 1494 Abs 3 ist am Datum `d` weggefallen. -/
  | weggefallen (d : Datum)
  deriving DecidableEq, Repr

/-- Sachverhalt einer Verjährung. Das Wertungsfeld `klageGehoerigFortgesetzt` hat den Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`. `hindernis` ist ein Pflichtfeld ohne
    Voreinstellung (§ 1494 Abs 3). -/
structure Sachverhalt where
  /-- Die anwendbare Frist. -/
  frist : Frist
  /-- Beginn der Frist: bei § 1486 der Zeitpunkt, in dem die Rechnungslegung möglich ist (RS0034206),
      bei § 1489 die Kenntnis von Schaden und Schädiger. -/
  beginn : Datum
  /-- Zeitpunkte von Anerkenntnissen des Schuldners (§ 1497 Satz 1, ausdrücklich oder stillschweigend),
      in zeitlicher Reihenfolge. -/
  anerkenntnisse : List Datum := []
  /-- § 1494 Abs 3: Hindernis (Entscheidungsunfähigkeit, fehlender gesetzlicher Vertreter) — keines,
      dauert noch an oder weggefallen am Datum `d` (Pflichtfeld, keine Voreinstellung). -/
  hindernis : Hindernis
  /-- Tag der Klage des Berechtigten (§ 1497 Satz 1 zweiter Teil). -/
  klage : Option Tag := none
  /-- § 1497: „die Klage gehörig fortgesetzt wird“ (RS0034849: keine ungewöhnliche Untätigkeit;
      Wertung, Voreinstellung `offen`). -/
  klageGehoerigFortgesetzt : Grundlagen.Wertung.Wertung := .offen
  /-- § 1497 Satz 2: Die Klage wurde rechtskräftig für unstatthaft erklärt (Verfahrensparameter,
      Voreinstellung `false` = permissiv für die Unterbrechung). -/
  klageUnstatthaft : Bool := false
  /-- Rahmen der Verschiebung eines Endes an einem freien Tag (`Grundlagen.Fristende.Regel`). -/
  regel : Grundlagen.Fristende.Regel := .zivilrecht
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Sachverhalt`: `v'` verfeinert `v`, wenn `klageGehoerigFortgesetzt`
    verfeinert wird und alle übrigen Felder gleich bleiben. -/
def Sachverhalt.Verfeinert (v v' : Sachverhalt) : Prop :=
  v.frist = v'.frist ∧
  v.beginn = v'.beginn ∧
  v.anerkenntnisse = v'.anerkenntnisse ∧
  v.hindernis = v'.hindernis ∧
  v.klage = v'.klage ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.klageGehoerigFortgesetzt v'.klageGehoerigFortgesetzt ∧
  v.klageUnstatthaft = v'.klageUnstatthaft ∧
  v.regel = v'.regel

/-- Der Tag `t`, nach der Regel des Sachverhalts auf einen Werktag verschoben; `karfreitagFrei` wählt die
    Lesart zum Karfreitag. -/
def verschoben (v : Sachverhalt) (karfreitagFrei : Bool) (t : Tag) : Tag :=
  v.regel.verschiebe (argKalender .offen) karfreitagFrei t

/-- Rechnerisches Fristende nach den Anerkenntnissen: Ein Anerkenntnis, solange die laufende Frist noch
    nicht abgelaufen ist, unterbricht sie (§ 1497 Satz 1): Es beginnt eine Frist derselben Länge neu
    (Anwendung von RS0032394 für die dreijährigen Fristen). Ein späteres ändert nichts. Nicht abgelaufen ist
    die Frist bis zum verschobenen Ende (Anwendung von Art 5 EuFrÜb: die Frist wird so verlängert, dass sie
    den nächsten Werktag einschließt), nach § 1494 Abs 3 jedenfalls bis zum Tag `mindestens`. -/
def endeNachAnerkenntnisMit (v : Sachverhalt) (karfreitagFrei : Bool) (mindestens : Tag) : Tag :=
  v.anerkenntnisse.foldl
    (fun e a => if a.toTag ≤ verschoben v karfreitagFrei (max e mindestens) then endeNach v.frist.jahre a else e)
    (endeNach v.frist.jahre v.beginn)

/-- `endeNachAnerkenntnisMit` ohne Hindernis und ohne den Karfreitag als freien Tag. -/
def endeNachAnerkenntnis (v : Sachverhalt) : Tag := endeNachAnerkenntnisMit v false 0

/-- Rechnerisches Ende in einer Lesart zum Karfreitag. Nach weggefallenem Hindernis zählen Anerkenntnisse
    auch während der Ablaufhemmung, und das Ende liegt nie vor dem ohne Hindernis (§ 1494 Abs 3). -/
def endeRechnerisch (v : Sachverhalt) (karfreitagFrei : Bool) : Option Tag :=
  match v.hindernis with
  | .keines => some (endeNachAnerkenntnisMit v karfreitagFrei 0)
  | .weggefallen w => some (max (endeNachAnerkenntnisMit v karfreitagFrei 0)
      (max (endeNachAnerkenntnisMit v karfreitagFrei (endeNach 2 w)) (endeNach 2 w)))
  | .dauertAn => none

/-- **Rechnerisches** Ende der Frist: nach den Anerkenntnissen, nach § 1494 Abs 3 nie früher als zwei Jahre
    nach Wegfall des Hindernisses, selbst nicht an einen Werktag verschoben (dafür `letzterTag`). Ob ein
    Anerkenntnis noch rechtzeitig war, beurteilt es in der Lesart ohne den Karfreitag als freien Tag. Bei noch
    fortdauerndem Hindernis (`Hindernis.dauertAn`) steht es nicht fest (`none`). -/
def ende (v : Sachverhalt) : Option Tag := endeRechnerisch v false

/-- **§ 903 Satz 3 ABGB, Art 5 EuFrÜb:** Letzter Tag, an dem die Forderung noch nicht verjährt ist: das
    rechnerische Ende, an einem freien Tag der nächste Werktag. Das frühe Ende rechnet ohne den Karfreitag
    als freien Tag, das späte mit ihm. `none` wie `ende`. -/
def letzterTag (v : Sachverhalt) : Option Ende :=
  (endeRechnerisch v false).bind fun f =>
    (endeRechnerisch v true).map fun s => Ende.aus (verschoben v false f) (verschoben v true s)

/-- Bei fortdauerndem Hindernis: das verschobene Ende der Grundfrist, bis zu dem die Frist jedenfalls läuft. -/
def grundEnde (v : Sachverhalt) : Tag := verschoben v false (endeNachAnerkenntnis v)

/-- § 1497 Satz 1 zweiter Teil und Satz 2: Die Klage unterbricht die Verjährung, wenn sie vor dem
    Verlauf der Frist erhoben und gehörig fortgesetzt wird und nicht rechtskräftig für unstatthaft
    erklärt wird (`Grundlagen.Wertung.Wertung`). Fehlt eine Klage, war sie verspätet oder rechtskräftig
    unstatthaft, steht `nein` auch bei offenem `klageGehoerigFortgesetzt` fest; bei fortdauerndem
    Hindernis (`dauertAn`) ist eine Klage innerhalb der Grundfrist sicher rechtzeitig, danach offen. -/
def klageWirkt (v : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  match v.klage with
  | none => .nein
  | some k =>
      if v.klageUnstatthaft then .nein
      else
        match letzterTag v with
        | some e =>
            Grundlagen.Wertung.Wertung.und (e.rechtzeitig k) v.klageGehoerigFortgesetzt
        | none =>
            Grundlagen.Wertung.Wertung.und
              (if k ≤ grundEnde v then .ja else .offen)
              v.klageGehoerigFortgesetzt

/-- Stand der Verjährung am Tag `heute`. -/
inductive Stand where
  /-- Die Frist läuft noch (die Forderung ist nicht verjährt). -/
  | laeuft
  /-- Eine wirksame Klage hat die Verjährung unterbrochen (§ 1497). -/
  | durchKlageUnterbrochen
  /-- Die Frist ist abgelaufen (§ 1451: Verlust des Rechtes, soweit sich der Schuldner darauf beruft,
      § 1501). -/
  | verjaehrt
  /-- § 1497 (OGH RS0034849): Eine nicht unstatthafte, nicht feststehend verspätete Klage liegt vor, aber die
      gehörige Fortsetzung (`klageGehoerigFortgesetzt`) oder die Rechtzeitigkeit der Klage (fortdauerndes
      Hindernis, offenes Ende in `letzterTag`) ist offen; ob die Klage unterbricht, ist nicht entschieden (AP 177). -/
  | klageFortsetzungOffen
  /-- § 1494 Abs 3: Die Grundfrist ist abgelaufen, aber das Hindernis dauert noch an; der Wegfall
      steht nicht fest, die Verjährung ist daher offen (nie still `verjaehrt`). -/
  | hindernisDauertAn
  /-- Der Tag liegt nach dem frühen und nicht nach dem späten Ende von `letzterTag` (Karfreitag): ob
      verjährt ist, ist offen. -/
  | fristendeOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Stand`: `klageFortsetzungOffen` liegt unterhalb jedes Standes. -/
def Stand.Verfeinert (s s' : Stand) : Prop :=
  s = .klageFortsetzungOffen ∨ s = s'

/-- Stand der Verjährung am Tag `heute`. -/
def stand (v : Sachverhalt) (heute : Tag) : Stand :=
  match klageWirkt v with
  | .ja => .durchKlageUnterbrochen
  | .offen => .klageFortsetzungOffen
  | .nein =>
      match letzterTag v with
      | some e => if heute ≤ e.frueh then .laeuft else if e.spaet < heute then .verjaehrt else .fristendeOffen
      | none => if heute ≤ grundEnde v then .laeuft else .hindernisDauertAn

/-- Ausgang eines Verfahrens über die Forderung. -/
inductive Ausgang where
  /-- Nicht verjährt (oder durch Klage unterbrochen): Die Verjährung steht dem Anspruch nicht entgegen. -/
  | nichtVerjaehrt
  /-- Verjährt und vom Schuldner eingewendet: Die Forderung ist abzuweisen. -/
  | verjaehrtUndEingewendet
  /-- Verjährt, aber nicht eingewendet (oder auf die Einrede verzichtet): Das Gericht nimmt nach
      § 1501 keinen Bedacht darauf. -/
  | verjaehrtNichtEingewendet
  /-- § 1497 (OGH RS0034849): Die Frist ist überschritten, eine nicht unstatthafte Klage wurde erhoben,
      aber die gehörige Fortsetzung (`klageGehoerigFortgesetzt`) oder die Rechtzeitigkeit der Klage
      (fortdauerndes Hindernis, offenes Ende in `letzterTag`) ist offen; ob die
      Forderung verjährt ist oder durch Klage unterbrochen wurde, ist nicht entschieden (AP 177). -/
  | klageFortsetzungOffen
  /-- § 1494 Abs 3: Die Grundfrist ist überschritten, aber das Hindernis dauert noch an; die
      Verjährung steht nicht fest (offen, nie still verjährt). -/
  | hindernisDauertAn
  /-- Wie `Stand.fristendeOffen`: ob die Frist am Tag `heute` abgelaufen ist, ist offen. -/
  | fristendeOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ausgang`: `klageFortsetzungOffen` liegt unterhalb jedes Ausgangs. -/
def Ausgang.Verfeinert (a a' : Ausgang) : Prop :=
  a = .klageFortsetzungOffen ∨ a = a'

/-- § 1501 mit § 1451 und § 1497: Verjährung wirkt nur auf Einwendung. `verzichtNachEintritt`: Der
    Schuldner hat nach Eintritt der Verjährung auf die Einrede verzichtet (RS0032386, RS0032401). Läuft
    die Frist am Tag `heute` noch, steht `nichtVerjaehrt` unabhängig von einer offenen Klagefortsetzung
    fest; nach Fristende ergibt eine offene Klagefortsetzung `klageFortsetzungOffen`, ein fortdauerndes
    Hindernis `hindernisDauertAn`. -/
def ausgang (v : Sachverhalt) (heute : Tag) (eingewendet verzichtNachEintritt : Bool) : Ausgang :=
  match stand v heute with
  | .verjaehrt => if eingewendet && !verzichtNachEintritt then .verjaehrtUndEingewendet
                  else .verjaehrtNichtEingewendet
  | .hindernisDauertAn => .hindernisDauertAn
  | .klageFortsetzungOffen =>
      match letzterTag v with
      | some e => if heute ≤ e.frueh then .nichtVerjaehrt else .klageFortsetzungOffen
      | none => if heute ≤ grundEnde v then .nichtVerjaehrt else .klageFortsetzungOffen
  | .fristendeOffen => .fristendeOffen
  | _ => .nichtVerjaehrt

/-! ## § 1502: Verzicht im Voraus und längere Fristen -/

/-- Ergebnis der Prüfung einer Verjährungsvereinbarung. -/
inductive Vereinbarung where
  /-- Nach § 1502 unwirksam. -/
  | unwirksam
  /-- Vom Verbot des § 1502 nicht erfasst (kürzere oder gleich lange Frist). Ob sie sonst wirksam ist,
      ist **nicht** geprüft. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 1502: Ein Verzicht im Voraus und eine längere als die gesetzliche Frist (in Jahren) sind
    unwirksam. -/
def vereinbarung (gesetzlich vereinbart : Nat) (verzichtImVoraus : Bool) : Vereinbarung :=
  if verzichtImVoraus || gesetzlich < vereinbart then .unwirksam else .nichtErfasst

/-! ## Sätze -/

/-- Befund (§ 6 AHG mit § 1489): Ohne Aufforderung, ohne Rechtskraft, ohne strafbare Handlung, wenn die drei Jahre nicht nach den zehn Jahren enden und der Schaden seit dem 30. April 2020
    bekanntgeworden ist (sonst verlängert § 2 1. COVID-19-JuBG), endet die Frist des AHG vor der Verschiebung an einem freien Tag am selben Tag wie die Frist nach § 1489 Satz 1: drei Jahre
    nach der Kenntnis. -/
theorem ahg_ohne_hemmung_ist_1489 (v : AHG.Haftung.Verjaehrung) (d : Datum) (r : Grundlagen.Fristende.Regel) (k : Grundlagen.Fristende.Fristkalender) (kf b g : Bool)
    (hk : v.kenntnis = some d) (ha : v.aufforderung = none) (h10 : (plusJahre d 3).toTag ≤ (plusJahre v.entstehung 10).toTag)
    (h20 : AHG.Haftung.covidBis ≤ d.toTag) :
    AHG.Haftung.grundEnde v 0 r k kf false b false g = endeNach Frist.schadenersatz.jahre d := by
  have h0 : ∀ t, AHG.Haftung.covidTage r k kf g d.toTag t = 0 := fun t => by
    have h : AHG.Haftung.covidBis - max d.toTag (AHG.Haftung.covidVon - 1) = 0 :=
      Nat.sub_eq_zero_of_le (Nat.le_trans h20 (Nat.le_max_left _ _))
    unfold AHG.Haftung.covidTage
    repeat' split
    all_goals first | exact h | rfl
  have h3 : AHG.Haftung.mitHemmung v r k kf b g d.toTag ((plusJahre d 3).toTag + 0) = (plusJahre d 3).toTag := by
    simp [AHG.Haftung.mitHemmung, ha, h0]
  have h10' := AHG.Haftung.mitHemmung_nie_frueher v r k kf b g v.entstehung.toTag ((plusJahre v.entstehung 10).toTag + 0)
  unfold AHG.Haftung.grundEnde
  simp only [hk, h3, Bool.false_eq_true, ite_false]
  show min _ _ = (plusJahre d 3).toTag
  exact Nat.min_eq_left (Nat.le_trans h10 (Nat.le_trans (Nat.le_add_right _ _) h10'))

/-- Hilfssatz: `letzterTag` und `grundEnde` lesen nur Frist, Beginn, Anerkenntnisse, Hindernis und Regel. -/
theorem letzterTag_congr {v v' : Sachverhalt} (hf : v.frist = v'.frist) (hb : v.beginn = v'.beginn)
    (ha : v.anerkenntnisse = v'.anerkenntnisse) (hw : v.hindernis = v'.hindernis) (hr : v.regel = v'.regel) :
    letzterTag v = letzterTag v' ∧ grundEnde v = grundEnde v' := by
  have hv : verschoben v = verschoben v' := by
    funext kf t; simp [verschoben, hr]
  have hm : endeNachAnerkenntnisMit v = endeNachAnerkenntnisMit v' := by
    funext kf m; simp [endeNachAnerkenntnisMit, hv, hf, hb, ha]
  have he : endeRechnerisch v = endeRechnerisch v' := by
    funext kf; simp only [endeRechnerisch, hm, hw]
  exact ⟨by simp only [letzterTag, he, hv], by simp only [grundEnde, endeNachAnerkenntnis, hv, hm]⟩

/-- **Satz (Monotonie von `klageWirkt`, AP 177).** -/
theorem klageWirkt_mono {v v' : Sachverhalt} (h : v.Verfeinert v') :
    Grundlagen.Wertung.Wertung.Verfeinert (klageWirkt v) (klageWirkt v') := by
  obtain ⟨hf, hb, ha, hw, hk, hgf, hu, hr⟩ := h
  have ⟨hl, hg⟩ := letzterTag_congr hf hb ha hw hr
  unfold klageWirkt
  rw [← hk, ← hl, ← hg, ← hu]
  cases v.klage with
  | none => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  | some k =>
    cases v.klageUnstatthaft with
    | true => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
    | false =>
      cases letzterTag v with
      | some e =>
        exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hgf
      | none =>
        exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hgf

/-- **Satz (bestimmt bleibt bestimmt, `klageWirkt`, AP 177).** -/
theorem klageWirkt_bestimmt_bleibt {v v' : Sachverhalt} (h : v.Verfeinert v')
    (hb : klageWirkt v ≠ .offen) : klageWirkt v' = klageWirkt v :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (klageWirkt_mono h) hb).symm

/-- **Satz (offene Klagefortsetzung wirkt nie unterbrechend, AP 177):** Bleibt
    `klageGehoerigFortgesetzt` offen, liefert `klageWirkt` nie `ja`. -/
theorem klageWirkt_offen_nie_ja (v : Sachverhalt) (ho : v.klageGehoerigFortgesetzt = .offen) :
    klageWirkt v ≠ .ja := by
  unfold klageWirkt
  cases v.klage with
  | none => simp
  | some k =>
    cases v.klageUnstatthaft with
    | true => simp
    | false =>
      rw [ho]
      cases letzterTag v with
      | some e =>
        cases h : e.rechtzeitig k <;> simp [h, Grundlagen.Wertung.Wertung.und]
      | none =>
        by_cases hle : k ≤ grundEnde v <;>
          simp [hle, Grundlagen.Wertung.Wertung.und]

/-- **Satz (Monotonie von `stand`, AP 177).** -/
theorem stand_mono {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag) :
    (stand v heute).Verfeinert (stand v' heute) := by
  have hkw := klageWirkt_mono h
  obtain ⟨hf, hb, ha, hw, _, _, _, hr⟩ := h
  have ⟨hl, hg⟩ := letzterTag_congr hf hb ha hw hr
  unfold stand Stand.Verfeinert
  rw [← hl, ← hg]
  rcases hkw with ho | heq
  · simp [ho]
  · simp [← heq]

/-- **Satz (bestimmt bleibt bestimmt, `stand`, AP 177).** -/
theorem stand_bestimmt_bleibt {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag)
    (hb : stand v heute ≠ .klageFortsetzungOffen) : stand v' heute = stand v heute := by
  rcases stand_mono h heute with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- **Satz (offene Klagefortsetzung unterbricht in `stand` nie, AP 177).** -/
theorem stand_offen_nie_unterbrochen (v : Sachverhalt) (heute : Tag)
    (ho : v.klageGehoerigFortgesetzt = .offen) :
    stand v heute ≠ .durchKlageUnterbrochen := by
  have hnja := klageWirkt_offen_nie_ja v ho
  unfold stand
  cases hkw : klageWirkt v with
  | ja => exact absurd hkw hnja
  | offen => simp
  | nein =>
    dsimp only
    cases letzterTag v <;> dsimp only <;> repeat' split
    all_goals simp

/-- **Satz (Monotonie von `ausgang`, AP 177).** -/
theorem ausgang_mono {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag)
    (eingewendet verzichtNachEintritt : Bool) :
    (ausgang v heute eingewendet verzichtNachEintritt).Verfeinert
      (ausgang v' heute eingewendet verzichtNachEintritt) := by
  have hs := stand_mono h heute
  obtain ⟨hf, hb, ha, hw, _, _, _, hr⟩ := h
  have ⟨hl, hg⟩ := letzterTag_congr hf hb ha hw hr
  unfold ausgang Ausgang.Verfeinert
  rw [← hl, ← hg]
  rcases hs with ho | heq
  · simp only [ho]
    cases he : letzterTag v with
    | some e =>
      by_cases hle : heute ≤ e.frueh
      · simp only [hle, ↓reduceIte]
        have hnv : stand v' heute = .laeuft ∨ stand v' heute = .durchKlageUnterbrochen ∨
            stand v' heute = .klageFortsetzungOffen := by
          unfold stand
          cases klageWirkt v' <;> simp [← hl, he, hle]
        rcases hnv with hst | hst | hst <;> simp [hst]
      · simp [hle]
    | none =>
      by_cases hle : heute ≤ grundEnde v
      · simp only [hle, ↓reduceIte]
        have hnv : stand v' heute = .laeuft ∨ stand v' heute = .durchKlageUnterbrochen ∨
            stand v' heute = .klageFortsetzungOffen := by
          unfold stand
          cases klageWirkt v' <;> simp [← hl, ← hg, he, hle]
        rcases hnv with hst | hst | hst <;> simp [hst]
      · simp [hle]
  · simp [← heq]

/-- **Satz (bestimmt bleibt bestimmt, `ausgang`, AP 177).** -/
theorem ausgang_bestimmt_bleibt {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag)
    (eingewendet verzichtNachEintritt : Bool)
    (hb : ausgang v heute eingewendet verzichtNachEintritt ≠ .klageFortsetzungOffen) :
    ausgang v' heute eingewendet verzichtNachEintritt =
      ausgang v heute eingewendet verzichtNachEintritt := by
  rcases ausgang_mono h heute eingewendet verzichtNachEintritt with ho | heq
  · exact absurd ho hb
  · exact heq.symm

/-- Befund (§ 1497): Eine Klage wirkt nur, wenn sie spätestens am frühen Ende von `letzterTag` (oder bei
    fortdauerndem Hindernis spätestens am Ende der Grundfrist) erhoben wurde. -/
theorem klage_wirkt_nur_rechtzeitig (v : Sachverhalt) (h : klageWirkt v = .ja) :
    ∃ k, v.klage = some k ∧
      match letzterTag v with
      | some e => k ≤ e.frueh
      | none => k ≤ grundEnde v := by
  unfold klageWirkt at h
  cases hk : v.klage with
  | none => simp [hk] at h
  | some k =>
    simp only [hk] at h
    cases hu : v.klageUnstatthaft with
    | true => simp [hu] at h
    | false =>
      simp only [hu, Bool.false_eq_true, ↓reduceIte] at h
      cases he : letzterTag v with
      | some e =>
        simp only [he] at h
        refine ⟨k, rfl, ?_⟩
        show k ≤ e.frueh
        cases e with
        | am t =>
          by_cases hle : k ≤ t
          · exact hle
          · simp [Ende.rechtzeitig, hle, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und] at h
        | offen f s =>
          by_cases hle : k ≤ f
          · exact hle
          · cases hgf : v.klageGehoerigFortgesetzt <;> by_cases hs : s < k <;>
              simp [Ende.rechtzeitig, hle, hs, hgf, Grundlagen.Wertung.Wertung.und] at h
      | none =>
        simp only [he] at h
        by_cases hle : k ≤ grundEnde v
        · exact ⟨k, rfl, hle⟩
        · cases hgf : v.klageGehoerigFortgesetzt <;>
            simp [hle, hgf, Grundlagen.Wertung.Wertung.und] at h

/-- Befund (§ 1497 Satz 1): Verjährt ist nur, wenn keine wirksame Klage vorliegt (`klageWirkt v = .nein`)
    und auch das späte Ende von `letzterTag` überschritten ist. -/
theorem verjaehrt_nur_ohne_klage (v : Sachverhalt) (heute : Tag) (h : stand v heute = .verjaehrt) :
    klageWirkt v = .nein ∧ ∃ e, letzterTag v = some e ∧ e.frueh < heute ∧ e.spaet < heute := by
  unfold stand at h
  cases hkw : klageWirkt v with
  | ja => simp [hkw] at h
  | offen => simp [hkw] at h
  | nein =>
    simp only [hkw] at h
    cases he : letzterTag v with
    | none =>
      simp only [he] at h
      split at h <;> simp at h
    | some e =>
      simp only [he] at h
      by_cases h2 : heute ≤ e.frueh
      · simp [h2] at h
      · by_cases h3 : e.spaet < heute
        · exact ⟨rfl, e, rfl, Nat.lt_of_not_le h2, h3⟩
        · simp [h2, h3] at h

/-- Befund: Ist die Forderung am Tag `heute` verjährt, ist sie es an jedem späteren Tag (ohne dass sich
    der Sachverhalt ändert). -/
theorem verjaehrt_bleibt (v : Sachverhalt) (heute heute' : Tag) (h : heute ≤ heute')
    (hv : stand v heute = .verjaehrt) : stand v heute' = .verjaehrt := by
  obtain ⟨h1, e, he, h2, h3⟩ := verjaehrt_nur_ohne_klage v heute hv
  have h4 : ¬ heute' ≤ e.frueh := Nat.not_le.mpr (Nat.lt_of_lt_of_le h2 h)
  have h5 : e.spaet < heute' := Nat.lt_of_lt_of_le h3 h
  simp [stand, h1, he, h4, h5]

/-- Befund (§ 1494 Abs 3): Solange ein Hindernis andauert (`Hindernis.dauertAn`), ist die Forderung nie
    verjährt (weder in `stand` noch in `ausgang`), auch nach Ablauf der Grundfrist. -/
theorem dauertAn_nie_verjaehrt (v : Sachverhalt) (heute : Tag) (hd : v.hindernis = .dauertAn) :
    stand v heute ≠ .verjaehrt ∧
    ∀ e z, ausgang v heute e z ≠ .verjaehrtUndEingewendet ∧
      ausgang v heute e z ≠ .verjaehrtNichtEingewendet := by
  have he : letzterTag v = none := by simp [letzterTag, endeRechnerisch, hd]
  have hs : stand v heute ≠ .verjaehrt := by
    unfold stand
    cases klageWirkt v <;> simp [he]
    split <;> simp
  refine ⟨hs, fun e z => ?_⟩
  unfold ausgang
  cases hst : stand v heute with
  | verjaehrt => exact absurd hst hs
  | hindernisDauertAn => simp
  | klageFortsetzungOffen =>
    simp only [he]
    split <;> simp
  | fristendeOffen => simp
  | laeuft => simp
  | durchKlageUnterbrochen => simp

/-- Befund (§ 1501): Ohne Einwendung des Schuldners wird die Forderung nie wegen Verjährung abgewiesen. -/
theorem ohne_einwendung_nie_abgewiesen (v : Sachverhalt) (heute : Tag) (verzicht : Bool) :
    ausgang v heute false verzicht ≠ .verjaehrtUndEingewendet := by
  unfold ausgang
  split
  · simp
  · simp
  · cases letzterTag v <;> dsimp only <;> split <;> simp
  · simp
  · simp

/-- Befund (§ 1501): Eine Abweisung wegen Verjährung setzt voraus, dass die Forderung verjährt ist und
    der Schuldner sich ohne Verzicht auf sie beruft. -/
theorem abweisung_braucht_einwendung (v : Sachverhalt) (heute : Tag) (e z : Bool)
    (h : ausgang v heute e z = .verjaehrtUndEingewendet) :
    stand v heute = .verjaehrt ∧ e = true ∧ z = false := by
  unfold ausgang at h
  split at h
  · rename_i hs
    refine ⟨hs, ?_⟩
    cases e <;> cases z <;> simp at h ⊢
  · simp at h
  · split at h <;> split at h <;> simp at h
  · simp at h
  · simp at h

/-- Befund (§ 1494 Abs 3): Die Hemmung (Ablaufhemmung) verkürzt die Frist nie. -/
theorem hemmung_nie_verkuerzt (v : Sachverhalt) (w : Datum) :
    ∃ e0 ew, ende { v with hindernis := .keines } = some e0 ∧
      ende { v with hindernis := .weggefallen w } = some ew ∧ e0 ≤ ew := by
  exact ⟨_, _, rfl, rfl, Nat.le_max_left _ _⟩

/-- Befund (§ 1494 Abs 3): Mit Hemmung endet die Frist nicht vor zwei Jahren nach Wegfall des
    Hindernisses. -/
theorem hemmung_zwei_jahre (v : Sachverhalt) (w : Datum) :
    ∃ ew, ende { v with hindernis := .weggefallen w } = some ew ∧ endeNach 2 w ≤ ew := by
  exact ⟨_, rfl, Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)⟩

/-- Befund (§ 1497): Ein Anerkenntnis nach dem verschobenen Ende der Frist (ohne Hindernis) ändert das
    Ende nicht: es belebt die verjährte Forderung im Modell nicht. -/
theorem anerkenntnis_nach_ablauf_wirkungslos (v : Sachverhalt) (a : Datum)
    (h0 : v.anerkenntnisse = []) (hw : v.hindernis = .keines)
    (h : verschoben v false (endeNach v.frist.jahre v.beginn) < a.toTag) :
    ende { v with anerkenntnisse := [a] } = ende v := by
  have : ¬ a.toTag ≤ verschoben { v with anerkenntnisse := [a] } false (endeNach v.frist.jahre v.beginn) :=
    Nat.not_le.mpr h
  simp only [verschoben] at this
  simp [verschoben, ende, endeRechnerisch, endeNachAnerkenntnisMit, hw, h0, this]

/-- Befund (§ 1497): Ein Anerkenntnis, das spätestens am rechnerischen Endtag abgegeben wird, lässt die
    Frist neu beginnen: Das neue Ende ist `endeNach` ab dem Anerkenntnis. -/
theorem anerkenntnis_rechtzeitig (v : Sachverhalt) (a : Datum)
    (hw : v.hindernis = .keines)
    (h : a.toTag ≤ endeNach v.frist.jahre v.beginn) :
    ende { v with anerkenntnisse := [a] } = some (endeNach v.frist.jahre a) := by
  have : a.toTag ≤ verschoben { v with anerkenntnisse := [a] } false (endeNach v.frist.jahre v.beginn) :=
    Nat.le_trans h (verschiebe_nie_frueher _ _ _ _)
  simp only [verschoben] at this
  simp [verschoben, ende, endeRechnerisch, endeNachAnerkenntnisMit, hw, this]

example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
           anerkenntnisse := [⟨2026, 12, 8⟩] }
    = ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines } :=
  anerkenntnis_nach_ablauf_wirkungslos
    { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    ⟨2026, 12, 8⟩ rfl rfl (by decide)

example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
           anerkenntnisse := [⟨2026, 12, 5⟩] } = some (endeNach 3 ⟨2026, 12, 5⟩) :=
  anerkenntnis_rechtzeitig
    { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    ⟨2026, 12, 5⟩ rfl (by decide)

example :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
                             klageGehoerigFortgesetzt := .ja, klage := some (tagNr 2026 12 7) }
    ∃ k, v.klage = some k ∧
      match letzterTag v with
      | some e => k ≤ e.frueh
      | none => k ≤ grundEnde v :=
  klage_wirkt_nur_rechtzeitig _ (by decide)

example :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    klageWirkt v = .nein ∧ ∃ e, letzterTag v = some e ∧ e.frueh < tagNr 2026 12 8 ∧ e.spaet < tagNr 2026 12 8 :=
  verjaehrt_nur_ohne_klage _ _ (by decide)

/-! ## Ende an einem freien Tag -/

/-- Befund (§ 903 Satz 3, Art 5): Das frühe Ende von `letzterTag` liegt nie vor dem rechnerischen. -/
theorem letzterTag_nie_vor_rechnerisch (v : Sachverhalt) (t : Tag) (e : Ende)
    (ht : ende v = some t) (he : letzterTag v = some e) : t ≤ e.frueh := by
  have hf : ∀ a b : Tag, (Ende.aus a b).frueh = a := by
    intro a b; unfold Ende.aus; split <;> rfl
  unfold ende at ht
  simp only [letzterTag, ht, Option.bind_some, Option.map_eq_some_iff] at he
  obtain ⟨_, _, rfl⟩ := he
  rw [hf]; exact verschiebe_nie_frueher _ _ _ _

example : tagNr 2026 12 5 ≤ (Ende.am (tagNr 2026 12 7)).frueh :=
  letzterTag_nie_vor_rechnerisch
    { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    (tagNr 2026 12 5) (.am (tagNr 2026 12 7)) (by decide) (by decide)

/-- **Samstag:** Beginn am 5. Dezember 2023, drei Jahre enden rechnerisch am Samstag, 5. Dezember 2026. Die
    Klage am Montag, 7. Dezember, wirkt noch (bei gehöriger Fortsetzung), die am Dienstag nicht (der 8. ist
    ein Feiertag, aber das Ende war schon der Montag). Ohne Verschiebung (`regel := .keine`, etwa nach
    abweichender Vereinbarung) wäre schon der Montag zu spät. -/
theorem samstag_klage_am_montag :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
                             klageGehoerigFortgesetzt := .ja }
    ende v = some (tagNr 2026 12 5) ∧ letzterTag v = some (.am (tagNr 2026 12 7)) ∧
    klageWirkt { v with klage := some (tagNr 2026 12 7) } = .ja ∧
    klageWirkt { v with klage := some (tagNr 2026 12 8) } = .nein ∧
    klageWirkt { v with klage := some (tagNr 2026 12 7), regel := .keine } = .nein ∧
    stand v (tagNr 2026 12 7) = .laeuft ∧ stand v (tagNr 2026 12 8) = .verjaehrt := by
  decide

/-- **Karfreitag:** Drei Jahre ab dem 26. März 2024 enden am Karfreitag 2027. Ohne ihn ist das der letzte
    Tag, mit ihm der Dienstag nach Ostern; dazwischen ist alles offen. -/
theorem karfreitag_ende_offen :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2024, 3, 26⟩, hindernis := .keines,
                             klageGehoerigFortgesetzt := .ja }
    letzterTag v = some (.offen (tagNr 2027 3 26) (tagNr 2027 3 30)) ∧
    stand v (tagNr 2027 3 26) = .laeuft ∧ stand v (tagNr 2027 3 30) = .fristendeOffen ∧
    ausgang v (tagNr 2027 3 30) true false = .fristendeOffen ∧
    stand v (tagNr 2027 3 31) = .verjaehrt ∧
    klageWirkt { v with klage := some (tagNr 2027 3 30) } = .offen ∧
    klageWirkt { v with klage := some (tagNr 2027 3 31) } = .nein := by
  decide

/-- **Anerkenntnis nach dem Samstag-Ende:** Am Sonntag oder Montag läuft die Frist noch, das Anerkenntnis
    unterbricht; am Dienstag nicht mehr. Fällt das Ende auf den Karfreitag, ist ein Anerkenntnis am Dienstag
    nach Ostern in seiner Wirkung offen. -/
theorem anerkenntnis_bis_zum_verschobenen_ende :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    ende { v with anerkenntnisse := [⟨2026, 12, 6⟩] } = some (tagNr 2029 12 6) ∧
    ende { v with anerkenntnisse := [⟨2026, 12, 7⟩] } = some (tagNr 2029 12 7) ∧
    ende { v with anerkenntnisse := [⟨2026, 12, 8⟩] } = some (tagNr 2026 12 5) ∧
    stand { v with beginn := ⟨2024, 3, 26⟩, anerkenntnisse := [⟨2027, 3, 30⟩] } (tagNr 2027 3 31)
      = .fristendeOffen := by
  decide

/-- **Anerkenntnis während der Ablaufhemmung** (§§ 1494 Abs 3, 1497): Hindernis am 1. Jänner 2026
    weggefallen, die Frist läuft bis Jänner 2028; ein Anerkenntnis am 1. Juni 2027 lässt drei Jahre neu
    beginnen. -/
theorem anerkenntnis_waehrend_ablaufhemmung :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩,
                             hindernis := .weggefallen ⟨2026, 1, 1⟩, anerkenntnisse := [⟨2027, 6, 1⟩] }
    ende v = some (tagNr 2030 6 1) ∧ stand v (tagNr 2028 6 1) = .laeuft := by
  decide

/-- Lesart beim Anerkenntnis während des Hindernisses (1. Juni 2025, Wegfall 1. Jänner 2026): Das Modell endet am
    1. Juni 2028; nach der Gegenlesart (neue Frist ab dem Wegfall) erst am 1. Jänner 2029. -/
example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .weggefallen ⟨2026, 1, 1⟩,
           anerkenntnisse := [⟨2025, 6, 1⟩] } = some (tagNr 2028 6 1) ∧
    tagNr 2028 6 1 < endeNach 3 ⟨2026, 1, 1⟩ := by
  decide

/-- Lesart beim Anerkenntnis am freien Tag (Sonntag, 6. Dezember 2026): Ohne die Verlängerung (wie nach der
    Gegenlesart) bliebe es beim Ende am 5. Dezember 2026. -/
example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
           anerkenntnisse := [⟨2026, 12, 6⟩], regel := .keine } = some (tagNr 2026 12 5) := by
  decide

/-- Befund (§ 1502): Eine längere als die gesetzliche Frist ist nie wirksam vereinbar. -/
theorem verlaengerung_nie_wirksam (g n : Nat) (z : Bool) (h : g < n) :
    vereinbarung g n z = .unwirksam := by
  simp [vereinbarung, h]

/-- Befund (§ 1502): Ein Verzicht im Voraus ist nie wirksam, auch bei kürzerer Frist. -/
theorem verzicht_im_voraus_nie_wirksam (g n : Nat) :
    vereinbarung g n true = .unwirksam := by
  simp [vereinbarung]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Werkleistung in einem Gewerbebetrieb, vollendet am 20. November 2023. Ohne Anerkenntnis und
    Klage läuft die Frist am 20. November 2026 ab (Klage am Endtag noch rechtzeitig, wenn gehörig
    fortgesetzt, `klageGehoerigFortgesetzt := .ja`; bleibt die Fortsetzung offen, meldet das Modell
    `klageFortsetzungOffen`, während bei noch laufender Frist `ausgang` bereits `nichtVerjaehrt` liefert);
    am 5. Dezember 2026 ist verjährt. Wendet der Schuldner nicht ein, spricht das Gericht trotzdem zu
    (§ 1501). -/
theorem werk_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩, hindernis := .keines }
    ende v = some (tagNr 2026 11 20) ∧
    stand v (tagNr 2026 11 20) = .laeuft ∧ stand v (tagNr 2026 11 21) = .verjaehrt ∧
    stand { v with klage := some (tagNr 2026 11 20), klageGehoerigFortgesetzt := .ja }
      (tagNr 2026 12 5) = .durchKlageUnterbrochen ∧
    stand { v with klage := some (tagNr 2026 11 20) } (tagNr 2026 12 5) = .klageFortsetzungOffen ∧
    ausgang { v with klage := some (tagNr 2026 11 20) } (tagNr 2026 12 5) true false
      = .klageFortsetzungOffen ∧
    ausgang { v with klage := some (tagNr 2026 11 20) } (tagNr 2026 11 20) true false
      = .nichtVerjaehrt ∧
    stand { v with klage := some (tagNr 2026 11 21) } (tagNr 2026 12 5) = .verjaehrt ∧
    stand { v with klage := some (tagNr 2026 11 10), klageGehoerigFortgesetzt := .nein }
      (tagNr 2026 12 5) = .verjaehrt ∧
    stand { v with klage := some (tagNr 2026 11 10), klageUnstatthaft := true }
      (tagNr 2026 12 5) = .verjaehrt ∧
    ausgang v (tagNr 2026 12 5) true false = .verjaehrtUndEingewendet ∧
    ausgang v (tagNr 2026 12 5) false false = .verjaehrtNichtEingewendet ∧
    ausgang v (tagNr 2026 12 5) true true = .verjaehrtNichtEingewendet ∧
    ausgang v (tagNr 2026 11 20) true false = .nichtVerjaehrt := by
  decide

/-- Nicht-Leerheit von `klageWirkt_bestimmt_bleibt`, `stand_bestimmt_bleibt`, `ausgang_bestimmt_bleibt`,
    `klageWirkt_offen_nie_ja` und `stand_offen_nie_unterbrochen`. -/
example :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩,
                             hindernis := .keines, klage := some (tagNr 2026 11 21) }
    let v' : Sachverhalt := { v with klageGehoerigFortgesetzt := .ja }
    klageWirkt v' = klageWirkt v ∧
    stand v' (tagNr 2026 12 5) = stand v (tagNr 2026 12 5) ∧
    ausgang v' (tagNr 2026 12 5) true false = ausgang v (tagNr 2026 12 5) true false := by
  intro v v'
  have hv : v.Verfeinert v' :=
    ⟨rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl⟩
  exact ⟨klageWirkt_bestimmt_bleibt hv (by decide),
         stand_bestimmt_bleibt hv _ (by decide),
         ausgang_bestimmt_bleibt hv _ _ _ (by decide)⟩

example :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩,
                             hindernis := .keines, klage := some (tagNr 2026 11 10) }
    klageWirkt v ≠ .ja ∧ stand v (tagNr 2026 12 5) ≠ .durchKlageUnterbrochen := by
  intro v
  exact ⟨klageWirkt_offen_nie_ja v rfl, stand_offen_nie_unterbrochen v _ rfl⟩

/-- Beispiele: Anerkenntnis (etwa Ratenzahlung) am 15. September 2026, also vor dem Ende der Frist am
    20. November 2026, verlängert das Ende auf den 15. September 2029; ein Anerkenntnis am
    1. Dezember 2026 (nach dem Ende) nicht; zwei Anerkenntnisse nacheinander verlängern zweimal;
    das Recht eines Minderjährigen ohne Vertreter, der am 1. Jänner 2026 handlungsfähig wird, hält die
    Frist rechnerisch bis 1. Jänner 2028 offen (letzter Tag: 3. Jänner). -/
theorem anerkenntnis_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩, hindernis := .keines }
    ende { v with anerkenntnisse := [⟨2026, 9, 15⟩] } = some (tagNr 2029 9 15) ∧
    ende { v with anerkenntnisse := [⟨2026, 12, 1⟩] } = some (tagNr 2026 11 20) ∧
    ende { v with anerkenntnisse := [⟨2025, 5, 3⟩, ⟨2028, 5, 3⟩] } = some (tagNr 2031 5 3) ∧
    ende { v with hindernis := .weggefallen ⟨2026, 1, 1⟩ } = some (tagNr 2028 1 1) ∧
    ende { v with hindernis := .weggefallen ⟨2023, 12, 1⟩ } = some (tagNr 2026 11 20) ∧
    stand { v with anerkenntnisse := [⟨2026, 9, 15⟩] } (tagNr 2026 12 5) = .laeuft := by
  decide

/-- Beispiele zu `Hindernis.dauertAn` (§ 1494 Abs 3, beidseitig um das Ende der Grundfrist):
    Bis einschließlich 20. November 2026 läuft die Frist ohnehin (`.laeuft`, `.nichtVerjaehrt`);
    ab 21. November 2026 steht das Ende wegen des fortdauernden Hindernisses nicht fest (`ende = none`,
    `stand = .hindernisDauertAn`, `ausgang = .hindernisDauertAn`), nie still `.verjaehrt`. Eine
    Klage in der Grundfrist wirkt (bei gehöriger Fortsetzung), eine Klage danach bleibt offen. -/
theorem hindernis_dauertAn_beidseitig :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩, hindernis := .dauertAn }
    ende v = none ∧
    stand v (tagNr 2026 11 20) = .laeuft ∧
    ausgang v (tagNr 2026 11 20) true false = .nichtVerjaehrt ∧
    stand v (tagNr 2026 11 21) = .hindernisDauertAn ∧
    ausgang v (tagNr 2026 11 21) true false = .hindernisDauertAn ∧
    klageWirkt { v with klage := some (tagNr 2026 11 20), klageGehoerigFortgesetzt := .ja } = .ja ∧
    klageWirkt { v with klage := some (tagNr 2026 11 21), klageGehoerigFortgesetzt := .ja } = .offen ∧
    klageWirkt { v with klage := some (tagNr 2026 11 21), klageGehoerigFortgesetzt := .nein } = .nein := by
  decide

/-- Beispiele: Dreißig Jahre für andere Rechte, drei Jahre für Annuitäten und Schadenersatz;
    § 1502: zehn Jahre statt drei sind unwirksam, ein Verzicht im Voraus ebenso, zwei Jahre statt drei
    sind vom Verbot nicht erfasst. -/
theorem fristen_und_vereinbarung :
    Frist.dreissig.jahre = 30 ∧ Frist.rueckstaendig.jahre = 3 ∧ Frist.geschaeftlicheForderung.jahre = 3 ∧
    Frist.anfechtung.jahre = 3 ∧ Frist.schadenersatz.jahre = 3 ∧
    vereinbarung 3 10 false = .unwirksam ∧ vereinbarung 3 3 true = .unwirksam ∧
    vereinbarung 3 2 false = .nichtErfasst ∧ vereinbarung 3 3 false = .nichtErfasst := by
  decide

end AustrianLawLean.ABGB.Verjaehrung

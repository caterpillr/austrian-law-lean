import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ABGB.VerjaehrungKlage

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
Abgefragt am 24. Dezember 2026, nur in den Rechtssätzen: Norm § 1497 mit ‚Anerkenntnis‘ 44 Treffer (mit ‚Anerkenn*‘ 59), Norm § 903 mit
‚Verjährung‘ einer (mit ‚Verjährung*‘ vier). Gelesen sind die Trefferlisten, die lange Rechtssätze kürzen. Kein Eintrag sagt dort, ob ein Anerkenntnis
nach dem rechnerischen, aber vor dem verschobenen Ende die Verjährung unterbricht.

* **OGH 1 Ob 55/13i** (11. April 2013, Volltext gelesen; Klage, Ende an einem Sonntag): § 903 Satz 3 und Art 5 EuFrÜb seien »eine Ablaufhemmung«,
  eine solche Frist werde »dahin verlängert, dass sie den nächstfolgenden Werktag einschließt«; die Gerichtsanhängigkeit trete »erst mit dem
  Einlangen der Klage bei Gericht ein«. Zum Anerkenntnis sagt die Entscheidung nichts.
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
  `samstag_klage_am_montag`):** `klageWirkt`, `stand` und `ausgang` rechnen mit `letzterTag`: Samstag, Sonntag und Feiertag schieben ihn auf den
  nächsten Werktag (Art 5 EuFrÜb neben § 903 Satz 3 ABGB, Belege im Kopf von `Grundlagen.Fristende`). Am Karfreitag bleiben zwei Enden
  (`karfreitag_ende_offen`).
* **Anerkenntnis bis zum verschobenen Ende (`anerkenntnis_bis_zum_verschobenen_ende`):** Endet die Frist an einem freien Tag, unterbricht auch ein
  Anerkenntnis bis zum nächsten Werktag. Das ist eine **Lesart** (Anwendung von Art 5 EuFrÜb auf § 1497, gestützt auf die »Ablaufhemmung« in
  1 Ob 55/13i). Gegenlesart: Art 5 verlängert nur für eine Handlung des Berechtigten.
* **Ein Anerkenntnis verkürzt nie (`anerkenntnis_verkuerzt_nie`, `reihenfolge_ohne_bedeutung`):** § 1497 unterbricht nur. Ein Anerkenntnis vor dem
  Beginn lässt das Ende, wo es ist; die Reihenfolge der Eingabe ändert nichts.
* **Anerkenntnis während des Hindernisses (`anerkenntnis_waehrend_hindernis`):** Ob die neue Frist sofort oder erst mit dem Wegfall läuft (§ 1494
  Abs 1 und 2), ist nicht entschieden; zwischen beiden Enden ist das Ergebnis offen.
* **Frühjahr 2020 (`covid_wie_klagefrist`):** § 2 1. COVID-19-JuBG verlängert eine laufende Frist um höchstens 40 Tage; gerechnet wird mit
  `AHG.Haftung.covidTage` wie in `ABGB.VerjaehrungKlage`.
* **AHG und PHG: gleiche Dreijahresfrist, nicht dieselbe Frist ohne Kenntnis
  (`ahg_ohne_hemmung_ist_1489`):** Ohne Aufforderung, ohne Rechtskraft, ohne strafbare Handlung, ab Kenntnis
  seit dem 30. April 2020 (davor verlängert § 2 1. COVID-19-JuBG) und solange die drei Jahre nicht nach den zehn enden, endet die Frist des § 6 AHG rechnerisch mit der des § 1489 Satz 1:
  drei Jahre nach Kenntnis. § 6 AHG begrenzt sie aber mit zehn Jahren ab der Entstehung des Schadens
  (auch bei später Kenntnis, RS0130160), § 1489 Satz 2 mit dreißig Jahren. Das PHG verweist über § 14 nur
  für die Verjährung auf § 1489 (zusätzlich erlischt der Anspruch nach zehn Jahren, § 13 PHG).
* **Weitere Sätze:** Ein Anerkenntnis nach Ablauf belebt nichts (`anerkenntnis_nach_ablauf_wirkungslos`, höchstens ein Verzicht auf die Einrede,
  `verzichtNachEintritt`); eine verspätete, nicht gehörig fortgesetzte oder unstatthafte Klage hält nichts auf (`klage_wirkt_nur_rechtzeitig`); ohne
  Einwendung keine Abweisung (`ohne_einwendung_nie_abgewiesen`, § 1501); die Ablaufhemmung kürzt nie (`hemmung_nie_verkuerzt`); bei
  fortdauerndem Hindernis ist nie `verjaehrt` (`dauertAn_nie_verjaehrt`); eine längere Frist oder ein Verzicht im Voraus ist unwirksam
  (`verlaengerung_nie_wirksam`, § 1502; eine kürzere Frist ist `nichtErfasst`, nicht ‚erlaubt‘).

**Annahmen:** (0) Der Rahmen der Verschiebung ist das Feld `Sachverhalt.regel` (Voreinstellung `Regel.zivilrecht`; eine abweichende Vereinbarung
oder ein abweichendes Gesetz wählt der Aufrufer mit `.keine` oder `.abgb903`). Feiertage sind die des § 7 Abs 2 ARG (`argKalender`), der
Karfreitag ist offen. (1) Den Fristbeginn (`beginn`) bestimmt der Aufrufer nach § 1486 (RS0034206) oder § 1489. (2) Die Frist endet nach § 902
Abs 2 (`plusJahre`, `fristende_beispiele`), die Rechtsfolgen treten nach § 903 Satz 2 mit Ablauf von `letzterTag` ein. (3) Anerkenntnisse dürfen in
beliebiger Reihenfolge angegeben werden; das Modell ordnet sie nach dem Datum, und jedes verschiebt das Ende höchstens nach hinten. (4) § 1494
Abs 3 ist eine Untergrenze (Wegfall plus zwei Jahre); angenommen ist, dass das Hindernis während der laufenden Frist bestand. Ein Anerkenntnis
zwischen Beginn und Wegfall lässt die Frist sofort (früheres Ende) oder erst mit dem Wegfall (späteres Ende) neu laufen. Bei fortdauerndem
Hindernis steht kein Ende fest (`ende = none`); den nach Abs 1 und 2 verschobenen Beginn gibt der Aufrufer als `beginn` an. (5) Die Tageszählung
beginnt 2000: Endet die Frist rechnerisch vorher, gibt das Modell keine Antwort (`letzterTag = none`, `Stand.nichtGerechnet`); Klage- und
Stichtage als Tageszahl sind erst ab dem 1. Jänner 2001 von Tagen vor 2000 zu unterscheiden (`vor_2000_keine_antwort`). Beginn und Anerkenntnisse
vor 2000 werden als Datum richtig gerechnet.

## Wertungen (AP 177)

Das Wertungsfeld `Sachverhalt.klageGehoerigFortgesetzt` (§ 1497 ABGB: „die Klage gehörig fortgesetzt
wird“; nach OGH RS0034849 ist eine gehörige Fortsetzung „nicht anzunehmen, wenn der Kläger eine
ungewöhnliche Untätigkeit an den Tag legt“, wobei „vor allem auf die Gründe Bedacht zu nehmen“ ist;
früher `Bool := true`, eine stille Annahme der
gehörigen Fortsetzung) hat jetzt den Typ `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`.

`klageWirkt` liefert `Grundlagen.Wertung.Wertung`: Ohne Klage, nach dem spätesten Ende von `letzterTag` oder bei rechtskräftiger
Unstatthaftigkeit steht `nein` auch bei offener Fortsetzung fest. In `stand` steht `klageFortsetzungOffen` für eine nicht verneinte Klagewirkung
bei nicht bejahter Fortsetzung; ist die Fortsetzung `ja` und nur die Rechtzeitigkeit offen, steht `fristendeOffen` (`klageWirkt_mono`,
`stand_mono`, `ausgang_mono` und ihre Folgerungen).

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
* Verschiebung des Endtags und Frühjahr 2020 bei den Funktionen, die nur mit `endeNach` rechnen (`ABGB.VerjaehrungHemmung`: Hemmung,
  Judikatschuld, Gewährleistung), Zustellung und Einlangen der Klage (Rechtshängigkeit), Streitverkündung.
* Karfreitag bis 2011: Bis zur Aufhebung des Hemmungsgesetzes BGBl Nr 37/1961 (31. Dezember 2011) verschob auch der
  Karfreitag das Ende (Kopf von `ABGB.VerjaehrungHemmung`). Das Modell antwortet für solche Enden `offen`.
* Fortdauerndes Hindernis (`Hindernis.dauertAn`): Ein Anerkenntnis nach der Grundfrist wird nicht berücksichtigt; die
  Antwort bleibt offen, auch wo das Anerkenntnis die Rechtzeitigkeit sichern würde.
* Mehrere Schuldner, Solidarität, Bürgschaft; Verzicht nach Eintritt der Verjährung nur als Bool.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1451, 1478 bis 1480, 1486, 1487, 1489, 1494, 1497, 1501, 1502 ABGB, §§ 902, 903, Art 5 EuFrÜb, OGH RS0034206, RS0032394, RS0034477, RS0032401, RS0034849 | `ahg_ohne_hemmung_ist_1489`, `klage_wirkt_nur_rechtzeitig`, `ohne_einwendung_nie_abgewiesen`, `ABGB.Verjaehrung.hemmung_nie_verkuerzt`, `anerkenntnis_nach_ablauf_wirkungslos`, `letzterTag_nie_vor_rechnerisch`, `samstag_klage_am_montag`, `anerkenntnis_bis_zum_verschobenen_ende`, `anerkenntnis_verkuerzt_nie`, `reihenfolge_ohne_bedeutung`, `covid_wie_klagefrist`, `vor_2000_keine_antwort`, `verlaengerung_nie_wirksam`, `klageWirkt_bestimmt_bleibt`, `klageWirkt_offen_nie_ja`, `stand_bestimmt_bleibt`, `ABGB.Verjaehrung.ausgang_bestimmt_bleibt`, `dauertAn_nie_verjaehrt` (verbleibendes `Bool` mit Voreinstellung: Verfahrensparameter `ABGB.Verjaehrung.Sachverhalt.klageUnstatthaft` `false` = permissiv für die Unterbrechung)

namespace AustrianLawLean.ABGB.Verjaehrung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Fristende (Regel Ende argKalender verschiebe_nie_frueher aus_frueh aus_spaet)
open AustrianLawLean.AHG.Haftung (covidTage covidVon covidBis)
open AustrianLawLean.Grundlagen.MaterielleFrist (spaetestens)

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
      in beliebiger Reihenfolge. -/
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

/-- Ordnet `a` in eine nach dem Datum geordnete Liste ein. -/
def einordnen (a : Datum) : List Datum → List Datum
  | [] => [a]
  | b :: l => if Grundlagen.Datum.le a b then a :: b :: l else b :: einordnen a l

/-- Die Anerkenntnisse in zeitlicher Reihenfolge. -/
def chronologisch (l : List Datum) : List Datum := l.foldr einordnen []

/-- Rechnerisches Ende der Frist, die am Tag `s` neu zu laufen beginnt, mit den Tagen des § 2 1. COVID-19-JuBG; `spaet` wählt die
    Lesart mit dem späteren Ende. `0`: Die Frist endet vor dem Jahr 2000, die Tageszählung erfasst sie nicht. -/
def periode (v : Sachverhalt) (spaet : Bool) (s : Datum) : Tag :=
  let e := plusJahre s v.frist.jahre
  if e.jahr < 2000 then 0
  else e.toTag + covidTage v.regel (argKalender .offen) spaet spaet s.toTag e.toTag

/-- § 1494 Abs 3: zwei Jahre nach Wegfall des Hindernisses am Tag `w`; ob die Tage des § 2 1. COVID-19-JuBG dazukommen, ist nicht
    entschieden (nur im späteren Ende). `0`: vor dem Jahr 2000. -/
def mindestEnde (v : Sachverhalt) (spaet : Bool) (w : Datum) : Tag :=
  let z := plusJahre w 2
  if z.jahr < 2000 then 0
  else z.toTag + (if spaet then covidTage v.regel (argKalender .offen) true true w.toTag z.toTag else 0)

/-- **Lesart** zum Anerkenntnis während des Hindernisses (nur im späteren Ende): Die neue Frist läuft erst ab dem Wegfall. -/
def neubeginnAbWegfall (v : Sachverhalt) (spaet : Bool) (a : Datum) : Tag :=
  if spaet then
    match v.hindernis with
    | .weggefallen w => if Grundlagen.Datum.le v.beginn a && Grundlagen.Datum.lt a w then periode v spaet w else 0
    | _ => 0
  else 0

/-- Stand der Rechnung: `alt` ist das späteste rechnerische Ende als Datum (gebraucht, solange es vor 2000 liegt), `ende` das späteste
    Ende als Tageszahl (`0`: noch keines ab 2000). -/
structure Lauf where
  alt : Datum
  ende : Tag

/-- Läuft die Frist beim Anerkenntnis `a` noch: bis zum verschobenen Ende, nach § 1494 Abs 3 jedenfalls bis `mindestens`. -/
def laeuftNoch (v : Sachverhalt) (spaet : Bool) (mindestens : Tag) (s : Lauf) (a : Datum) : Bool :=
  let bis := max s.ende mindestens
  if bis = 0 then Grundlagen.Datum.le a (if spaet then spaetestens s.alt else s.alt)
  else decide (a.jahr < 2000) || decide (a.toTag ≤ verschoben v spaet bis)

/-- § 1497 Satz 1: Läuft die Frist beim Anerkenntnis noch, beginnt eine Frist derselben Länge neu (Anwendung von RS0032394 für die
    dreijährigen Fristen). Das Ende rückt nie nach vorne. -/
def schritt (v : Sachverhalt) (spaet : Bool) (mindestens : Tag) (s : Lauf) (a : Datum) : Lauf :=
  if laeuftNoch v spaet mindestens s a then
    let neu := plusJahre a v.frist.jahre
    ⟨if Grundlagen.Datum.le s.alt neu then neu else s.alt, max s.ende (max (periode v spaet a) (neubeginnAbWegfall v spaet a))⟩
  else s

/-- Die Rechnung über alle Anerkenntnisse in zeitlicher Reihenfolge. -/
def lauf (v : Sachverhalt) (spaet : Bool) (mindestens : Tag) : Lauf :=
  (chronologisch v.anerkenntnisse).foldl (schritt v spaet mindestens)
    ⟨plusJahre v.beginn v.frist.jahre, periode v spaet v.beginn⟩

/-- `0` heißt: vor dem Jahr 2000, keine Antwort. -/
def ab2000 (t : Tag) : Option Tag := if t = 0 then none else some t

/-- Rechnerisches Ende in einer der beiden Lesarten (`spaet`: Karfreitag frei, Tage des § 2 1. COVID-19-JuBG im Zweifel, Neubeginn erst mit
    dem Wegfall). Nach weggefallenem Hindernis zählen Anerkenntnisse auch während der Ablaufhemmung (§ 1494 Abs 3). -/
def endeRechnerisch (v : Sachverhalt) (spaet : Bool) : Option Tag :=
  match v.hindernis with
  | .keines => ab2000 (lauf v spaet 0).ende
  | .weggefallen w => ab2000 (max (lauf v spaet 0).ende
      (max (lauf v spaet (mindestEnde v spaet w)).ende (mindestEnde v spaet w)))
  | .dauertAn => none

/-- **Rechnerisches** Ende der Frist in der Lesart mit dem früheren Ende, nicht an einen Werktag verschoben (dafür `letzterTag`). `none`:
    Das Hindernis dauert noch an, oder die Frist endet vor dem Jahr 2000. -/
def ende (v : Sachverhalt) : Option Tag := endeRechnerisch v false

/-- **§ 903 Satz 3 ABGB, Art 5 EuFrÜb:** Letzter Tag, an dem die Forderung noch nicht verjährt ist: das
    rechnerische Ende, an einem freien Tag der nächste Werktag; `offen`, wenn die beiden Lesarten verschiedene Tage ergeben.
    `none` wie `ende`. -/
def letzterTag (v : Sachverhalt) : Option Ende :=
  (endeRechnerisch v false).bind fun f =>
    (endeRechnerisch v true).map fun s => Ende.aus (verschoben v false f) (verschoben v true s)

/-- Bei fortdauerndem Hindernis: das verschobene Ende der Grundfrist, bis zu dem die Frist jedenfalls läuft (`0`: vor 2000). -/
def grundEnde (v : Sachverhalt) : Tag :=
  if (lauf v false 0).ende = 0 then 0 else verschoben v false (lauf v false 0).ende

/-- Ab diesem Tag (1. Jänner 2001) ist eine Tageszahl von einem Datum vor 2000 zu unterscheiden (`Datum.toTag` zählt dort nur den Tag
    im Jahr). -/
def eindeutigAb : Tag := tagNr 2001 1 1

/-- § 1497 Satz 1 zweiter Teil und Satz 2: Die Klage unterbricht die Verjährung, wenn sie vor dem
    Verlauf der Frist erhoben und gehörig fortgesetzt wird und nicht rechtskräftig für unstatthaft
    erklärt wird (`Grundlagen.Wertung.Wertung`). Fehlt eine Klage, war sie verspätet oder rechtskräftig
    unstatthaft, steht `nein` auch bei offenem `klageGehoerigFortgesetzt` fest; bei fortdauerndem
    Hindernis (`dauertAn`) ist eine Klage innerhalb der Grundfrist sicher rechtzeitig, danach offen.
    Ein Klagetag vor `eindeutigAb` oder ein Fristende vor 2000 bleibt offen. -/
def klageWirkt (v : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  match v.klage with
  | none => .nein
  | some k =>
      if v.klageUnstatthaft then .nein
      else
        Grundlagen.Wertung.Wertung.und
          (if k < eindeutigAb then .offen
            else
              match letzterTag v with
              | some e => e.rechtzeitig k
              | none => if k ≤ grundEnde v then .ja else .offen)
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
  /-- § 1497 (OGH RS0034849): Eine nicht unstatthafte, nicht feststehend verspätete Klage liegt vor, und die
      gehörige Fortsetzung (`klageGehoerigFortgesetzt`) ist nicht bejaht; ob die Klage unterbricht, ist nicht entschieden (AP 177). -/
  | klageFortsetzungOffen
  /-- § 1494 Abs 3: Die Grundfrist ist abgelaufen, aber das Hindernis dauert noch an; der Wegfall
      steht nicht fest, die Verjährung ist daher offen (nie still `verjaehrt`). -/
  | hindernisDauertAn
  /-- Ob verjährt ist, ist offen: Der Tag liegt zwischen den beiden Enden von `letzterTag` (Karfreitag, Anerkenntnis während des
      Hindernisses, Frühjahr 2020), oder eine gehörig fortgesetzte Klage ist nicht sicher rechtzeitig. -/
  | fristendeOffen
  /-- Die Frist endet vor 2000, oder der Stichtag liegt vor 2001 und nach dem Ende: keine Antwort. -/
  | nichtGerechnet
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Stand`: `klageFortsetzungOffen` liegt unterhalb jedes Standes. -/
def Stand.Verfeinert (s s' : Stand) : Prop :=
  s = .klageFortsetzungOffen ∨ s = s'

/-- Stand nach dem Ablauf der Frist allein, ohne Klage. -/
def fristStand (v : Sachverhalt) (heute : Tag) : Stand :=
  match letzterTag v with
  | some e =>
      if heute ≤ e.frueh then .laeuft
      else if heute < eindeutigAb then .nichtGerechnet
      else if e.spaet < heute then .verjaehrt else .fristendeOffen
  | none =>
      if v.hindernis = .dauertAn then (if heute ≤ grundEnde v then .laeuft else .hindernisDauertAn)
      else .nichtGerechnet

/-- Ist die Rechtzeitigkeit einer gehörig fortgesetzten Klage offen, ist aus `verjaehrt` `fristendeOffen`. -/
def Stand.mitOffenerKlage : Stand → Stand
  | .verjaehrt => .fristendeOffen
  | s => s

/-- Stand der Verjährung am Tag `heute`. -/
def stand (v : Sachverhalt) (heute : Tag) : Stand :=
  match klageWirkt v with
  | .ja => .durchKlageUnterbrochen
  | .offen =>
      if v.klageGehoerigFortgesetzt = .ja then (fristStand v heute).mitOffenerKlage else .klageFortsetzungOffen
  | .nein => fristStand v heute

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
      aber die gehörige Fortsetzung (`klageGehoerigFortgesetzt`) ist nicht bejaht; ob die
      Forderung verjährt ist oder durch Klage unterbrochen wurde, ist nicht entschieden (AP 177). -/
  | klageFortsetzungOffen
  /-- § 1494 Abs 3: Die Grundfrist ist überschritten, aber das Hindernis dauert noch an; die
      Verjährung steht nicht fest (offen, nie still verjährt). -/
  | hindernisDauertAn
  /-- Wie `Stand.fristendeOffen`: ob verjährt ist, ist offen. -/
  | fristendeOffen
  /-- Wie `Stand.nichtGerechnet`: keine Antwort. -/
  | nichtGerechnet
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
      | none =>
          if v.hindernis = .dauertAn ∧ heute ≤ grundEnde v then .nichtVerjaehrt else .klageFortsetzungOffen
  | .fristendeOffen => .fristendeOffen
  | .nichtGerechnet => .nichtGerechnet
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
    unfold AHG.Haftung.covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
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
  cases v; cases v'
  dsimp only at hf hb ha hw hr
  subst hf hb ha hw hr
  exact ⟨rfl, rfl⟩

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
    | false => exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hgf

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
      have h : ∀ w : Grundlagen.Wertung.Wertung, w.und .offen ≠ .ja := by
        intro w; cases w <;> simp [Grundlagen.Wertung.Wertung.und]
      rw [ho]
      exact h _

/-- Hilfssatz: Verfeinert sich nur eine offene Fortsetzung nicht, sind die Sachverhalte gleich. -/
theorem verfeinert_gleich_oder_offen {v v' : Sachverhalt} (h : v.Verfeinert v') :
    v = v' ∨ v.klageGehoerigFortgesetzt = .offen := by
  obtain ⟨hf, hb, ha, hw, hk, hgf, hu, hr⟩ := h
  rcases hgf with ho | he
  · exact Or.inr ho
  · left
    cases v; cases v'
    dsimp only at hf hb ha hw hk he hu hr
    subst hf hb ha hw hk he hu hr
    rfl

/-- Hilfssatz: `fristStand` hängt nicht an der Klage. -/
theorem fristStand_congr {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag) :
    fristStand v heute = fristStand v' heute := by
  obtain ⟨hf, hb, ha, hw, _, _, _, hr⟩ := h
  have ⟨hl, hg⟩ := letzterTag_congr hf hb ha hw hr
  unfold fristStand
  rw [← hl, ← hg, ← hw]

/-- Hilfssatz: `fristStand` liefert nie `klageFortsetzungOffen`. -/
theorem fristStand_ne_fortsetzung (v : Sachverhalt) (heute : Tag) : fristStand v heute ≠ .klageFortsetzungOffen := by
  unfold fristStand
  repeat' split
  all_goals simp

/-- **Satz (Monotonie von `stand`, AP 177).** -/
theorem stand_mono {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag) :
    (stand v heute).Verfeinert (stand v' heute) := by
  unfold Stand.Verfeinert
  rcases verfeinert_gleich_oder_offen h with rfl | ho
  · exact Or.inr rfl
  cases hk : klageWirkt v with
  | ja => exact absurd hk (klageWirkt_offen_nie_ja v ho)
  | offen =>
    left
    simp [stand, hk, ho]
  | nein =>
    right
    have hk' : klageWirkt v' = .nein := by
      rw [klageWirkt_bestimmt_bleibt h (by rw [hk]; decide), hk]
    simp [stand, hk, hk', fristStand_congr h heute]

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
  have hf : fristStand v heute ≠ .durchKlageUnterbrochen := by
    unfold fristStand
    repeat' split
    all_goals simp
  unfold stand
  cases hkw : klageWirkt v with
  | ja => exact absurd hkw hnja
  | offen => simp [ho]
  | nein => exact hf

/-- **Satz (Monotonie von `ausgang`, AP 177).** -/
theorem ausgang_mono {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag)
    (eingewendet verzichtNachEintritt : Bool) :
    (ausgang v heute eingewendet verzichtNachEintritt).Verfeinert
      (ausgang v' heute eingewendet verzichtNachEintritt) := by
  unfold Ausgang.Verfeinert
  rcases verfeinert_gleich_oder_offen h with rfl | ho
  · exact Or.inr rfl
  have hfc := fristStand_congr h heute
  obtain ⟨hf, hb, ha, hw, _, _, _, hr⟩ := id h
  have ⟨hl, hg⟩ := letzterTag_congr hf hb ha hw hr
  cases hk : klageWirkt v with
  | ja => exact absurd hk (klageWirkt_offen_nie_ja v ho)
  | nein =>
    right
    have hk' : klageWirkt v' = .nein := by
      rw [klageWirkt_bestimmt_bleibt h (by rw [hk]; decide), hk]
    have hs : stand v heute = stand v' heute := by simp [stand, hk, hk', hfc]
    have hn : stand v heute ≠ .klageFortsetzungOffen := by
      simp only [stand, hk]; exact fristStand_ne_fortsetzung v heute
    unfold ausgang
    rw [← hs]
    split <;> first | rfl | (rename_i heq; exact absurd heq hn)
  | offen =>
    have hs : stand v heute = .klageFortsetzungOffen := by simp [stand, hk, ho]
    -- Bei bejahtem `nichtVerjaehrt` läuft die Frist, also auch nach der Verfeinerung.
    have hlaeuft : fristStand v' heute = .laeuft →
        ausgang v' heute eingewendet verzichtNachEintritt = .nichtVerjaehrt := by
      intro hl'
      unfold ausgang stand
      cases hk' : klageWirkt v' with
      | ja => rfl
      | nein => simp [hl']
      | offen =>
        by_cases hja : v'.klageGehoerigFortgesetzt = .ja
        · simp [hja, hl', Stand.mitOffenerKlage]
        · have hfr : (match letzterTag v' with
              | some e => decide (heute ≤ e.frueh)
              | none => decide (v'.hindernis = .dauertAn ∧ heute ≤ grundEnde v')) = true := by
            unfold fristStand at hl'
            cases hlt : letzterTag v' with
            | some e =>
              simp only [hlt] at hl' ⊢
              by_cases h1 : heute ≤ e.frueh
              · simp [h1]
              · simp only [h1, ↓reduceIte] at hl'
                repeat' split at hl'
                all_goals simp at hl'
            | none =>
              simp only [hlt] at hl' ⊢
              by_cases h1 : v'.hindernis = .dauertAn
              · simp only [h1, ↓reduceIte] at hl'
                by_cases h2 : heute ≤ grundEnde v'
                · simp [h1, h2]
                · simp [h2] at hl'
              · simp [h1] at hl'
          simp only [hja, ↓reduceIte]
          cases hlt : letzterTag v' with
          | some e => simp only [hlt, decide_eq_true_eq] at hfr ⊢; simp [hfr]
          | none => simp only [hlt, decide_eq_true_eq] at hfr ⊢; simp [hfr]
    unfold ausgang
    rw [hs]
    cases hlt : letzterTag v with
    | some e =>
      by_cases hle : heute ≤ e.frueh
      · right
        simp only [hle, ↓reduceIte]
        refine (hlaeuft ?_).symm
        rw [← hfc]; simp [fristStand, hlt, hle]
      · left; simp [hle]
    | none =>
      by_cases hle : v.hindernis = .dauertAn ∧ heute ≤ grundEnde v
      · right
        simp only [hle, and_self, ↓reduceIte]
        refine (hlaeuft ?_).symm
        rw [← hfc]; simp [fristStand, hlt, hle.1, hle.2]
      · left; simp only [hle, ↓reduceIte]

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
      by_cases hv : k < eindeutigAb
      · cases hgf : v.klageGehoerigFortgesetzt <;> simp [hv, hgf, Grundlagen.Wertung.Wertung.und] at h
      simp only [hv, ↓reduceIte] at h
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
    klageWirkt v = .nein ∧ eindeutigAb ≤ heute ∧
      ∃ e, letzterTag v = some e ∧ e.frueh < heute ∧ e.spaet < heute := by
  have hm : ∀ s : Stand, s.mitOffenerKlage ≠ .verjaehrt := by
    intro s; cases s <;> simp [Stand.mitOffenerKlage]
  unfold stand at h
  cases hkw : klageWirkt v with
  | ja => simp [hkw] at h
  | offen =>
    simp only [hkw] at h
    split at h
    · exact absurd h (hm _)
    · simp at h
  | nein =>
    simp only [hkw] at h
    unfold fristStand at h
    cases he : letzterTag v with
    | none =>
      simp only [he] at h
      repeat' split at h
      all_goals simp at h
    | some e =>
      simp only [he] at h
      by_cases h2 : heute ≤ e.frueh
      · simp [h2] at h
      by_cases h4 : heute < eindeutigAb
      · simp [h2, h4] at h
      by_cases h3 : e.spaet < heute
      · exact ⟨rfl, Nat.le_of_not_lt h4, e, rfl, Nat.lt_of_not_le h2, h3⟩
      · simp [h2, h3, h4] at h

/-- Befund: Ist die Forderung am Tag `heute` verjährt, ist sie es an jedem späteren Tag (ohne dass sich
    der Sachverhalt ändert). -/
theorem verjaehrt_bleibt (v : Sachverhalt) (heute heute' : Tag) (h : heute ≤ heute')
    (hv : stand v heute = .verjaehrt) : stand v heute' = .verjaehrt := by
  obtain ⟨h1, h6, e, he, h2, h3⟩ := verjaehrt_nur_ohne_klage v heute hv
  have h4 : ¬ heute' ≤ e.frueh := Nat.not_le.mpr (Nat.lt_of_lt_of_le h2 h)
  have h5 : e.spaet < heute' := Nat.lt_of_lt_of_le h3 h
  have h7 : ¬ heute' < eindeutigAb := Nat.not_lt.mpr (Nat.le_trans h6 h)
  simp [stand, fristStand, h1, he, h4, h5, h7]

/-- Befund (§ 1494 Abs 3): Solange ein Hindernis andauert (`Hindernis.dauertAn`), ist die Forderung nie
    verjährt (weder in `stand` noch in `ausgang`), auch nach Ablauf der Grundfrist. -/
theorem dauertAn_nie_verjaehrt (v : Sachverhalt) (heute : Tag) (hd : v.hindernis = .dauertAn) :
    stand v heute ≠ .verjaehrt ∧
    ∀ e z, ausgang v heute e z ≠ .verjaehrtUndEingewendet ∧
      ausgang v heute e z ≠ .verjaehrtNichtEingewendet := by
  have he : letzterTag v = none := by simp [letzterTag, endeRechnerisch, hd]
  have hf : fristStand v heute ≠ .verjaehrt := by
    unfold fristStand
    simp only [he, hd, ↓reduceIte]
    split <;> simp
  have hs : stand v heute ≠ .verjaehrt := by
    unfold stand
    cases klageWirkt v with
    | ja => simp
    | nein => exact hf
    | offen =>
      dsimp only
      split
      · cases h : fristStand v heute <;> simp [Stand.mitOffenerKlage]
      · simp
  refine ⟨hs, fun e z => ?_⟩
  unfold ausgang
  cases hst : stand v heute with
  | verjaehrt => exact absurd hst hs
  | hindernisDauertAn => simp
  | klageFortsetzungOffen =>
    simp only [he]
    split <;> simp
  | fristendeOffen => simp
  | nichtGerechnet => simp
  | laeuft => simp
  | durchKlageUnterbrochen => simp

/-- Befund (§ 1501): Ohne Einwendung des Schuldners wird die Forderung nie wegen Verjährung abgewiesen. -/
theorem ohne_einwendung_nie_abgewiesen (v : Sachverhalt) (heute : Tag) (verzicht : Bool) :
    ausgang v heute false verzicht ≠ .verjaehrtUndEingewendet := by
  unfold ausgang
  repeat' split
  all_goals simp_all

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
  all_goals (repeat' split at h)
  all_goals simp at h

/-- Hilfssatz: Ein Anerkenntnis verschiebt das Ende nie nach vorne. -/
theorem schritt_nie_frueher (v : Sachverhalt) (spaet : Bool) (m : Tag) (s : Lauf) (a : Datum) :
    s.ende ≤ (schritt v spaet m s a).ende := by
  unfold schritt
  split
  · exact Nat.le_max_left _ _
  · exact Nat.le_refl _

/-- Hilfssatz: Die Rechnung endet nie vor dem Ende ohne Anerkenntnisse. -/
theorem periode_le_lauf (v : Sachverhalt) (spaet : Bool) (m : Tag) :
    periode v spaet v.beginn ≤ (lauf v spaet m).ende := by
  have h : ∀ (l : List Datum) (s : Lauf), s.ende ≤ (l.foldl (schritt v spaet m) s).ende := by
    intro l
    induction l with
    | nil => exact fun s => Nat.le_refl _
    | cons a l ih => exact fun s => Nat.le_trans (schritt_nie_frueher v spaet m s a) (ih _)
  exact h _ ⟨plusJahre v.beginn v.frist.jahre, periode v spaet v.beginn⟩

theorem ab2000_eq_some {t u : Tag} (h : ab2000 t = some u) : t = u ∧ u ≠ 0 := by
  unfold ab2000 at h
  split at h
  · cases h
  · cases h; exact ⟨rfl, by assumption⟩

theorem ab2000_mono {a b t : Tag} (h : ab2000 a = some t) (hab : a ≤ b) : ∃ u, ab2000 b = some u ∧ t ≤ u := by
  obtain ⟨rfl, ht⟩ := ab2000_eq_some h
  have hb : b ≠ 0 := fun hb => ht (Nat.le_zero.mp (hb ▸ hab))
  exact ⟨b, by simp [ab2000, hb], hab⟩

/-- Befund (§ 1497: „unterbrochen“): **Ein Anerkenntnis verkürzt nie.** Mit beliebigen Anerkenntnissen endet die Frist nicht früher als
    ohne. -/
theorem anerkenntnis_verkuerzt_nie (v : Sachverhalt) (t : Tag) (h : ende { v with anerkenntnisse := [] } = some t) :
    ∃ t', ende v = some t' ∧ t ≤ t' := by
  unfold ende endeRechnerisch at h ⊢
  cases hw : v.hindernis with
  | dauertAn => simp [hw] at h
  | keines =>
    simp only [hw] at h ⊢
    exact ab2000_mono h (periode_le_lauf v false 0)
  | weggefallen w =>
    simp only [hw] at h ⊢
    refine ab2000_mono h ?_
    have h1 := periode_le_lauf v false 0
    have h2 := periode_le_lauf v false (mindestEnde v false w)
    exact Nat.max_le.mpr ⟨Nat.le_trans h1 (Nat.le_max_left _ _), Nat.max_le.mpr
      ⟨Nat.le_trans h2 (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)),
        Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)⟩⟩

/-- Befund (§ 1494 Abs 3): Die Hemmung (Ablaufhemmung) verkürzt die Frist nie. -/
theorem hemmung_nie_verkuerzt (v : Sachverhalt) (w : Datum) (e0 : Tag)
    (h : ende { v with hindernis := .keines } = some e0) :
    ∃ ew, ende { v with hindernis := .weggefallen w } = some ew ∧ e0 ≤ ew := by
  exact ab2000_mono h (Nat.le_max_left _ _)

/-- Befund (§ 1494 Abs 3): Mit Hemmung endet die Frist nicht vor zwei Jahren nach Wegfall des
    Hindernisses (ab 2000). -/
theorem hemmung_zwei_jahre (v : Sachverhalt) (w : Datum) (ew : Tag) (h2000 : 2000 ≤ (plusJahre w 2).jahr)
    (h : ende { v with hindernis := .weggefallen w } = some ew) : endeNach 2 w ≤ ew := by
  have hm : endeNach 2 w ≤ mindestEnde { v with hindernis := .weggefallen w } false w := by
    simp [mindestEnde, Nat.not_lt.mpr h2000, endeNach]
  rw [← (ab2000_eq_some h).1]
  exact Nat.le_trans hm (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _))

/-- Befund (§ 1497): Ein Anerkenntnis nach dem verschobenen Ende der Frist (ohne Hindernis) ändert das
    Ende nicht: es belebt die verjährte Forderung im Modell nicht. -/
theorem anerkenntnis_nach_ablauf_wirkungslos (v : Sachverhalt) (a : Datum) (t : Tag)
    (h0 : v.anerkenntnisse = []) (hw : v.hindernis = .keines) (ht : ende v = some t) (ha : 2000 ≤ a.jahr)
    (h : verschoben v false t < a.toTag) :
    ende { v with anerkenntnisse := [a] } = ende v := by
  have hp : ende v = ab2000 (periode v false v.beginn) := by
    simp [ende, endeRechnerisch, hw, lauf, h0, chronologisch]
  obtain ⟨hpt, ht0⟩ := ab2000_eq_some (hp ▸ ht)
  rw [hp]
  have hs : lauf { v with anerkenntnisse := [a] } false 0
      = ⟨plusJahre v.beginn v.frist.jahre, periode v false v.beginn⟩ := by
    show schritt _ false 0 ⟨plusJahre v.beginn v.frist.jahre, periode v false v.beginn⟩ a = _
    have hv : verschoben { v with anerkenntnisse := [a] } false t = verschoben v false t := rfl
    have hl : laeuftNoch { v with anerkenntnisse := [a] } false 0
        ⟨plusJahre v.beginn v.frist.jahre, periode v false v.beginn⟩ a = false := by
      simp [laeuftNoch, hpt, ht0, Nat.not_lt.mpr ha, hv, Nat.not_le.mpr h]
    simp [schritt, hl]
  show endeRechnerisch _ false = _
  unfold endeRechnerisch
  rw [show ({ v with anerkenntnisse := [a] } : Sachverhalt).hindernis = Hindernis.keines from hw]
  show ab2000 (lauf { v with anerkenntnisse := [a] } false 0).ende = _
  rw [hs]

/-- Befund (§ 1497): Ein Anerkenntnis, das spätestens am rechnerischen Endtag abgegeben wird, lässt die
    Frist neu beginnen: Das neue Ende ist `endeNach` ab dem Anerkenntnis (ab dem 30. April 2020, ohne die Tage des § 2 1. COVID-19-JuBG). -/
theorem anerkenntnis_rechtzeitig (v : Sachverhalt) (a : Datum)
    (hw : v.hindernis = .keines)
    (hb : 2000 ≤ (plusJahre v.beginn v.frist.jahre).jahr) (hn : 2000 ≤ (plusJahre a v.frist.jahre).jahr)
    (hcb : covidBis ≤ v.beginn.toTag) (hca : covidBis ≤ a.toTag)
    (h : a.toTag ≤ endeNach v.frist.jahre v.beginn)
    (hm : endeNach v.frist.jahre v.beginn ≤ endeNach v.frist.jahre a)
    (h0 : endeNach v.frist.jahre v.beginn ≠ 0) :
    ende { v with anerkenntnisse := [a] } = some (endeNach v.frist.jahre a) := by
  have hc : ∀ (s : Datum) (t : Tag), covidBis ≤ s.toTag →
      covidTage v.regel (argKalender .offen) false false s.toTag t = 0 := by
    intro s t hs
    have h1 : covidBis - max s.toTag (covidVon - 1) = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans hs (Nat.le_max_left _ _))
    unfold covidTage AustrianLawLean.Grundlagen.HemmungFruehjahr2020.tageMit
    rw [h1, ite_self]
  have hp : periode v false v.beginn = endeNach v.frist.jahre v.beginn := by
    simp [periode, Nat.not_lt.mpr hb, hc _ _ hcb, endeNach]
  have hq : periode v false a = endeNach v.frist.jahre a := by
    simp [periode, Nat.not_lt.mpr hn, hc _ _ hca, endeNach]
  have hs : (lauf { v with anerkenntnisse := [a] } false 0).ende = endeNach v.frist.jahre a := by
    show (schritt { v with anerkenntnisse := [a] } false 0
      ⟨plusJahre v.beginn v.frist.jahre, periode v false v.beginn⟩ a).ende = _
    have hv : a.toTag ≤ verschoben { v with anerkenntnisse := [a] } false (endeNach v.frist.jahre v.beginn) :=
      Nat.le_trans h (verschiebe_nie_frueher _ _ _ _)
    have hq' : periode { v with anerkenntnisse := [a] } false a = endeNach v.frist.jahre a := hq
    have hn0 : neubeginnAbWegfall { v with anerkenntnisse := [a] } false a = 0 := rfl
    have hl : laeuftNoch { v with anerkenntnisse := [a] } false 0
        ⟨plusJahre v.beginn v.frist.jahre, endeNach v.frist.jahre v.beginn⟩ a = true := by
      have hmax : max (endeNach v.frist.jahre v.beginn) 0 = endeNach v.frist.jahre v.beginn := Nat.max_zero _
      simp only [laeuftNoch, hmax, h0, ↓reduceIte, Bool.or_eq_true, decide_eq_true_eq]
      exact Or.inr hv
    rw [hp]
    simp [schritt, hl, hq', hn0, Nat.max_eq_right hm]
  have h1 : endeNach v.frist.jahre a ≠ 0 := fun e => h0 (Nat.le_zero.mp (e ▸ hm))
  show endeRechnerisch _ false = _
  unfold endeRechnerisch
  rw [show ({ v with anerkenntnisse := [a] } : Sachverhalt).hindernis = Hindernis.keines from hw]
  show ab2000 (lauf { v with anerkenntnisse := [a] } false 0).ende = _
  rw [hs]
  simp [ab2000, h1]

example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
           anerkenntnisse := [⟨2026, 12, 8⟩] }
    = ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines } :=
  anerkenntnis_nach_ablauf_wirkungslos
    { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    ⟨2026, 12, 8⟩ (tagNr 2026 12 5) rfl rfl (by decide) (by decide) (by decide)

example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
           anerkenntnisse := [⟨2026, 12, 5⟩] } = some (endeNach 3 ⟨2026, 12, 5⟩) :=
  anerkenntnis_rechtzeitig
    { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    ⟨2026, 12, 5⟩ rfl (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)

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
    klageWirkt v = .nein ∧ eindeutigAb ≤ tagNr 2026 12 8 ∧
      ∃ e, letzterTag v = some e ∧ e.frueh < tagNr 2026 12 8 ∧ e.spaet < tagNr 2026 12 8 :=
  verjaehrt_nur_ohne_klage _ _ (by decide)

/-! ### Reihenfolge der Anerkenntnisse -/

theorem einordnen_vertauschbar (a b : Datum) (l : List Datum) :
    einordnen a (einordnen b l) = einordnen b (einordnen a l) := by
  have total : ∀ x y : Datum, Grundlagen.Datum.le x y = false → Grundlagen.Datum.le y x = true := by
    intro x y h
    simp only [Grundlagen.Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_imp, Bool.or_eq_true, Bool.and_eq_true,
      decide_eq_true_eq, decide_eq_false_iff_not, beq_iff_eq] at *
    omega
  have anti : ∀ x y : Datum, Grundlagen.Datum.le x y = true → Grundlagen.Datum.le y x = true → x = y := by
    intro x y h1 h2
    obtain ⟨j, m, t⟩ := x
    obtain ⟨j', m', t'⟩ := y
    simp only [Grundlagen.Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2
    have hj : j = j' := by omega
    have hm : m = m' := by omega
    have ht : t = t' := by omega
    subst hj hm ht; rfl
  have trans : ∀ x y z : Datum, Grundlagen.Datum.le x y = true → Grundlagen.Datum.le y z = true →
      Grundlagen.Datum.le x z = true := by
    intro x y z h1 h2
    simp only [Grundlagen.Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at *
    omega
  induction l with
  | nil =>
    by_cases hab : Grundlagen.Datum.le a b = true
    · by_cases hba : Grundlagen.Datum.le b a = true
      · rw [anti a b hab hba]
      · simp [einordnen, hab, hba]
    · have hba := total a b (by simpa using hab)
      simp [einordnen, hab, hba]
  | cons c l ih =>
    by_cases hab : Grundlagen.Datum.le a b = true
    · by_cases hba : Grundlagen.Datum.le b a = true
      · rw [anti a b hab hba]
      by_cases hbc : Grundlagen.Datum.le b c = true
      · have hac := trans a b c hab hbc
        simp [einordnen, hab, hba, hbc, hac]
      · by_cases hac : Grundlagen.Datum.le a c = true
        · simp [einordnen, hba, hbc, hac]
        · simp [einordnen, hbc, hac, ih]
    · have hba := total a b (by simpa using hab)
      by_cases hac : Grundlagen.Datum.le a c = true
      · have hbc := trans b a c hba hac
        simp [einordnen, hab, hba, hac, hbc]
      · by_cases hbc : Grundlagen.Datum.le b c = true
        · simp [einordnen, hab, hac, hbc]
        · simp [einordnen, hac, hbc, ih]

theorem chronologisch_perm {l l' : List Datum} (h : l.Perm l') : chronologisch l = chronologisch l' := by
  induction h with
  | nil => rfl
  | cons a _ ih => exact congrArg (einordnen a) ih
  | swap a b l => exact einordnen_vertauschbar _ _ _
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

/-- **Satz:** Die Reihenfolge, in der die Anerkenntnisse angegeben werden, ändert nichts. -/
theorem reihenfolge_ohne_bedeutung (v : Sachverhalt) (l : List Datum) (h : v.anerkenntnisse.Perm l) :
    letzterTag { v with anerkenntnisse := l } = letzterTag v ∧
    grundEnde { v with anerkenntnisse := l } = grundEnde v := by
  have hl : ∀ spaet m, lauf { v with anerkenntnisse := l } spaet m = lauf v spaet m := by
    intro spaet m
    unfold lauf
    rw [show chronologisch ({ v with anerkenntnisse := l } : Sachverhalt).anerkenntnisse
      = chronologisch v.anerkenntnisse from (chronologisch_perm h).symm]
    rfl
  have he : ∀ spaet, endeRechnerisch { v with anerkenntnisse := l } spaet = endeRechnerisch v spaet := by
    intro spaet
    unfold endeRechnerisch
    simp only [hl]
    rfl
  refine ⟨?_, ?_⟩
  · unfold letzterTag; simp only [he]; rfl
  · unfold grundEnde; simp only [hl]; rfl

/-- **Satz (§ 2 1. COVID-19-JuBG):** Ohne Anerkenntnis und Hindernis ist `letzterTag` das Ende, das auch `ABGB.VerjaehrungKlage` rechnet:
    Beide Module sagen zur Klage dasselbe. -/
theorem covid_wie_klagefrist (v : Sachverhalt) (h0 : v.anerkenntnisse = []) (hw : v.hindernis = .keines)
    (hr : v.regel = .zivilrecht) (hb : 2000 ≤ (plusJahre v.beginn v.frist.jahre).jahr)
    (hp : endeNach v.frist.jahre v.beginn ≠ 0) :
    letzterTag v = some (ABGB.VerjaehrungKlage.endeMitCovid (argKalender .offen) v.beginn.toTag
      (endeNach v.frist.jahre v.beginn)) := by
  have he : ∀ spaet, endeRechnerisch v spaet = some (endeNach v.frist.jahre v.beginn +
      covidTage .zivilrecht (argKalender .offen) spaet spaet v.beginn.toTag (endeNach v.frist.jahre v.beginn)) := by
    intro spaet
    have hn : periode v spaet v.beginn ≠ 0 := by
      unfold periode
      dsimp only
      rw [ite_eq_right (Nat.not_lt.mpr hb)]
      exact fun e => hp (Nat.eq_zero_of_add_eq_zero_right e)
    simp only [endeRechnerisch, hw, lauf, h0, chronologisch, List.foldr_nil, List.foldl_nil, ab2000, hn, ↓reduceIte]
    simp [periode, Nat.not_lt.mpr hb, hr, endeNach]
  simp only [letzterTag, he, Option.bind_some, Option.map_some, ABGB.VerjaehrungKlage.endeMitCovid, AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende,
    covidTage, Grundlagen.Fristende.Fristkalender.auswerten, argKalender, aus_frueh, aus_spaet, verschoben, hr]

/-- **Satz:** Vor 2000 gibt es keine Antwort: Ein Klagetag vor `eindeutigAb` wirkt nie sicher, und ohne `letzterTag` und ohne fortdauerndes
    Hindernis ist der Stand nie `verjaehrt`. -/
theorem vor_2000_keine_antwort (v : Sachverhalt) (heute : Tag) :
    (∀ k, v.klage = some k → k < eindeutigAb → klageWirkt v ≠ .ja) ∧
    (letzterTag v = none → stand v heute ≠ .verjaehrt) ∧
    (heute < eindeutigAb → stand v heute ≠ .verjaehrt) := by
  refine ⟨fun k hk h => ?_, fun hl h => ?_, fun hh h => ?_⟩
  · unfold klageWirkt
    cases hu : v.klageUnstatthaft <;> cases hg : v.klageGehoerigFortgesetzt <;>
      simp [hk, h, Grundlagen.Wertung.Wertung.und]
  · obtain ⟨_, _, e, he, _⟩ := verjaehrt_nur_ohne_klage v heute h
    rw [hl] at he; cases he
  · exact absurd (verjaehrt_nur_ohne_klage v heute h).2.1 (Nat.not_le.mpr hh)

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
    stand { v with klage := some (tagNr 2027 3 30) } (tagNr 2027 4 30) = .fristendeOffen ∧
    ausgang { v with klage := some (tagNr 2027 3 30) } (tagNr 2027 4 30) true false = .fristendeOffen ∧
    stand { v with klage := some (tagNr 2027 3 30), klageGehoerigFortgesetzt := .offen } (tagNr 2027 4 30)
      = .klageFortsetzungOffen ∧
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
    weggefallen. Zwei Jahre danach, rechnerisch Samstag, 1. Jänner 2028, ist Montag, der 3., der letzte Tag. Ein Anerkenntnis bis dahin
    lässt drei Jahre neu beginnen, eines am 4. Jänner nicht. -/
theorem anerkenntnis_waehrend_ablaufhemmung :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩,
                             hindernis := .weggefallen ⟨2026, 1, 1⟩ }
    letzterTag v = some (.am (tagNr 2028 1 3)) ∧
    stand v (tagNr 2028 1 3) = .laeuft ∧ stand v (tagNr 2028 1 4) = .verjaehrt ∧
    ende { v with anerkenntnisse := [⟨2027, 6, 1⟩] } = some (tagNr 2030 6 1) ∧
    ende { v with anerkenntnisse := [⟨2028, 1, 3⟩] } = some (tagNr 2031 1 3) ∧
    ende { v with anerkenntnisse := [⟨2028, 1, 4⟩] } = some (tagNr 2028 1 1) := by
  decide

/-- **Anerkenntnis während des Hindernisses** (1. Juni 2025, Wegfall 1. Jänner 2026): Läuft die neue Frist sofort, endet sie am 1. Juni
    2028; läuft sie ab dem Wegfall, am 1. Jänner 2029 (Neujahr, also am 2.). Dazwischen ist alles offen. -/
theorem anerkenntnis_waehrend_hindernis :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩,
                             hindernis := .weggefallen ⟨2026, 1, 1⟩, anerkenntnisse := [⟨2025, 6, 1⟩] }
    letzterTag v = some (.offen (tagNr 2028 6 1) (tagNr 2029 1 2)) ∧
    stand v (tagNr 2028 6 1) = .laeuft ∧ stand v (tagNr 2028 6 2) = .fristendeOffen ∧
    stand v (tagNr 2029 1 2) = .fristendeOffen ∧ stand v (tagNr 2029 1 3) = .verjaehrt ∧
    klageWirkt { v with klage := some (tagNr 2028 6 2), klageGehoerigFortgesetzt := .ja } = .offen ∧
    letzterTag { v with anerkenntnisse := [⟨2026, 1, 1⟩] } = some (.am (tagNr 2029 1 2)) := by
  decide

/-- **Ein Anerkenntnis verkürzt nie:** eines vor dem Beginn (1. Jänner 2020) ändert nichts; in falscher Reihenfolge angegebene werden
    nach dem Datum gerechnet (erst 2025, dann 2028). -/
theorem anerkenntnis_reihenfolge_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines }
    ende { v with anerkenntnisse := [⟨2020, 1, 1⟩] } = some (tagNr 2026 12 5) ∧
    ende { v with anerkenntnisse := [⟨2028, 5, 3⟩, ⟨2025, 5, 3⟩] } = some (tagNr 2031 5 3) ∧
    ende { v with anerkenntnisse := [⟨2025, 5, 3⟩, ⟨2028, 5, 3⟩] } = some (tagNr 2031 5 3) := by
  decide

/-- **Grundfrist bei fortdauerndem Hindernis an einem freien Tag:** Am Samstag, 5. Dezember 2026, endet sie erst am Montag, dem 7.; am
    Karfreitag, 26. März 2027, ist sie sicher nur bis zu diesem Tag. -/
theorem grundEnde_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .dauertAn,
                             klageGehoerigFortgesetzt := .ja }
    grundEnde v = tagNr 2026 12 7 ∧
    klageWirkt { v with klage := some (tagNr 2026 12 7) } = .ja ∧
    klageWirkt { v with klage := some (tagNr 2026 12 8) } = .offen ∧
    stand { v with klage := some (tagNr 2026 12 8) } (tagNr 2026 12 9) = .hindernisDauertAn ∧
    grundEnde { v with beginn := ⟨2024, 3, 26⟩ } = tagNr 2027 3 26 := by
  decide

/-- **Frühjahr 2020** (§ 2 1. COVID-19-JuBG), drei Jahre: Beginn davor (1. April 2017): 40 Tage länger, die Klage am 15. April 2020 ist
    rechtzeitig. Beginn im Zeitraum (1. April 2020): 29 Tage, letzter Tag 2. Mai 2023. Beginn danach (1. Mai 2020): nur der Feiertag.
    Anerkenntnis im Zeitraum (10. April 2020): 20 Tage, letzter Tag 2. Mai 2023. -/
theorem fruehjahr2020_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2017, 4, 1⟩, hindernis := .keines,
                             klageGehoerigFortgesetzt := .ja }
    letzterTag v = some (.am (tagNr 2020 5 11)) ∧
    klageWirkt { v with klage := some (tagNr 2020 4 15) } = .ja ∧
    klageWirkt { v with klage := some (tagNr 2020 5 12) } = .nein ∧
    letzterTag { v with beginn := ⟨2020, 4, 1⟩ } = some (.am (tagNr 2023 5 2)) ∧
    letzterTag { v with beginn := ⟨2020, 5, 1⟩ } = some (.am (tagNr 2023 5 2)) ∧
    ende { v with beginn := ⟨2020, 5, 1⟩ } = some (tagNr 2023 5 1) ∧
    letzterTag { v with anerkenntnisse := [⟨2020, 4, 10⟩] } = some (.am (tagNr 2023 5 2)) := by
  decide +kernel

/-- **Grenze 2000:** Eine Frist, die 1998 endet, wird nicht gerechnet, auch nicht bei später Klage; dreißig Jahre ab 1975 und ab 1995 werden
    richtig gerechnet (ab 1995 kommen 40 Tage des Frühjahrs 2020 dazu). Endet die Frist 2000, ist ein Klagetag 2000 nicht von 1999 zu unterscheiden (`offen`); ab 2001 wird gerechnet. -/
theorem grenze_2000_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨1995, 2, 10⟩, hindernis := .keines,
                             klageGehoerigFortgesetzt := .ja }
    ende v = none ∧ klageWirkt { v with klage := some (tagNr 1999 1 15) } = .offen ∧
    stand v (tagNr 2026 12 5) = .nichtGerechnet ∧
    stand { v with klage := some (tagNr 1999 1 15) } (tagNr 2026 12 5) = .nichtGerechnet ∧
    ende { v with frist := .dreissig } = some (tagNr 2025 3 22) ∧
    ende { v with frist := .dreissig, beginn := ⟨1975, 3, 3⟩ } = some (tagNr 2005 3 3) ∧
    ende { v with beginn := ⟨1996, 6, 3⟩, anerkenntnisse := [⟨1998, 6, 3⟩] } = some (tagNr 2001 6 3) ∧
    klageWirkt { v with beginn := ⟨1997, 6, 2⟩, klage := some (tagNr 2000 5 2) } = .offen ∧
    klageWirkt { v with beginn := ⟨1998, 6, 1⟩, klage := some (tagNr 2000 12 29) } = .offen ∧
    klageWirkt { v with beginn := ⟨1998, 6, 1⟩, klage := some (tagNr 2001 1 2) } = .ja ∧
    stand { v with beginn := ⟨1997, 6, 2⟩ } (tagNr 2000 6 5) = .nichtGerechnet ∧
    stand { v with beginn := ⟨1997, 6, 2⟩ } (tagNr 2001 1 1) = .verjaehrt := by
  decide +kernel

/-- **Zwei Jahre nach dem Wegfall im Frühjahr 2020:** Ob die 40 Tage dazukommen, ist offen; auch wenn die zwei Jahre rechnerisch am
    Samstag, 21. März 2020, enden. Endet alles vor 2000, gibt es kein Ende. -/
theorem mindestEnde_fruehjahr2020 :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2016, 1, 1⟩,
                             hindernis := .weggefallen ⟨2018, 4, 15⟩ }
    letzterTag v = some (.offen (tagNr 2020 4 15) (tagNr 2020 5 25)) ∧
    letzterTag { v with hindernis := .weggefallen ⟨2018, 3, 21⟩ }
      = some (.offen (tagNr 2020 3 23) (tagNr 2020 4 30)) ∧
    ende { v with beginn := ⟨1990, 1, 1⟩, hindernis := .weggefallen ⟨1995, 1, 1⟩ } = none := by
  decide +kernel

/-- Zum Neubeginn ab dem Wegfall: Ein Anerkenntnis vor dem Beginn verlängert auch im späteren Ende nichts, eines am Tag des Beginns
    schon. -/
theorem neubeginn_grenzen :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩,
                             hindernis := .weggefallen ⟨2026, 1, 1⟩ }
    letzterTag { v with anerkenntnisse := [⟨2020, 1, 1⟩] } = some (.am (tagNr 2028 1 3)) ∧
    letzterTag { v with anerkenntnisse := [⟨2023, 12, 5⟩] }
      = some (.offen (tagNr 2028 1 3) (tagNr 2029 1 2)) ∧
    letzterTag { v with beginn := ⟨2016, 1, 1⟩, hindernis := .weggefallen ⟨2017, 3, 21⟩,
                        anerkenntnisse := [⟨2016, 6, 1⟩] }
      = some (.offen (tagNr 2019 6 3) (tagNr 2020 4 30)) := by
  decide +kernel

/-- **Anerkenntnisse vor 2000:** am letzten rechnerischen Tag (10. Februar 1998) zählt es; zwei Tage später ist offen, ob die Frist noch
    lief, also keine Antwort. Eine Kette von Anerkenntnissen bis 2001 wird durchgerechnet. -/
theorem anerkenntnis_vor_2000 :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨1995, 2, 10⟩, hindernis := .keines }
    ende { v with anerkenntnisse := [⟨1998, 2, 10⟩] } = some (tagNr 2001 2 10) ∧
    ende { v with anerkenntnisse := [⟨1998, 2, 12⟩] } = none ∧
    ende { v with anerkenntnisse := [⟨1996, 1, 10⟩, ⟨1998, 1, 10⟩] } = some (tagNr 2001 1 10) ∧
    ende { v with beginn := ⟨1990, 2, 10⟩,
                  anerkenntnisse := [⟨1992, 1, 10⟩, ⟨1994, 1, 10⟩, ⟨1996, 1, 10⟩, ⟨1998, 1, 10⟩] }
      = some (tagNr 2001 1 10) := by
  decide +kernel

/-- Grundfrist bei fortdauerndem Hindernis an den Grenzen: vor 2000 keine (`0`), im Frühjahr 2020 das frühere Ende. Ein Klagetag am
    31. Dezember 2000 bleibt offen, einer am 1. Jänner 2001 wird gerechnet. -/
theorem grenzen_grundEnde_und_klagetag :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨1995, 2, 10⟩, hindernis := .dauertAn,
                             klageGehoerigFortgesetzt := .ja }
    grundEnde v = 0 ∧
    grundEnde { v with beginn := ⟨2017, 3, 21⟩ } = tagNr 2020 3 23 ∧
    klageWirkt { v with beginn := ⟨2023, 1, 1⟩, klage := some (tagNr 2000 12 31) } = .offen ∧
    klageWirkt { v with beginn := ⟨2023, 1, 1⟩, klage := some (tagNr 2001 1 1) } = .ja := by
  decide +kernel

/-- Lesart beim Anerkenntnis am freien Tag (Sonntag, 6. Dezember 2026): Ohne die Verlängerung bliebe es beim Ende am 5. Dezember 2026.
    `regel := .keine` zeigt die Gegenlesart nur ungefähr, es nimmt auch der Klage die Verlängerung. -/
example :
    ende { frist := .geschaeftlicheForderung, beginn := ⟨2023, 12, 5⟩, hindernis := .keines,
           anerkenntnisse := [⟨2026, 12, 6⟩], regel := .keine } = some (tagNr 2026 12 5) := by
  decide

example :
    letzterTag { frist := .geschaeftlicheForderung, beginn := ⟨2017, 4, 1⟩, hindernis := .keines }
      = some (ABGB.VerjaehrungKlage.endeMitCovid (argKalender .offen) (Grundlagen.Datum.toTag ⟨2017, 4, 1⟩)
          (endeNach 3 ⟨2017, 4, 1⟩)) :=
  covid_wie_klagefrist _ rfl rfl rfl (by decide) (by decide)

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

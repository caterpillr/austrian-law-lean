import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.Wertung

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
* **OGH RS0034206** (Norm § 1486 Z 1): „Die Verjährung einer Forderung für den Werklohn in einem
  geschäftlichen Betrieb - wenn keine anderen Vereinbarungen vorliegen - beginnt grundsätzlich in dem
  Zeitpunkt zu laufen, in dem die Rechnungslegung objektiv möglich ist. Dieser Zeitpunkt fällt praktisch
  mit der Vollendung des Werkes zusammen.“ Im Modell ist der Beginn ein Parameter (`beginn`).
* **OGH RS0034205** (Norm § 1486): „Für die kurze Verjährungszeit ist allein die Aufzählung der
  konkreten Forderung im Gesetz maßgebend.“
* **OGH RS0034477** (Norm § 1497 II): „‚Anerkennung‘ im Sinne des § 1497 ABGB ist jede Rechtshandlung
  des Schuldners, die eine Anerkennung des Rechts des Gläubigers denknotwendig voraussetzt oder seine
  Absicht, die Schuld anzuerkennen, deutlich erkennen lässt.“ Dazu **RS0034516**: „Für die Unterbrechung
  der Verjährung genügt jede Handlung des Schuldners, die in irgend einer Weise sein Bewusstsein, aus dem
  betreffenden Schuldverhältnis dem Gläubiger verpflichtet zu sein, zum Ausdruck bringt […]“. Ob eine
  Ratenzahlung ein solches Anerkenntnis ist, ist **Anwendung** dieser Sätze; das Modell nimmt es mit
  dem Parameter `anerkenntnisse` als gegeben.
* **OGH RS0032394** (Norm § 1497 II): „Ein Anerkenntnis unterbricht zwar den Lauf der Verjährung, doch
  beginnt nach der Unterbrechung nur wieder eine dreijährige Verjährung zu laufen.“ Das Modell lässt nach
  einem Anerkenntnis die Frist derselben Länge neu beginnen; für die dreijährigen Fristen deckt sich das
  mit diesem Satz, für die dreißigjährigen ist es **nicht** abgesichert.
* **OGH RS0032386** (Norm § 1497 II): „Die Anerkennung der Rechte des anderen bedeutet in der Regel den
  Verzicht des Schuldners auf die Einrede der Verjährung […]“; **RS0032401**: „Zusage, eine Schuld zu
  bezahlen, wenn sie noch offen sein sollte, ist zwar nicht Anerkenntnis, wohl aber Verzicht auf
  Verjährungseinrede. Sie ist nach Eintritt der Verjährung abgegeben wirksam […]“ (Parameter
  `verzichtNachEintritt`).
* **OGH RS0034849** (`ECLI:AT:OGH0002:1984:RS0034849`, Normen § 1497 IVF, IVG): „Eine gehörige Fortsetzung
  ist nicht anzunehmen, wenn der Kläger eine ungewöhnliche Untätigkeit an den Tag legt und damit zum
  Ausdruck bringt, dass ihm an der Erreichung seines Prozesszieles nichts gelegen ist. Dabei ist nicht nur
  auf die Dauer der Untätigkeit, sondern vor allem auf die Gründe Bedacht zu nehmen.“ Im Modell
  Wertungsfeld `Sachverhalt.klageGehoerigFortgesetzt` (`Wertung`, Voreinstellung `offen`).
* **OGH RS0034911** (Norm § 1497 IVG): Eine in der mündlichen Streitverhandlung erklärte Einschränkung
  des Klagebegehrens scheidet das Begehren aus dem Prozessrechtsverhältnis aus; eine spätere
  Wiederausdehnung ist eine neue Geltendmachung. Nicht modelliert.
* **Hemmung bei Vergleichsgesprächen:** Unter der Norm § 1494 steht **OGH RS0034636** (Norm auch § 1497 IVB):
  „Die Dauer der Vergleichsverhandlungen ist nicht, wie bei der Hemmung der Verjährung, in die
  Verjährungsfrist eingerechnet.“ Das verneint nur eine Fortlaufshemmung; für Verhandlungen bis zum Fristende
  nimmt der OGH eine Ablaufhemmung an (RS0034518, RS0034501), siehe `ABGB.VerjaehrungHemmung`. Hier nicht
  modelliert.

## Befunde

* **Gleiche Länge, aber gröbere Rechnung im Schadenersatzmodul (`schadenersatz_klagefrist_ist_frist`,
  `monatsmodell_ist_grober`):** Die Klagefrist in `ABGB.Schadenersatz` (Kenntnis plus 36 Monate; ohne
  Kenntnis Schaden plus 360 Monate) ist genau 12 mal die Jahre von `Frist.schadenersatz` und
  `Frist.dreissig`; auch die allgemeine Frist des § 1478 (30 Jahre) hat dieselbe Länge wie die Frist des
  § 1489 Satz 2. Die *Rechnung* ist aber nicht dieselbe: Das Schadenersatzmodul zählt ganze Monate und
  lässt die Klage im ganzen letzten Monat der Frist zu, dieses Modul rechnet auf den Tag genau (§ 902
  Abs 2). Kenntnis am 20. November 2023 und Klage am 25. November 2026 ist im Monatsmodell rechtzeitig,
  im Tagesmodell verjährt. Das Monatsmodell ist also bis zu einen Monat großzügiger; für den Tag des
  Fristendes gilt dieses Modul.
* **AHG und PHG: gleiche Dreijahresfrist, nicht dieselbe Frist ohne Kenntnis
  (`ahg_ohne_hemmung_ist_1489`):** Ohne Rechtskraft und ohne Zehnjahresfrist endet die Frist des § 6 AHG
  genau dann, wenn auch die Frist nach § 1489 Satz 1 enden würde: drei Jahre nach Kenntnis. Für den
  Schaden, der nicht bekannt wurde, kennt § 6 AHG aber zehn Jahre ab der Entstehung des Schadens, § 1489
  Satz 2 dreißig Jahre. Das PHG rechnet in Monaten wie `ABGB.Schadenersatz` und verweist über § 14 nur
  für die Verjährung auf § 1489 (zusätzlich erlischt der Anspruch nach zehn Jahren, § 13 PHG).
* **Anerkenntnis verlängert, wenn rechtzeitig (`anerkenntnis_nach_ablauf_wirkungslos`,
  `anerkenntnis_beispiele`):** Ein Anerkenntnis vor dem Ende der Frist lässt sie neu beginnen; ein
  späteres belebt die verjährte Forderung nach dem Modell nicht (es ist höchstens ein Verzicht auf die
  Einrede, `verzichtNachEintritt`).
* **Klage hält die Verjährung nur rechtzeitig und gehörig fortgesetzt auf (`klage_wirkt_nur_rechtzeitig`):**
  Eine Klage nach dem Fristende wirkt nicht, eine nicht gehörig fortgesetzte oder rechtskräftig als
  unstatthaft erklärte Klage hält nichts auf.
* **Nur auf Einwendung (`ohne_einwendung_nie_abgewiesen`, § 1501):** Ohne Einwendung des Schuldners wird
  auch eine längst verjährte Forderung nicht abgewiesen.
* **Hemmung kürzt nie (`hemmung_nie_verkuerzt`, § 1494 Abs 3):** Die Ablaufhemmung (zwei Jahre nach Wegfall
  des Hindernisses) lässt die Frist nie früher enden.
* **Verlängerung im Voraus unwirksam (`verlaengerung_nie_wirksam`, § 1502):** Eine längere Frist als die
  gesetzliche kann nie wirksam vereinbart werden; ein Verzicht im Voraus ebenso nicht. Die Vereinbarung
  einer kürzeren Frist ist vom Wortlaut des § 1502 nicht erfasst (Ergebnis `nichtErfasst`, nicht
  „erlaubt“).

**Annahmen:** (1) Der Fristbeginn (`beginn`) ist ein Datum, das der Aufrufer nach § 1486 (Rechnungslegung
möglich, RS0034206) oder § 1489 (Kenntnis) bestimmt. (2) Die Frist endet nach § 902 Abs 2 mit demselben
Tag des Monats; dieselbe Regel steht in § 32 Abs 2 AVG, und die Datumsarithmetik `plusJahre` des
Repos setzt sie um (Beispiele und Februar 29: `fristende_beispiele`). (3) Die Rechtsfolgen treten nach § 903
Satz 2 mit Ablauf des letzten Tages ein: eine Klage am Endtag ist rechtzeitig. (4) Anerkenntnisse sind in
zeitlicher Reihenfolge angegeben. (5) § 1494 Abs 3 wird als Untergrenze für das Fristende
(Wegfalltag plus zwei Jahre) modelliert; der verschobene Beginn nach Abs 1 und 2 ist Sache des Aufrufers
(Datum des Wegfalls als `beginn`).

## Wertungen (AP 177)

Das Wertungsfeld `Sachverhalt.klageGehoerigFortgesetzt` (§ 1497 ABGB: „die Klage gehörig fortgesetzt
wird“; nach OGH RS0034849 ist eine gehörige Fortsetzung „nicht anzunehmen, wenn der Kläger eine
ungewöhnliche Untätigkeit an den Tag legt“, wobei „vor allem auf die Gründe Bedacht zu nehmen“ ist;
früher `Bool := true`, eine stille Annahme der
gehörigen Fortsetzung) hat jetzt den Typ `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`.

`klageWirkt` liefert `Grundlagen.Wertung.Wertung`: Ohne Klage (`klage = none`), nach Fristende
(`ende v < k`) oder bei rechtskräftiger Unstatthaftigkeit (`klageUnstatthaft = true`) steht `nein` auch bei
offenem `klageGehoerigFortgesetzt` fest; sonst entscheidet `klageGehoerigFortgesetzt` (Kleene-„und“).
`Stand` und `Ausgang` tragen jeweils den eigenen Offen-Ausgang `klageFortsetzungOffen`: In `stand` liefert
ein offenes `klageWirkt` stets `klageFortsetzungOffen` (da `durchKlageUnterbrochen` gegen `laeuft` bzw.
`verjaehrt` steht); in `ausgang` steht bei noch laufender Frist (`heute ≤ ende v`) `nichtVerjaehrt` bereits
fest, und nach Fristende (`ende v < heute`) ergibt ein offenes `klageWirkt` `klageFortsetzungOffen`, nie
`nichtVerjaehrt` und nie `verjaehrtUndEingewendet` (`klageWirkt_mono`, `klageWirkt_bestimmt_bleibt`,
`klageWirkt_offen_nie_ja`, `stand_mono`, `stand_bestimmt_bleibt`, `stand_offen_nie_unterbrochen`,
`ausgang_mono`, `ausgang_bestimmt_bleibt`).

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
* Feiertagsverschiebung des Endtags (§ 903 Satz 3 nennt nur Sonntag und anerkannten Feiertag, nicht den
  Samstag, und spricht von der Abgabe einer Erklärung oder einer Leistung; nach RS0017550 gilt er auch für
  Verjährungsfristen, siehe `ABGB.VerjaehrungHemmung` (`endeMitFeiertag`); hier nicht angewendet), Zustellung und Einlangen der Klage (Rechtshängigkeit), Streitverkündung.
* Mehrere Schuldner, Solidarität, Bürgschaft; Verzicht nach Eintritt der Verjährung nur als Bool.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Verjaehrung

open AustrianLawLean.AVG.Fristen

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

/-- Sachverhalt einer Verjährung. Das Wertungsfeld `klageGehoerigFortgesetzt` hat den Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Die anwendbare Frist. -/
  frist : Frist
  /-- Beginn der Frist: bei § 1486 der Zeitpunkt, in dem die Rechnungslegung möglich ist (RS0034206),
      bei § 1489 die Kenntnis von Schaden und Schädiger. -/
  beginn : Datum
  /-- Zeitpunkte von Anerkenntnissen des Schuldners (§ 1497 Satz 1, ausdrücklich oder stillschweigend),
      in zeitlicher Reihenfolge. -/
  anerkenntnisse : List Datum := []
  /-- § 1494 Abs 3: Wegfall des Hindernisses (Entscheidungsunfähigkeit, fehlender gesetzlicher
      Vertreter), falls ein solches bestand. -/
  hindernisWegfall : Option Datum := none
  /-- Tag der Klage des Berechtigten (§ 1497 Satz 1 zweiter Teil). -/
  klage : Option Tag := none
  /-- § 1497: „die Klage gehörig fortgesetzt wird“ (RS0034849: keine ungewöhnliche Untätigkeit;
      Wertung, Voreinstellung `offen`). -/
  klageGehoerigFortgesetzt : Grundlagen.Wertung.Wertung := .offen
  /-- § 1497 Satz 2: Die Klage wurde rechtskräftig für unstatthaft erklärt (Verfahrensparameter,
      Voreinstellung `false` = permissiv für die Unterbrechung). -/
  klageUnstatthaft : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Sachverhalt`: `v'` verfeinert `v`, wenn `klageGehoerigFortgesetzt`
    verfeinert wird und alle übrigen Felder gleich bleiben. -/
def Sachverhalt.Verfeinert (v v' : Sachverhalt) : Prop :=
  v.frist = v'.frist ∧
  v.beginn = v'.beginn ∧
  v.anerkenntnisse = v'.anerkenntnisse ∧
  v.hindernisWegfall = v'.hindernisWegfall ∧
  v.klage = v'.klage ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.klageGehoerigFortgesetzt v'.klageGehoerigFortgesetzt ∧
  v.klageUnstatthaft = v'.klageUnstatthaft

/-- Fristende nach den Anerkenntnissen: Ein Anerkenntnis vor dem Ende der gerade laufenden Frist
    unterbricht sie (§ 1497 Satz 1): Es beginnt eine Frist derselben Länge neu (Anwendung von
    RS0032394 für die dreijährigen Fristen). Ein Anerkenntnis nach dem Ende ändert nichts. -/
def endeNachAnerkenntnis (v : Sachverhalt) : Tag :=
  v.anerkenntnisse.foldl
    (fun e a => if a.toTag ≤ e then endeNach v.frist.jahre a else e)
    (endeNach v.frist.jahre v.beginn)

/-- Letzter Tag, an dem die Forderung noch nicht verjährt ist: das Fristende nach Anerkenntnissen,
    nach § 1494 Abs 3 nie früher als zwei Jahre nach Wegfall des Hindernisses. Die Rechtsfolgen treten
    erst mit Ablauf dieses Tages ein (§ 903 Satz 2). -/
def ende (v : Sachverhalt) : Tag :=
  match v.hindernisWegfall with
  | some w => max (endeNachAnerkenntnis v) (endeNach 2 w)
  | none => endeNachAnerkenntnis v

/-- § 1497 Satz 1 zweiter Teil und Satz 2: Die Klage unterbricht die Verjährung, wenn sie vor dem
    Verlauf der Frist erhoben und gehörig fortgesetzt wird und nicht rechtskräftig für unstatthaft
    erklärt wird (`Grundlagen.Wertung.Wertung`). Fehlt eine Klage, war sie verspätet oder rechtskräftig
    unstatthaft, steht `nein` auch bei offenem `klageGehoerigFortgesetzt` fest; sonst entscheidet die
    Wertung. -/
def klageWirkt (v : Sachverhalt) : Grundlagen.Wertung.Wertung :=
  match v.klage with
  | none => .nein
  | some k =>
      Grundlagen.Wertung.Wertung.und
        (Grundlagen.Wertung.Wertung.ofBool (decide (k ≤ ende v) && !v.klageUnstatthaft))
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
  /-- § 1497 (OGH RS0034849): Rechtzeitige, nicht unstatthafte Klage liegt vor, aber die gehörige
      Fortsetzung (`klageGehoerigFortgesetzt`) ist offen; ob die Klage unterbricht, ist nicht
      entschieden (AP 177). -/
  | klageFortsetzungOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Stand`: `klageFortsetzungOffen` liegt unterhalb jedes Standes. -/
def Stand.Verfeinert (s s' : Stand) : Prop :=
  s = .klageFortsetzungOffen ∨ s = s'

/-- Stand der Verjährung am Tag `heute`. -/
def stand (v : Sachverhalt) (heute : Tag) : Stand :=
  match klageWirkt v with
  | .ja => .durchKlageUnterbrochen
  | .offen => .klageFortsetzungOffen
  | .nein => if heute ≤ ende v then .laeuft else .verjaehrt

/-- Ausgang eines Verfahrens über die Forderung. -/
inductive Ausgang where
  /-- Nicht verjährt (oder durch Klage unterbrochen): Die Verjährung steht dem Anspruch nicht entgegen. -/
  | nichtVerjaehrt
  /-- Verjährt und vom Schuldner eingewendet: Die Forderung ist abzuweisen. -/
  | verjaehrtUndEingewendet
  /-- Verjährt, aber nicht eingewendet (oder auf die Einrede verzichtet): Das Gericht nimmt nach
      § 1501 keinen Bedacht darauf. -/
  | verjaehrtNichtEingewendet
  /-- § 1497 (OGH RS0034849): Das Fristende ist überschritten, eine rechtzeitige, nicht unstatthafte
      Klage wurde erhoben, aber die gehörige Fortsetzung (`klageGehoerigFortgesetzt`) ist offen; ob die
      Forderung verjährt ist oder durch Klage unterbrochen wurde, ist nicht entschieden (AP 177). -/
  | klageFortsetzungOffen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Ausgang`: `klageFortsetzungOffen` liegt unterhalb jedes Ausgangs. -/
def Ausgang.Verfeinert (a a' : Ausgang) : Prop :=
  a = .klageFortsetzungOffen ∨ a = a'

/-- § 1501 mit § 1451 und § 1497: Verjährung wirkt nur auf Einwendung. `verzichtNachEintritt`: Der
    Schuldner hat nach Eintritt der Verjährung auf die Einrede verzichtet (RS0032386, RS0032401). Läuft
    die Frist am Tag `heute` noch (`heute ≤ ende v`), steht `nichtVerjaehrt` unabhängig von einer offenen
    Klagefortsetzung fest; nach Fristende ergibt eine offene Klagefortsetzung `klageFortsetzungOffen`. -/
def ausgang (v : Sachverhalt) (heute : Tag) (eingewendet verzichtNachEintritt : Bool) : Ausgang :=
  match stand v heute with
  | .verjaehrt => if eingewendet && !verzichtNachEintritt then .verjaehrtUndEingewendet
                  else .verjaehrtNichtEingewendet
  | .klageFortsetzungOffen =>
      if heute ≤ ende v then .nichtVerjaehrt else .klageFortsetzungOffen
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

/-- Befund (§ 1489 mit `ABGB.Schadenersatz`): Die Fristen des Schadenersatzmoduls sind 12 mal die Jahre von
    `Frist.schadenersatz` (bei Kenntnis, höchstens aber die 30 Jahre ab dem Ereignis) und `Frist.dreissig`
    (ohne Kenntnis). -/
theorem schadenersatz_klagefrist_ist_frist (s k : Nat) :
    ABGB.Schadenersatz.klagefrist ⟨s, some k, false⟩ =
      min (k + 12 * Frist.schadenersatz.jahre) (s + 12 * Frist.dreissig.jahre) ∧
    ABGB.Schadenersatz.klagefrist ⟨s, none, false⟩ = s + 12 * Frist.dreissig.jahre ∧
    ABGB.Schadenersatz.klagefrist ⟨s, some k, true⟩ = s + 12 * Frist.dreissig.jahre := by
  simp [ABGB.Schadenersatz.klagefrist, Frist.jahre]

/-- Befund (Rechnung): Das Monatsmodell von `ABGB.Schadenersatz` ist gröber als das Tagesmodell dieses
    Moduls. Kenntnis im Monat 0 (November 2023, am 20.): Das Monatsmodell hält die Klage im Monat 36
    (November 2026) für rechtzeitig, auch am 25. November 2026; nach § 902 Abs 2 endete die Frist am
    20. November 2026, die Forderung ist am 25. November verjährt. -/
theorem monatsmodell_ist_grober :
    ABGB.Schadenersatz.verjaehrt ⟨0, some 0, false⟩ 36 = false ∧
    stand { frist := .schadenersatz, beginn := ⟨2023, 11, 20⟩, klage := some (tagNr 2026 11 25) }
      (tagNr 2026 12 5) = .verjaehrt := by
  decide

/-- Befund (§ 6 AHG mit § 1489): Ohne Rechtskraft und ohne Zehnjahresfrist endet die Frist des AHG am
    selben Tag wie die Frist nach § 1489 Satz 1: drei Jahre nach der Kenntnis. -/
theorem ahg_ohne_hemmung_ist_1489 (v : AHG.Haftung.Verjaehrung) (h10 : v.zehnJahre = false)
    (hr : v.rechtskraft = none) :
    AHG.Haftung.fristEndeOhneHemmung v = endeNach Frist.schadenersatz.jahre v.kenntnis := by
  simp [AHG.Haftung.fristEndeOhneHemmung, h10, hr, endeNach, Frist.jahre]

/-- **Satz (Monotonie von `klageWirkt`, AP 177).** -/
theorem klageWirkt_mono {v v' : Sachverhalt} (h : v.Verfeinert v') :
    Grundlagen.Wertung.Wertung.Verfeinert (klageWirkt v) (klageWirkt v') := by
  obtain ⟨hf, hb, ha, hw, hk, hgf, hu⟩ := h
  have hende : ende v = ende v' := by
    simp [ende, endeNachAnerkenntnis, hf, hb, ha, hw]
  unfold klageWirkt
  rw [← hk, ← hende, ← hu]
  cases v.klage with
  | none => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  | some k =>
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
    rw [ho]
    cases h : (decide (k ≤ ende v) && !v.klageUnstatthaft) <;>
      simp [h, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]

/-- **Satz (Monotonie von `stand`, AP 177).** -/
theorem stand_mono {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag) :
    (stand v heute).Verfeinert (stand v' heute) := by
  have hkw := klageWirkt_mono h
  obtain ⟨hf, hb, ha, hw, _, _, _⟩ := h
  have hende : ende v = ende v' := by
    simp [ende, endeNachAnerkenntnis, hf, hb, ha, hw]
  unfold stand Stand.Verfeinert
  rw [← hende]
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
    split <;> simp

/-- **Satz (Monotonie von `ausgang`, AP 177).** -/
theorem ausgang_mono {v v' : Sachverhalt} (h : v.Verfeinert v') (heute : Tag)
    (eingewendet verzichtNachEintritt : Bool) :
    (ausgang v heute eingewendet verzichtNachEintritt).Verfeinert
      (ausgang v' heute eingewendet verzichtNachEintritt) := by
  have hs := stand_mono h heute
  obtain ⟨hf, hb, ha, hw, _, _, _⟩ := h
  have hende : ende v = ende v' := by
    simp [ende, endeNachAnerkenntnis, hf, hb, ha, hw]
  unfold ausgang Ausgang.Verfeinert
  rw [← hende]
  rcases hs with ho | heq
  · simp only [ho]
    by_cases hle : heute ≤ ende v
    · simp only [hle, ↓reduceIte]
      have hnv : stand v' heute ≠ .verjaehrt := by
        unfold stand
        cases klageWirkt v' <;> simp [← hende, hle]
      cases hst' : stand v' heute with
      | verjaehrt => exact absurd hst' hnv
      | klageFortsetzungOffen => simp
      | laeuft => simp
      | durchKlageUnterbrochen => simp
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

/-- Befund (§ 1497): Eine Klage wirkt nur, wenn sie spätestens am Ende der Frist erhoben wurde. -/
theorem klage_wirkt_nur_rechtzeitig (v : Sachverhalt) (h : klageWirkt v = .ja) :
    ∃ k, v.klage = some k ∧ k ≤ ende v := by
  unfold klageWirkt at h
  cases hk : v.klage with
  | none => simp [hk] at h
  | some k =>
    simp only [hk] at h
    by_cases hle : k ≤ ende v
    · exact ⟨k, rfl, hle⟩
    · simp [hle, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und] at h

/-- Befund (§ 1497 Satz 1): Verjährt ist nur, wenn keine wirksame Klage vorliegt (`klageWirkt v = .nein`)
    und das Ende der Frist überschritten ist. -/
theorem verjaehrt_nur_ohne_klage (v : Sachverhalt) (heute : Tag) (h : stand v heute = .verjaehrt) :
    klageWirkt v = .nein ∧ ende v < heute := by
  unfold stand at h
  cases hkw : klageWirkt v with
  | ja => simp [hkw] at h
  | offen => simp [hkw] at h
  | nein =>
    simp only [hkw] at h
    by_cases h2 : heute ≤ ende v
    · simp [h2] at h
    · exact ⟨rfl, Nat.lt_of_not_le h2⟩

/-- Befund: Ist die Forderung am Tag `heute` verjährt, ist sie es an jedem späteren Tag (ohne dass sich
    der Sachverhalt ändert). -/
theorem verjaehrt_bleibt (v : Sachverhalt) (heute heute' : Tag) (h : heute ≤ heute')
    (hv : stand v heute = .verjaehrt) : stand v heute' = .verjaehrt := by
  obtain ⟨h1, h2⟩ := verjaehrt_nur_ohne_klage v heute hv
  have h3 : ¬ heute' ≤ ende v := Nat.not_le.mpr (Nat.lt_of_lt_of_le h2 h)
  simp [stand, h1, h3]

/-- Befund (§ 1501): Ohne Einwendung des Schuldners wird die Forderung nie wegen Verjährung abgewiesen. -/
theorem ohne_einwendung_nie_abgewiesen (v : Sachverhalt) (heute : Tag) (verzicht : Bool) :
    ausgang v heute false verzicht ≠ .verjaehrtUndEingewendet := by
  unfold ausgang
  split
  · simp
  · split <;> simp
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
  · split at h <;> simp at h
  · simp at h

/-- Befund (§ 1494 Abs 3): Die Hemmung (Ablaufhemmung) verkürzt die Frist nie. -/
theorem hemmung_nie_verkuerzt (v : Sachverhalt) (w : Datum) :
    ende { v with hindernisWegfall := none } ≤ ende { v with hindernisWegfall := some w } := by
  simp only [ende, endeNachAnerkenntnis]
  exact Nat.le_max_left _ _

/-- Befund (§ 1494 Abs 3): Mit Hemmung endet die Frist nicht vor zwei Jahren nach Wegfall des
    Hindernisses. -/
theorem hemmung_zwei_jahre (v : Sachverhalt) (w : Datum) :
    endeNach 2 w ≤ ende { v with hindernisWegfall := some w } := by
  simp only [ende]
  exact Nat.le_max_right _ _

/-- Befund (§ 1497): Ein Anerkenntnis nach dem Ende der Frist (ohne Hemmung) ändert das Fristende nicht:
    es belebt die verjährte Forderung im Modell nicht. -/
theorem anerkenntnis_nach_ablauf_wirkungslos (v : Sachverhalt) (a : Datum)
    (h0 : v.anerkenntnisse = []) (hw : v.hindernisWegfall = none)
    (h : endeNach v.frist.jahre v.beginn < a.toTag) :
    ende { v with anerkenntnisse := [a] } = ende v := by
  have : ¬ a.toTag ≤ endeNach v.frist.jahre v.beginn := Nat.not_le.mpr h
  simp [ende, endeNachAnerkenntnis, hw, h0, this]

/-- Befund (§ 1497): Ein Anerkenntnis, das spätestens am Endtag abgegeben wird, lässt die Frist neu
    beginnen: Das neue Ende ist `endeNach` ab dem Anerkenntnis. -/
theorem anerkenntnis_rechtzeitig (v : Sachverhalt) (a : Datum)
    (hw : v.hindernisWegfall = none)
    (h : a.toTag ≤ endeNach v.frist.jahre v.beginn) :
    ende { v with anerkenntnisse := [a] } = endeNach v.frist.jahre a := by
  simp [ende, endeNachAnerkenntnis, hw, h]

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
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩ }
    ende v = tagNr 2026 11 20 ∧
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
                             klage := some (tagNr 2026 11 21) }
    let v' : Sachverhalt := { v with klageGehoerigFortgesetzt := .ja }
    klageWirkt v' = klageWirkt v ∧
    stand v' (tagNr 2026 12 5) = stand v (tagNr 2026 12 5) ∧
    ausgang v' (tagNr 2026 12 5) true false = ausgang v (tagNr 2026 12 5) true false := by
  intro v v'
  have hv : v.Verfeinert v' :=
    ⟨rfl, rfl, rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl⟩
  exact ⟨klageWirkt_bestimmt_bleibt hv (by decide),
         stand_bestimmt_bleibt hv _ (by decide),
         ausgang_bestimmt_bleibt hv _ _ _ (by decide)⟩

example :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩,
                             klage := some (tagNr 2026 11 10) }
    klageWirkt v ≠ .ja ∧ stand v (tagNr 2026 12 5) ≠ .durchKlageUnterbrochen := by
  intro v
  exact ⟨klageWirkt_offen_nie_ja v rfl, stand_offen_nie_unterbrochen v _ rfl⟩

/-- Beispiele: Anerkenntnis (etwa Ratenzahlung) am 15. September 2026, also vor dem Ende der Frist am
    20. November 2026, verlängert das Ende auf den 15. September 2029; ein Anerkenntnis am
    1. Dezember 2026 (nach dem Ende) nicht; zwei Anerkenntnisse nacheinander verlängern zweimal;
    das Recht eines Minderjährigen ohne Vertreter, der am 1. Jänner 2026 handlungsfähig wird, hält die
    Frist bis 1. Jänner 2028 offen. -/
theorem anerkenntnis_beispiele :
    let v : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩ }
    ende { v with anerkenntnisse := [⟨2026, 9, 15⟩] } = tagNr 2029 9 15 ∧
    ende { v with anerkenntnisse := [⟨2026, 12, 1⟩] } = tagNr 2026 11 20 ∧
    ende { v with anerkenntnisse := [⟨2025, 5, 3⟩, ⟨2028, 5, 3⟩] } = tagNr 2031 5 3 ∧
    ende { v with hindernisWegfall := some ⟨2026, 1, 1⟩ } = tagNr 2028 1 1 ∧
    ende { v with hindernisWegfall := some ⟨2023, 12, 1⟩ } = tagNr 2026 11 20 ∧
    stand { v with anerkenntnisse := [⟨2026, 9, 15⟩] } (tagNr 2026 12 5) = .laeuft := by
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

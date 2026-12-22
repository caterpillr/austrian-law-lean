import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Verjährung: Unverjährbares, Teilausübung, seltene Rechte, begünstigte Personen (§§ 1459, 1473, 1481, 1482, 1484, 1485 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, JGS Nr. 946/1811, Gesetzesnummer `10001622`): § 1459 (`NOR12019205`), § 1473 (`NOR12019219`), § 1481 (`NOR12019227`, Überschrift „Ausnahmen“), § 1482 (`NOR12019228`), § 1484 (`NOR12019230`), § 1485 (`NOR12019231`); zum Vergleich § 1472 (`NOR12019218`), § 1479 (`NOR12019225`), § 1480 (`NOR12019226`). Die Fristen der §§ 1478 bis 1480, 1486, 1487, 1489 stehen im Modul `ABGB.Verjaehrung`, die Hemmung in `ABGB.VerjaehrungHemmung`, das Pfandrecht und die Freiheitsersitzung (§§ 1483, 1488) im Modul `ABGB.VerjaehrungPfandDienstbarkeit`, die kurzen Fristen der §§ 1486a, 1487a in `ABGB.VerjaehrungKurzeFristen`.

Zitate:
* **§ 1459 ABGB:** „Die Rechte eines Menschen über seine Handlungen und über sein Eigenthum, z. B. eine Waare da oder dort zu kaufen, seine Wiesen oder sein Wasser zu benutzen, unterliegen, außer dem Falle, daß das Gesetz mit der binnen einem Zeitraume unterlassenen Ausübung ausdrücklich den Verlust derselben verknüpfet, keiner Verjährung. Hat aber eine Person der andern die Ausübung eines solchen Rechtes untersagt, oder sie daran verhindert; so fängt der Besitz des Untersagungsrechtes von Seite der Einen gegen die Freyheit der Andern von dem Augenblicke an, als sich diese dem Verbothe, oder der Verhinderung gefüget hat, und es wird dadurch, wenn alle übrige Erfordernisse eintreffen, die Verjährung oder die Ersitzung bewirket (§§.. 313 u. 351).“
* **§ 1473 ABGB:** „Wer mit einer von dem Gesetze in Ansehung der Verjährungszeit begünstigten Person in Gemeinschaft steht, dem kommt die nähmliche Begünstigung zu Statten. Begünstigungen der längeren Verjährungsfrist haben auch gegen andere, darin ebenfalls begünstigte Personen ihre Wirkung.“
* **§ 1481 ABGB:** „Die in dem Familien- und überhaupt in dem Personen-Rechte gegründeten Verbindlichkeiten, z. B. den Kindern den unentbehrlichen Unterhalt zu verschaffen, so wie diejenigen, welche dem oben (§. 1459) angeführten Rechte, mit seinem Eigenthume frey zu schalten, zusagen, z. B. die Verbindlichkeit, die Theilung einer gemeinschaftlichen Sache oder die Gränzbestimmung vornehmen zu lassen, können nicht verjährt werden.“
* **§ 1482 ABGB:** „Auf gleiche Weise wird derjenige, welcher ein Recht auf einem fremden Grunde in Ansehung des Ganzen oder auf verschiedene beliebige Arten ausüben konnte, bloß dadurch, daß er es durch noch so lange Zeit nur auf einem Theile des Grundes oder nur auf eine bestimmte Weise ausübte, in seinem Rechte nicht eingeschränkt; sondern die Beschränkung muß durch Erwerbung oder Ersitzung des Untersagungs- oder Hinderungsrechtes bewirkt werden (§. 351). Eben dieses ist auch auf den Fall anzuwenden, wenn jemand ein gegen alle Mitglieder einer Gemeinde zustehendes Recht bisher nur gegen gewisse Mitglieder derselben ausgeübt hat.“
* **§ 1484 ABGB:** „Zur Verjährung solcher Rechte, die nur selten ausgeübt werden können, wird erfordert, daß während der Verjährungszeit von dreyßig Jahren von drey Gelegenheiten, ein solches Recht auszuüben, kein Gebrauch gemacht worden sey (§. 1471).“
* **§ 1485 ABGB:** „(1) In Rücksicht der in dem § 1472 begünstigten Personen werden, wie zur Ersitzung, also auch zur Verjährung, vierzig Jahre erfordert. (2) Die allgemeine Regel, daß ein Recht wegen des Nichtgebrauches erst nach Verlauf von dreißig oder vierzig Jahren verloren gehe, ist nur auf diejenigen Fälle anwendbar, für welche das Gesetz nicht einen kürzeren Zeitraum ausgemessen hat (§ 1465).“
* **§ 1472 ABGB (Satz 1 und 3):** „Gegen den Fiscus, das ist: gegen die Verwalter der Staatsgüter und des Staatsvermögens, in so weit die Verjährung Platz greift (§§. 287, 289 u. 1456 – 1457), ferner gegen die Verwalter der Güter der Kirchen, Gemeinden und anderer erlaubten Körper, reicht die gemeine ordentliche Ersitzungszeit nicht zu.“ „Rechte solcher Art, die auf den Nahmen des Besitzers in die öffentlichen Bücher nicht einverleibt sind, und alle übrige Rechte lassen sich gegen den Fiscus und die hier angeführten begünstigten Personen nur durch den Besitz von vierzig Jahren erwerben.“
* **§ 1480 ABGB:** „Forderungen von rückständigen jährlichen Leistungen, insbesondere Zinsen, Renten, Unterhaltsbeiträgen, Ausgedingsleistungen, sowie zur Kapitalstilgung vereinbarten Annuitäten erlöschen in drei Jahren; das Recht selbst wird durch einen Nichtgebrauch von dreißig Jahren verjährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`. Treffer: § 1459 einer, § 1473 einer, § 1481 drei, § 1482 fünf, § 1484 fünf, § 1485 fünf (jeweils alle gelesen). Gelesen, hier verwendet:
* **OGH RS0015582** (`ECLI:AT:OGH0002:1952:RS0015582`, zu §§ 833, 1459): »Das Recht des Miteigentümers auf Teilnahme an der Verwaltung der gemeinsamen Sache kann ebenso wie das Eigentum selbst durch Nichtausübung allein nicht verloren gehen.«
* **OGH RS0034370** (`ECLI:AT:OGH0002:1976:RS0034370`, zu § 1481, § 66 EheG): Der Unterhaltsanspruch der geschiedenen Ehefrau sei »wie alle im Personenrecht und Familienrecht begründeten Ansprüche nach § 1481 ABGB unverjährbar, soweit er sich auf die Zukunft bezieht«. **OGH RS0033484** (`ECLI:AT:OGH0002:1964:RS0033484`): »Das Recht auf Unterhaltsgewährung ab Klagstag ist auch dann unverjährbar, wenn Ruhen des Verfahrens eingetreten war.« **OGH RS0034358** (`ECLI:AT:OGH0002:1992:RS0034358`): »Feststellungsansprüche sind im Allgemeinen unverjährbar, doch besteht an der Feststellung eines verjährten Rechtsverhältnisses zumeist kein rechtliches Interesse.« (nicht modelliert)
* **OGH RS0104359** (`ECLI:AT:OGH0002:1996:RS0104359`, zu § 1482): »Ist der Grund einer bloßen Teilrechtsausübung der Dienstbarkeit die Untersagung oder Hinderung durch den Eigentümer des dienenden Guts, verjährt das Recht im nicht ausgeübten Umfang.« **OGH RS0034136** (`ECLI:AT:OGH0002:1959:RS0034136`): »Eine Dienstbarkeit gilt schon dann als ausgeübt, wenn der Berechtigte Handlungen vornimmt, zu denen er nur befugt ist, weil ihm die Dienstbarkeit zusteht, wenn sie auch nur einen kleinen Teil der ihm zustehenden Befugnisse darstellen.« **OGH RS0034146** (`ECLI:AT:OGH0002:1989:RS0034146`): »Das Recht des Fahrweges bleibt durch die Benützung des dienenden Grundstückes zum Gehen erhalten.« **OGH RS0014211** (`ECLI:AT:OGH0002:1953:RS0014211`, zu §§ 863, 1482, 1500): Der Besitz an einer Servitut gehe nur unter den Voraussetzungen des § 1482 verloren; »Die bloße Nichtausübung kann nicht als ein Verzicht auf einen schon erworbenen Besitz gewertet werden.«
* **OGH RS0034139** (`ECLI:AT:OGH0002:1988:RS0034139`, zu §§ 1479, 1484): »Auf Rechte, die nur selten ausgeübt werden können, ist § 1479 ABGB nicht anzuwenden. Sie verjähren daher nicht schon wegen Nichtgebrauchs oder Stillschweigens innerhalb der Verjährungszeit, sondern erst, wenn drei Gelegenheiten zur Ausübung versäumt wurden.« **OGH RS0034172** (`ECLI:AT:OGH0002:1988:RS0034172`): »Eine Gelegenheit gilt erst dann im Sinne des § 1484 ABGB als versäumt, wenn - konkret - nicht nur die Möglichkeit, sondern auch der Anlaß bestand, das Recht auszuüben.« **OGH RS0034186** (`ECLI:AT:OGH0002:1988:RS0034186`): § 1484 sei auch auf Dienstbarkeiten anzuwenden, die nur selten ausgeübt werden können. **OGH RS0034166** (`ECLI:AT:OGH0002:1959:RS0034166`, zu §§ 1479, 1484): »Eine Gebrauchsverjährung kommt nur bei Dienstbarkeiten und Reallasten, nicht aber bei Schuldforderungen und anderen Rechten in Frage.«
* **OGH RS0034145** (`ECLI:AT:OGH0002:1967:RS0034145`, zu §§ 1472, 1485): »Die vierzigjährige Verjährungsfrist nach §§ 1472 und 1485 ABGB kommt allen juristischen Personen des öffentlichen und des privaten Rechtes, also auch einer Stadtgemeinde, zugute.« Dagegen **OGH RS0133971** (`ECLI:AT:OGH0002:2022:RS0133971`, zu §§ 1472, 1473): »Eine unternehmerisch tätige GmbH, die weder durch ein oder aufgrund eines Gesetzes gegründet wurde, noch einer bereits für die Firmenbucheintragung vorausgesetzten öffentlich-rechtlichen Konzessionspflicht unterliegt, fällt nicht unter den Begriff der erlaubten Körperschaft im Sinne des § 1472 ABGB.« **OGH RS0126144** (`ECLI:AT:OGH0002:2010:RS0126144`, zu §§ 1472, 1485, 1489): »Die 30-jährige Verjährungsfrist des § 1489 Satz 2 ABGB wird für die in § 1472 ABGB genannten Personen nicht auf 40 Jahre verlängert.« **OGH RS0034271** (`ECLI:AT:OGH0002:1964:RS0034271`, zu §§ 1478, 1479, 1485, 1488): Die dreißigjährige bzw. vierzigjährige Frist der §§ 1479, 1485 beginne »mit dem Zeitpunkt zu laufen, an welchem eine an sich mögliche Ausübung der Dienstbarkeit unterlassen wird«. **OGH RS0122093** (`ECLI:AT:OGH0002:2007:RS0122093`): Ernsthafte Vergleichsverhandlungen über das Bestehen einer Grunddienstbarkeit stünden als Ablaufhemmung einer Rechtsverjährung entgegen (Modul `ABGB.VerjaehrungHemmung`, nur zitiert).

## Spannungen

### Die vierzigjährige Frist kommt nach einem Rechtssatz allen juristischen Personen zugute, nach einem späteren nicht jeder unternehmerisch tätigen GmbH
**Art:** Einschränkung

**Wortlaut:** § 1485 Abs 1 „In Rücksicht der in dem § 1472 begünstigten Personen werden, wie zur Ersitzung, also auch zur Verjährung, vierzig Jahre erfordert.“ (`NOR12019231`); § 1472 Satz 1 nennt „den Fiscus“ sowie „die Verwalter der Güter der Kirchen, Gemeinden und anderer erlaubten Körper“ (`NOR12019218`).

**Rechtsprechung:** OGH RS0034145 (`ECLI:AT:OGH0002:1967:RS0034145`): Die vierzigjährige Frist komme allen juristischen Personen des öffentlichen und des privaten Rechtes zugute. OGH RS0133971 (`ECLI:AT:OGH0002:2022:RS0133971`): Eine unternehmerisch tätige GmbH ohne Gründung durch oder aufgrund eines Gesetzes und ohne öffentlich-rechtliche Konzessionspflicht falle nicht unter den Begriff der erlaubten Körperschaft des § 1472.

**Modell:** `LesartBeguenstigte` führt beide: `allgemein` rechnet jede juristische Person zu den Begünstigten, `erlaubteKoerperschaft` nicht die unternehmerisch tätige GmbH ohne Gesetzesgründung und Konzessionspflicht. Die Lesarten weichen genau bei dieser Gesellschaft ab (`lesarten_beguenstigte_weichen_nur_bei_gmbh_ab`). Das Modell entscheidet nicht; ob der spätere Rechtssatz den früheren einschränkt oder beide nebeneinander gelten, steht in den gelesenen Rechtssätzen nicht.

**Wortlautfragen ohne Rechtssatz oder mit Rechtssatz zu einer Nachbarfrage** (nicht als Spannung geführt):
* § 1459 sagt, die Rechte über Handlungen und Eigentum unterlägen „keiner Verjährung“, außer das Gesetz „ausdrücklich“ den Verlust an die Nichtausübung knüpft; welche Normen das tun, sagt der Wortlaut nicht. Das Modell nimmt es als Tatsache (`handlungsOderEigentumsrecht`, Feld gesetzlicherVerlust).
* § 1473 Satz 2 („Begünstigungen der längeren Verjährungsfrist haben auch gegen andere, darin ebenfalls begünstigte Personen ihre Wirkung“) lässt offen, wessen Frist gegen wen gilt; dazu wurde kein Rechtssatz gefunden, das Modell bildet nur Satz 1 ab.
* § 1481 sagt, Verbindlichkeiten aus dem Personenrecht „können nicht verjährt werden“; wie weit das für rückständige Unterhaltsbeträge gilt, sagt der Wortlaut nicht, § 1480 nennt „Unterhaltsbeiträge“ ausdrücklich als Forderungen von rückständigen jährlichen Leistungen. RS0034370 beschränkt die Unverjährbarkeit des Unterhalts auf den Anspruch, »soweit er sich auf die Zukunft bezieht«. Das Modell trennt `personenrecht` (nein) und `rueckstaendigerUnterhalt` (ja, § 1480).
* § 1484 nennt „drey Gelegenheiten“; welche Gelegenheit zählt, ist in RS0034172 beantwortet (Möglichkeit und Anlass).
* § 1484 verlangt, dass die drei Gelegenheiten „während der Verjährungszeit“ versäumt wurden. Ob das Recht noch verjährt, wenn die dritte Gelegenheit erst nach den dreißig Jahren kommt, ist nicht entschieden. OGH 10 Ob 33/21g (28. 7. 2022, `JJT_20220728_OGH0002_0100OB00033_21G0000_000`, Rz 46) sagt beides: Es könne sich »eine längere Verjährungszeit« ergeben, und die Verjährung sei erst vollendet, wenn der Berechtigte noch zwei weitere Möglichkeiten »innerhalb der Verjährungsfrist ungenutzt ließ«. Das Modell gibt in diesem Fall `offen` (`selten_beispiele`). Abfrage am 22. 12. 2026 in den Entscheidungstexten der Justiz: „§ 1484“ mit „Gelegenheiten“, 6 Treffer, die Stellen zu § 1484 gelesen.

## Befunde

* **Unverjährbares (`personenrecht_unverjaehrbar`, `gesetzlicher_verlust_verjaehrt`):** Personenrechtliche Verbindlichkeiten und die Verbindlichkeit zur Teilung oder Grenzbestimmung verjähren nie; ein Recht über Handlungen oder Eigentum nur, wenn das Gesetz den Verlust ausdrücklich an die Nichtausübung knüpft; rückständiger Unterhalt verjährt (§ 1480).
* **Beginn des Untersagungsbesitzes (`untersagungsbesitz_beginnt_mit_fuegung`):** Der Besitz des Untersagungsrechts beginnt mit dem Sichfügen, nicht mit dem Verbot.
* **Teilausübung (`teilausuebung_allein_beschraenkt_nicht`, `beschraenkung_braucht_untersagungsrecht`):** Die Teilausübung allein schränkt das Recht nie ein; die Beschränkung braucht das erworbene oder ersessene Untersagungsrecht.
* **Seltene Rechte (`selten_nicht_schon_nach_dreissig_jahren`, `selten_verjaehrt_gdw`):** Dreißig Jahre allein genügen nicht, es müssen auch drei Gelegenheiten versäumt sein. Am letzten Tag der dreißig Jahre ist noch nicht verjährt (`selten_bis_zum_letzten_tag`).
* **Frist für Begünstigte (`gesetzliche_frist_geht_vor`, `frist_40_nur_ohne_kuerzere_gesetzliche`, `lesarten_beguenstigte_weichen_nur_bei_gmbh_ab`, `gemeinschaft_beguenstigt`, `beguenstigt_traeger`):** Vierzig Jahre nur für begünstigte Personen und nur dort, wo das Gesetz keine kürzere Frist vorsieht (RS0126144: auch nicht die dreißig Jahre des § 1489 Satz 2); wer mit einer begünstigten Person in Gemeinschaft steht, ist ebenso begünstigt.
* **Nicht-Leerheit:** `verjaehrbarkeit_beispiele`, `beguenstigung_beispiele` und `selten_beispiele` erreichen ja, nein und offen.

**Annahmen:** (1) Alle Angaben sind Tatsachen als Eingabe; ob ein Anspruch personenrechtlich ist oder ein Recht „über seine Handlungen und über sein Eigenthum“ besteht, ordnet der Aufrufer ein. (2) § 1485 rechnet mit Jahren, § 1484 mit Kalendertagen; der Beginn der Frist ist Eingabe (RS0034271 nur zitiert). Zu § 1484: Eine Klage am letzten Tag ist rechtzeitig, erst am Tag danach ist verjährt. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, ist die Klage am nächsten Werktag rechtzeitig (Sonntag und Feiertag: § 903 Satz 3 ABGB, `NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`; Rechnung in `Grundlagen.MaterielleFrist`); der Karfreitag bleibt `offen`. Ist eine Hemmung oder Unterbrechung behauptet, ist das Ergebnis nach dem Ende `offen`. Ob es genügt, das Recht erst am nächsten Werktag auszuüben statt zu klagen, ist nicht untersucht. Die Verjährungszeit des § 1484 folgt aus dem Träger des Rechts (`jahre`): dreißig Jahre, für begünstigte Personen vierzig; dass § 1485 Abs 1 auch hier verlängert, ist eine Folgerung aus dem Wortlaut „auch zur Verjährung, vierzig Jahre“. Nach 10 Ob 33/21g beginnt sie mit der ersten konkreten Möglichkeit, das Recht auszuüben; der Tag ist Eingabe. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das Modell setzt das voraus. (3) „Begünstigte Person“ heißt im Modell: Fiskus, Kirche oder Gemeinde (Wortlaut § 1472) und, je nach Lesart, jede oder nicht jede juristische Person.

## Nicht modelliert

* § 1459: der Besitz des Untersagungsrechts nur als Beginn (die Verjährung oder Ersitzung selbst, §§ 313, 351 ABGB, und „alle übrige Erfordernisse“); RS0015582 (Miteigentümerrechte) nur zitiert.
* § 1473: Satz 2 (siehe Wortlautfragen); die Voraussetzung der „Gemeinschaft“ ist Tatsache als Eingabe.
* § 1481: Feststellungsansprüche (RS0034358: im Allgemeinen unverjährbar, zumeist kein rechtliches Interesse), der Unterhaltsanspruch ab Klagstag (RS0033484), die Ausnahme von der Unverjährbarkeit nach dem Familienrecht im Einzelnen.
* § 1482: der zweite Satz (Recht gegen alle Mitglieder einer Gemeinde, nur gegen einzelne ausgeübt), der Umfang der Dienstbarkeit bei der Ausübung (RS0034136, RS0034146).
* § 1484: die Klage, die Gelegenheiten im Einzelnen (Anlass, RS0034172) und die Dienstbarkeiten als Gegenstand der Gebrauchsverjährung (RS0034166, RS0034186).
* § 1485: Abs 2 nur als Vorrang der kürzeren gesetzlichen Frist; die Fristen im Einzelnen (Modul `ABGB.Verjaehrung`); die Frage, ob die Begünstigung auch bei der Frist des § 1489 Satz 2 gilt (RS0126144: nein), nur als Beispiel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1459, 1473, 1481, 1482, 1484, 1485 ABGB (§§ 1472, 1480 zitiert), OGH RS0034145, RS0133971 | `personenrecht_unverjaehrbar`, `untersagungsbesitz_beginnt_mit_fuegung`, `beschraenkung_braucht_untersagungsrecht`, `selten_verjaehrt_gdw`, `gesetzliche_frist_geht_vor`, `frist_40_nur_ohne_kuerzere_gesetzliche`, `lesarten_beguenstigte_weichen_nur_bei_gmbh_ab`, `beguenstigt_traeger`

namespace AustrianLawLean.ABGB.VerjaehrungAusnahmen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristMitHemmung bis_zum_ende_mit_hemmung mit_hemmung_nie_abgelaufen)

/-! ## Unverjährbare Rechte und Verbindlichkeiten (§§ 1459, 1481) -/

/-- Art des Anspruchs im Sinn der §§ 1459, 1481. Der Aufrufer ordnet ein. -/
inductive Anspruch where
  /-- Verbindlichkeit, die im Familien- oder Personenrecht gegründet ist (§ 1481), auch der Unterhalt für die Zukunft (RS0034370). -/
  | personenrecht
  /-- Verbindlichkeit, die dem Recht zusagt, mit seinem Eigentum frei zu schalten: Teilung einer gemeinschaftlichen Sache, Grenzbestimmung (§ 1481). -/
  | teilungOderGrenzbestimmung
  /-- Recht eines Menschen über seine Handlungen und sein Eigentum (§ 1459 Satz 1); `gesetzlicherVerlust`: Das Gesetz knüpft mit der
      unterlassenen Ausübung ausdrücklich den Verlust des Rechts. -/
  | handlungsOderEigentumsrecht (gesetzlicherVerlust : Bool)
  /-- Rückständige jährliche Leistung, insbesondere Unterhaltsbeiträge: Die Forderung erlischt in drei Jahren (§ 1480). -/
  | rueckstaendigerUnterhalt
  /-- Ein sonstiger Anspruch: Die §§ 1459 und 1481 sagen dazu nichts. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- §§ 1459 Satz 1, 1481, 1480: Kann der Anspruch verjähren? -/
def verjaehrbar : Anspruch → Wertung
  | .personenrecht => nein
  | .teilungOderGrenzbestimmung => nein
  | .handlungsOderEigentumsrecht gesetzlicherVerlust => ofBool gesetzlicherVerlust
  | .rueckstaendigerUnterhalt => ja
  | .sonstiger => offen

/-- **Befund (§ 1481):** Personenrechtliche Verbindlichkeiten und die Verbindlichkeit zur Teilung oder Grenzbestimmung können nicht verjähren. -/
theorem personenrecht_unverjaehrbar :
    verjaehrbar .personenrecht = nein ∧ verjaehrbar .teilungOderGrenzbestimmung = nein := by decide

/-- **Befund (§ 1459 Satz 1):** Ein Recht über Handlungen oder Eigentum verjährt nur, wenn das Gesetz den Verlust ausdrücklich an die Nichtausübung
    knüpft. -/
theorem gesetzlicher_verlust_verjaehrt (g : Bool) :
    verjaehrbar (.handlungsOderEigentumsrecht g) = ja ↔ g = true := by
  cases g <;> simp [verjaehrbar, ofBool]

/-- Beispiele zu allen Ausgängen: rückständiger Unterhalt (§ 1480) verjährt, der Unterhalt für die Zukunft nicht, ein sonstiger Anspruch ist offen. -/
theorem verjaehrbarkeit_beispiele :
    verjaehrbar .rueckstaendigerUnterhalt = ja ∧ verjaehrbar .personenrecht = nein ∧ verjaehrbar .sonstiger = offen ∧
    verjaehrbar (.handlungsOderEigentumsrecht false) = nein := by decide

/-- § 1459 Satz 2: Der Besitz des Untersagungsrechts beginnt mit dem Augenblick, in dem sich der andere dem Verbot oder der Verhinderung
    gefügt hat (`none`: gefügt hat er sich nicht, kein Besitz). -/
def untersagungsbesitzBeginn (_verbotAm : Datum) (gefuegtAm : Option Datum) : Option Datum := gefuegtAm

/-- **Befund (§ 1459 Satz 2):** Der Beginn hängt nur vom Sichfügen ab, nicht vom Tag des Verbots. -/
theorem untersagungsbesitz_beginnt_mit_fuegung (v1 v2 : Datum) (g : Option Datum) :
    untersagungsbesitzBeginn v1 g = untersagungsbesitzBeginn v2 g ∧ untersagungsbesitzBeginn v1 none = none := by
  simp [untersagungsbesitzBeginn]

/-! ## Teilausübung (§ 1482) -/

/-- § 1482 Satz 1: Wer ein Recht auf fremdem Grund nur auf einem Teil oder nur auf eine Weise ausübt, wird in seinem Recht nicht eingeschränkt;
    die Beschränkung muss durch Erwerbung oder Ersitzung des Untersagungs- oder Hinderungsrechts bewirkt werden. -/
def beschraenkt (teilausuebung untersagungsrechtErworben : Bool) : Bool := teilausuebung && untersagungsrechtErworben

/-- **Befund (§ 1482):** Die Teilausübung allein schränkt das Recht nie ein, auch nicht nach noch so langer Zeit. -/
theorem teilausuebung_allein_beschraenkt_nicht : beschraenkt true false = false := by decide

/-- **Befund (§ 1482):** Eine Beschränkung braucht das erworbene oder ersessene Untersagungsrecht; ohne Teilausübung gibt es nichts zu beschränken. -/
theorem beschraenkung_braucht_untersagungsrecht (t u : Bool) (h : beschraenkt t u = true) : u = true ∧ t = true := by
  cases t <;> cases u <;> simp_all [beschraenkt]

/-! ## Begünstigte Personen und Fristlänge (§§ 1473, 1485) -/

/-- Wer eine begünstigte Person im Sinn des § 1472 sein kann (Eingabe des Aufrufers). -/
inductive Traeger where
  /-- Fiskus: Verwalter der Staatsgüter und des Staatsvermögens (§ 1472 Satz 1). -/
  | fiskus
  /-- Verwalter der Güter der Kirchen oder Gemeinden (§ 1472 Satz 1). -/
  | kircheOderGemeinde
  /-- Eine unternehmerisch tätige GmbH, die weder durch oder aufgrund eines Gesetzes gegründet wurde noch einer öffentlich-rechtlichen
      Konzessionspflicht unterliegt (RS0133971). -/
  | unternehmerischeGmbH
  /-- Eine sonstige juristische Person des privaten Rechts (nicht die GmbH aus RS0133971). -/
  | sonstigeJuristischePerson
  /-- Eine natürliche Person (im Wortlaut des § 1472 nicht genannt). -/
  | natuerlichePerson
  deriving DecidableEq, Repr

/-- Lesarten zu „begünstigte Person“ (Spannung im Dateikopf). -/
inductive LesartBeguenstigte where
  /-- RS0034145: Allen juristischen Personen des öffentlichen und des privaten Rechtes kommt die Frist zugute. -/
  | allgemein
  /-- RS0133971: Nicht jede unternehmerisch tätige GmbH ist eine erlaubte Körperschaft. -/
  | erlaubteKoerperschaft
  deriving DecidableEq, Repr

/-- Ist der Träger begünstigt (§ 1472 Satz 1 und die Rechtsprechung)? -/
def beguenstigt (l : LesartBeguenstigte) : Traeger → Bool
  | .fiskus => true
  | .kircheOderGemeinde => true
  | .unternehmerischeGmbH => l == .allgemein
  | .sonstigeJuristischePerson => true
  | .natuerlichePerson => false

/-- **Befund (§ 1472):** Fiskus, Kirche und Gemeinde sind in jeder Lesart begünstigt, eine natürliche Person nie. -/
theorem beguenstigt_traeger (l : LesartBeguenstigte) :
    beguenstigt l .fiskus = true ∧ beguenstigt l .kircheOderGemeinde = true ∧ beguenstigt l .sonstigeJuristischePerson = true ∧
    beguenstigt l .natuerlichePerson = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

/-- § 1473 Satz 1: Wer mit einer begünstigten Person in Gemeinschaft steht, dem kommt dieselbe Begünstigung zustatten. -/
def beguenstigtOderGemeinschaft (l : LesartBeguenstigte) (t : Traeger) (gemeinschaftMitBeguenstigtem : Bool) : Bool :=
  beguenstigt l t || gemeinschaftMitBeguenstigtem

/-- § 1485: Maßgebende Jahre des Nichtgebrauchs: Hat das Gesetz einen kürzeren Zeitraum ausgemessen, gilt der (Abs 2); sonst für Begünstigte vierzig
    Jahre (Abs 1), sonst dreißig (§ 1478). -/
def jahre (l : LesartBeguenstigte) (t : Traeger) (gemeinschaft : Bool) (gesetzlicheFrist : Option Nat) : Nat :=
  match gesetzlicheFrist with
  | some n => n
  | none => if beguenstigtOderGemeinschaft l t gemeinschaft then 40 else 30

/-- **Befund (§ 1485 Abs 2, RS0126144):** Eine ausdrücklich bestimmte gesetzliche Frist gilt auch für Begünstigte, etwa die dreißig Jahre des
    § 1489 Satz 2. -/
theorem gesetzliche_frist_geht_vor (l : LesartBeguenstigte) (t : Traeger) (g : Bool) (n : Nat) :
    jahre l t g (some n) = n := by
  rfl

/-- **Befund (§ 1485 Abs 1):** Ohne kürzere gesetzliche Frist sind es vierzig Jahre genau für Begünstigte (auch kraft Gemeinschaft). -/
theorem frist_40_nur_ohne_kuerzere_gesetzliche (l : LesartBeguenstigte) (t : Traeger) (g : Bool) :
    jahre l t g none = 40 ↔ beguenstigtOderGemeinschaft l t g = true := by
  cases h : beguenstigtOderGemeinschaft l t g <;> simp [jahre, h]

/-- **Befund (§ 1473 Satz 1):** Die Gemeinschaft mit einer begünstigten Person begünstigt auch den, der selbst nicht begünstigt ist. -/
theorem gemeinschaft_beguenstigt (l : LesartBeguenstigte) :
    beguenstigtOderGemeinschaft l .natuerlichePerson true = true ∧ beguenstigtOderGemeinschaft l .natuerlichePerson false = false := by
  cases l <;> decide

/-- **Befund (Spannung zu § 1485):** Die Lesarten weichen genau bei der unternehmerisch tätigen GmbH ab. -/
theorem lesarten_beguenstigte_weichen_nur_bei_gmbh_ab (t : Traeger) :
    beguenstigt .allgemein t ≠ beguenstigt .erlaubteKoerperschaft t ↔ t = .unternehmerischeGmbH := by
  cases t <;> decide

/-- Beispiele: Stadtgemeinde 40 Jahre; GmbH je nach Lesart 40 oder 30; natürliche Person 30, bei Gemeinschaft mit einer begünstigten Person 40;
    die dreißig Jahre des § 1489 Satz 2 bleiben dreißig. -/
theorem beguenstigung_beispiele :
    jahre .allgemein .kircheOderGemeinde false none = 40 ∧ jahre .allgemein .unternehmerischeGmbH false none = 40 ∧
    jahre .erlaubteKoerperschaft .unternehmerischeGmbH false none = 30 ∧ jahre .allgemein .natuerlichePerson false none = 30 ∧
    jahre .allgemein .natuerlichePerson true none = 40 ∧ jahre .allgemein .fiskus false (some 30) = 30 := by decide

/-! ## Seltene Rechte (§ 1484) -/

/-- Tatsachen zu § 1484. Keine Voreinstellungen. -/
structure SeltenesRecht where
  /-- Wem das Recht zusteht; danach richtet sich die Verjährungszeit (`jahre`). -/
  traeger : Traeger
  /-- Er steht mit einer begünstigten Person in Gemeinschaft (§ 1473 Satz 1). -/
  gemeinschaft : Bool
  /-- Beginn der Verjährungszeit: die erste konkrete Möglichkeit, das Recht auszuüben (10 Ob 33/21g). -/
  beginn : Datum
  /-- Gelegenheiten, die während der Verjährungszeit versäumt wurden (mit Möglichkeit und Anlass, RS0034172). -/
  versaeumtInDerZeit : Nat
  /-- Gelegenheiten, die erst nach der Verjährungszeit und vor der Klage versäumt wurden. -/
  versaeumtDanach : Nat
  /-- Eine Hemmung oder Unterbrechung ist behauptet. -/
  hemmungBehauptet : Bool
  deriving DecidableEq, Repr

/-- Der letzte Tag der Verjährungszeit des § 1484, noch ohne Verschiebung: dreißig Jahre ab dem Beginn, für Begünstigte vierzig (`jahre`). -/
def seltenEnde (l : LesartBeguenstigte) (s : SeltenesRecht) : Datum := s.beginn.plusJahre (jahre l s.traeger s.gemeinschaft none)

/-- § 1484: Wurden drei Gelegenheiten „während der Verjährungszeit“ versäumt? Kommt die dritte erst danach, ist das Ergebnis `offen` (siehe die
    Wortlautfrage im Kopf). -/
def dreiGelegenheiten (s : SeltenesRecht) : Wertung :=
  if 3 ≤ s.versaeumtInDerZeit then ja else if 3 ≤ s.versaeumtInDerZeit + s.versaeumtDanach then offen else nein

/-- § 1484: Ist ein selten ausübbares Recht verjährt, wenn am Tag `klage` geklagt wird? Nötig sind der Ablauf der Verjährungszeit (`seltenEnde`)
    und drei in dieser Zeit versäumte Gelegenheiten (`dreiGelegenheiten`). Am letzten Tag `nein`. -/
def selteneVerjaehrung (k : Fristkalender) (l : LesartBeguenstigte) (s : SeltenesRecht) (klage : Datum) : Wertung :=
  und (nicht (inFristMitHemmung k (seltenEnde l s) klage s.hemmungBehauptet)) (dreiGelegenheiten s)

/-- **Befund (§ 1484, RS0034139):** Dreißig Jahre Nichtgebrauch allein genügen nicht, auch nach noch so langer Zeit nicht: Bei insgesamt weniger als
    drei versäumten Gelegenheiten ist nie verjährt. -/
theorem selten_nicht_schon_nach_dreissig_jahren (k : Fristkalender) (l : LesartBeguenstigte) (s : SeltenesRecht) (t : Datum)
    (hg : s.versaeumtInDerZeit + s.versaeumtDanach < 3) : selteneVerjaehrung k l s t = nein := by
  have h1 : ¬ 3 ≤ s.versaeumtInDerZeit := by omega
  have h2 : ¬ 3 ≤ s.versaeumtInDerZeit + s.versaeumtDanach := by omega
  cases hc : inFristMitHemmung k (seltenEnde l s) t s.hemmungBehauptet <;> simp [selteneVerjaehrung, dreiGelegenheiten, hc, h1, h2, und, nicht]

/-- **Befund (§ 1484):** Verjährt ist genau dann sicher, wenn die Zeit abgelaufen ist und in ihr mindestens drei Gelegenheiten versäumt wurden. -/
theorem selten_verjaehrt_gdw (k : Fristkalender) (l : LesartBeguenstigte) (s : SeltenesRecht) (t : Datum) :
    selteneVerjaehrung k l s t = ja ↔ (inFristMitHemmung k (seltenEnde l s) t s.hemmungBehauptet = nein ∧ 3 ≤ s.versaeumtInDerZeit) := by
  by_cases hg : 3 ≤ s.versaeumtInDerZeit <;> by_cases hd : 3 ≤ s.versaeumtInDerZeit + s.versaeumtDanach <;>
    cases hc : inFristMitHemmung k (seltenEnde l s) t s.hemmungBehauptet <;>
    simp [selteneVerjaehrung, dreiGelegenheiten, hc, hg, hd, und, nicht]

/-- **Befund (§ 1484):** Bis zum letzten Tag der Frist, diesen eingeschlossen, ist nie verjährt. -/
theorem selten_bis_zum_letzten_tag (k : Fristkalender) (l : LesartBeguenstigte) (s : SeltenesRecht) (t : Datum)
    (hk : Datum.le t (seltenEnde l s) = true) : selteneVerjaehrung k l s t = nein := by
  rw [selteneVerjaehrung, bis_zum_ende_mit_hemmung k _ t _ hk]; rfl

/-- Beispieldaten: Recht einer natürlichen Person, erste Möglichkeit am 10. 6. 1997, drei Gelegenheiten in der Zeit versäumt. -/
def seltenJuni1997 : SeltenesRecht :=
  { traeger := .natuerlichePerson, gemeinschaft := false, beginn := ⟨1997, 6, 10⟩, versaeumtInDerZeit := 3, versaeumtDanach := 0,
    hemmungBehauptet := false }

/-- Beispiele zu den Grenzen. Beginn 10. 6. 1997: Klage am Donnerstag, 10. 6. 2027, nicht verjährt; am 11. 6. verjährt, mit nur zwei versäumten
    Gelegenheiten nicht, bei behaupteter Hemmung `offen`; steht das Recht einer Gemeinde zu (vierzig Jahre), nicht verjährt. Kommt die dritte
    Gelegenheit erst nach den dreißig Jahren, `offen`. -/
theorem selten_beispiele :
    selteneVerjaehrung (argKalender .offen) .allgemein seltenJuni1997 ⟨2027, 6, 10⟩ = nein ∧
    selteneVerjaehrung (argKalender .offen) .allgemein seltenJuni1997 ⟨2027, 6, 11⟩ = ja ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with versaeumtInDerZeit := 2 } ⟨2027, 6, 11⟩ = nein ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with versaeumtInDerZeit := 2, versaeumtDanach := 1 } ⟨2032, 6, 11⟩ = offen ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with hemmungBehauptet := true } ⟨2027, 6, 11⟩ = offen ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with traeger := .kircheOderGemeinde } ⟨2027, 6, 11⟩ = nein ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with gemeinschaft := true } ⟨2027, 6, 11⟩ = nein := by
  decide +kernel

/-- Beispiele zum Kalender. Beginn 14. 7. 1999, Ende am Samstag, 14. 7. 2029: am Montag, 16. 7., nicht verjährt, am 17. 7. verjährt. Beginn
    26. 3. 1997, Ende am Karfreitag, 26. 3. 2027: am Dienstag nach Ostern `offen`. Beginn 29. 2. 2000, Ende am Donnerstag, 28. 2. 2030: an diesem
    Tag nicht verjährt, am 1. 3. verjährt. Bei der unternehmerisch tätigen GmbH kommt es auf die Lesart an (vierzig oder dreißig Jahre). -/
theorem selten_kalender_beispiele :
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with beginn := ⟨1999, 7, 14⟩ } ⟨2029, 7, 16⟩ = nein ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with beginn := ⟨1999, 7, 14⟩ } ⟨2029, 7, 17⟩ = ja ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with beginn := ⟨1997, 3, 26⟩ } ⟨2027, 3, 30⟩ = offen ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with beginn := ⟨2000, 2, 29⟩ } ⟨2030, 2, 28⟩ = nein ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with beginn := ⟨2000, 2, 29⟩ } ⟨2030, 3, 1⟩ = ja ∧
    selteneVerjaehrung (argKalender .offen) .allgemein { seltenJuni1997 with traeger := .unternehmerischeGmbH } ⟨2027, 6, 11⟩ = nein ∧
    selteneVerjaehrung (argKalender .offen) .erlaubteKoerperschaft { seltenJuni1997 with traeger := .unternehmerischeGmbH } ⟨2027, 6, 11⟩ = ja := by
  decide +kernel

end AustrianLawLean.ABGB.VerjaehrungAusnahmen

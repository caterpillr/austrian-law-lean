import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Mangel der Prozessfähigkeit, Prozesskurator und Kosten (§§ 6 bis 10 ZPO)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Zivilprozessordnung (ZPO, Gesetzesnummer `10001699`): § 6 (`NOR12020136`), § 6a (`NOR40192649`), § 7 (`NOR12020138`), § 8 (`NOR12020139`), § 9 (`NOR12020140`), § 10 (`NOR12020141`).

Dieses Modul bildet das Vorgehen bei Mangel der Prozessfähigkeit nach den §§ 6 bis 10 ZPO ab.

Zitate:
* **§ 6 ZPO:**
  * § 6 Abs 1: „Der Mangel der Processfähigkeit, der gesetzlichen Vertretung, sowie der etwa erforderlichen besonderen Ermächtigung zur Processführung ist in jeder Lage des Rechtsstreites von amtswegen zu berücksichtigen.“
  * § 6 Abs 2 Satz 1: „Kann dieser Mangel beseitigt werden, so hat das Gericht die hiezu erforderlichen Aufträge zu ertheilen und zu ihrer Erfüllung von amtswegen eine angemessene Frist zu bestimmen, bis zu deren fruchtlosem Ablaufe der Ausspruch über die Rechtsfolgen des Mangels aufgeschoben bleibt.“
  * § 6 Abs 2 Satz 2: „Ist jedoch mit dem Verzuge für die processunfähige Partei Gefahr verbunden, so kann diese oder die für dieselbe als Vertreter einschreitende Person noch vor Ablauf dieser Frist, vorbehaltlich der Beseitigung des Mangels, zur Vornahme der nothwendigen Proceßhandlungen zugelassen werden.“
  * § 6 Abs 3 Satz 1: „Die im Absatz 2 bezeichneten gerichtlichen Verfügungen können durch ein abgesondertes Rechtsmittel nicht angefochten werden.“
  * § 6 Abs 3 Satz 2: „Eine Verlängerung der zur Behebung des Mangels gewährten Frist ist nur dann zulässig, wenn die Behebung des Mangels durch Umstände behindert wird, auf deren Beseitigung die Partei oder deren Vertreter einen Einfluß zu nehmen nicht vermag.“
* **§ 6a ZPO:**
  * § 6a Satz 1: „Ergeben sich bei einer Partei, die der inländischen Pflegschaftsgerichtsbarkeit (§ 110 JN) unterliegt, Anzeichen dafür, dass sie aufgrund einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung ihrer Entscheidungsfähigkeit dieses Gerichtsverfahren nicht ohne Gefahr eines Nachteils für sich selbst besorgen kann, so ist das Pflegschaftsgericht zu verständigen.“
  * § 6a Satz 2: „Das Pflegschaftsgericht hat dem Prozeßgericht ehestens mitzuteilen, ob ein (einstweiliger) Erwachsenenvertreter bestellt oder sonst eine entsprechende Maßnahme getroffen wird.“
  * § 6a Satz 3: „An die Entscheidung des Pflegschaftsgerichts ist das Prozeßgericht gebunden.“
  * § 6a Satz 4: „Der § 6 Abs. 2 zweiter Satz und Abs. 3 erster Satz ist sinngemäß anzuwenden.“
* **§ 7 ZPO:**
  * § 7 Abs 1: „Wenn der Mangel der Processfähigkeit, der gesetzlichen Vertretung oder der Ermächtigung zur Processführung nicht beseitigt werden kann, oder doch die hiezu gewährte Frist fruchtlos abgelaufen ist, hat das Gericht erster oder höherer Instanz, bei welchem die Rechtssache eben anhängig ist, die Nichtigkeit des von dem Mangel betroffenen Verfahrens durch Beschluss auszusprechen.“
  * § 7 Abs 2: „Dieser Ausspruch kann nicht erfolgen, wenn demselben in Ansehung des Grundes der Nichtigkeit eine von demselben oder von einem anderen inländischen Gerichte gefällte, noch bindende Entscheidung entgegensteht.“
* **§ 8 ZPO:**
  * § 8 Abs 1: „Soll wider eine processunfähige Partei, die eines gesetzlichen Vertreters entbehrt, eine Processhandlung vorgenommen werden, und wäre mit dem Verzuge für den Gegner der processunfähigen Partei Gefahr verbunden, so hat das Processgericht auf dessen Antrag für die processunfähige Partei einen Curator zu bestellen.“
  * § 8 Abs 2: „Der Curator hat für diese Partei bis zum Eintreten des gesetzlichen Vertreters am gerichtlichen Verfahren theilzunehmen und, wenn nöthig, die Bestellung des gesetzlichen Vertreters durch geeignete Anträge zu veranlassen.“
* **§ 9 ZPO:**
  * § 9 Abs 1 Satz 1: „Die Entscheidung über einen im Sinne des §.“
  * § 9 Abs 1 Satz 2: „8 Absatz 1, gestellten Antrag erfolgt durch Beschluss und, wenn der Antrag nicht bei einer mündlichen Verhandlung gestellt wurde, ohne vorhergehende mündliche Verhandlung.“
  * § 9 Abs 1 Satz 3: „Es können jedoch vor der Entscheidung alle zur Aufklärung erforderlichen Erhebungen eingeleitet werden.“
  * § 9 Abs 2: „Im Verfahren vor Gerichtshöfen hat über den Antrag, wenn derselbe nicht während einer mündlichen Verhandlung gestellt wird, der Vorsitzende des Senates zu entscheiden, dem die Rechtssache zugewiesen ist.“
  * § 9 Abs 3: „Das Gleiche gilt in allen anderen Fällen, in welchen nach den Bestimmungen des bürgerlichen Rechtes oder nach diesem Gesetze durch das Processgericht für eine Partei in bürgerlichen Streitsachen ein Curator zu bestellen ist.“
* **§ 10 ZPO:**
  * § 10: „Die durch die Prozeßführung verursachten, zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendigen Kosten (§ 41) eines vom Prozeßgericht oder von einem anderen Gerichte bestellten Kurators hat die Partei, durch deren Prozeßhandlung die Bestellung oder Mitwirkung des Kurators veranlaßt wurde, unbeschadet eines ihr etwa zustehenden Ersatzanspruches zu bestreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. 12. 2026, Justiz, mit Text, `ris.py judikatur "ZPO §<nr>"`, je Paragraph die ersten zehn Treffer gelesen: § 6 (116 Treffer), § 6a (24), § 7 (23), § 8 (38), § 9 (3, alle gelesen), § 10 (35). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **§ 6, OGH RS0065355** (`ECLI:AT:OGH0002:1995:RS0065355`): »§§ 6 und 7 ZPO gelten sinngemäß im Verfahren außer Streitsachen. Kann demnach ein Mangel der gesetzlichen Vertretung beseitigt werden, so hat das Gericht gemäß § 6 Abs 2 ZPO zwingend einen Sanierungsversuch zu unternehmen.« Das Gericht hat bei behebbarem Mangel zwingend einen Sanierungsversuch zu unternehmen; das Modell: Ist der Mangel behebbar und noch keine Frist bestimmt, ist das Vorgehen `auftragUndFristBestimmen`.
* **§ 6, OGH RS0118612** (`ECLI:AT:OGH0002:2004:RS0118612`): »Das Gericht hat in jeder Lage des Verfahrens - auch noch im Rechtsmittelverfahren - die Einbeziehung des gesetzlichen Vertreters zu veranlassen und ihm die Möglichkeit einer Genehmigung bisher unwirksamer Prozesshandlungen der vom Vertretungsmangel betroffenen Partei zu eröffnen.« Die Berücksichtigung gilt in jeder Lage, auch im Rechtsmittelverfahren (`mangel_in_jeder_lage`).
* **§ 6, OGH RS0035373** (`ECLI:AT:OGH0002:1952:RS0035373`): »Der Mangel der besonderen Ermächtigung zur Prozessführung ist in jeder Lage des Verfahrens von Amts wegen wahrzunehmen und es kann dieser Mangel auch nachträglich, somit auch im Rechtsmittelverfahren, behoben werden.« Der Mangel ist in jeder Lage von Amts wegen wahrzunehmen und kann auch im Rechtsmittelverfahren behoben werden.
* **§ 6, OGH RS0118613** (`ECLI:AT:OGH0002:2004:RS0118613`): »Die Außerachtlassung der Verpflichtung des Gerichts nach § 6 Abs 2 ZPO stellt einen schweren Verstoß gegen die Prozessgesetze dar, der einen Beschluss auf« Die Missachtung von § 6 Abs 2 ist ein schwerer Verstoß; das Modell hält die Pflicht (`auftragUndFristBestimmen`) fest, rechnet die Folge der Missachtung nicht.
* **§ 6a, OGH RS0035270** (`ECLI:AT:OGH0002:1987:RS0035270`): »Das Prozessgericht darf, wenn eine Partei der inländischen Pflegschaftsgerichtsbarkeit unterliegt, niemals selbst die Prozessfähigkeit von Parteien, für die kein Sachwalter bestellt wurde,« Das Prozessgericht prüft die Prozessfähigkeit solcher Parteien nicht selbst; das Modell lässt die Eingabe `prozessgerichtGebunden` an die Entscheidung des Pflegschaftsgerichts anknüpfen.
* **§ 6, OGH RS0037720** (`ECLI:AT:OGH0002:1987:RS0037720`): »Der Schlusssatz des § 6 a ZPO gilt nur für jene Beschlüsse, mit denen das Prozessgericht ungeachtet der erfolgten Verständigung des Pflegschaftsgerichtes wegen Gefahr in Verzug die Partei, an deren Prozessfähigkeit es zweifelte, zur Vornahme notwendiger Prozesshandlungen zuließ.« Das ist die Einschränkung des Schlusssatzes (sinngemäße Anwendung): Er betrifft nur die Zulassung bei Gefahr (`abgesondertAnfechtbar`).
* **§ 7, OGH RS0035572** (`ECLI:AT:OGH0002:1955:RS0035572`): »Prozesshindernisse können in höherer Instanz auch von Amts wegen nicht mehr wahrgenommen werden, wenn eine noch bindende Entscheidung über das Prozesshindernis entgegensteht.« Das ist § 7 Abs 2 (`bindende_entscheidung_verhindert`).
* **§ 7, OGH RS0035241** (`ECLI:AT:OGH0002:1977:RS0035241`): »Der Nichtigkeitsgrund der mangelnden Prozessfähigkeit oder der mangelnden gesetzlichen Vertretung führt nur dann zur Nichtigerklärung des gesamten Verfahrens und zur Zurückweisung der Klage, wenn er in Ansehung des Klägers gegeben ist und schon im Zeitpunkt der Klagserhebung vorhanden war;« Das Modell rechnet nicht, in wessen Person der Nichtigkeitsgrund liegt oder seit wann er besteht; es führt nur den Ausspruch nach § 7 Abs 1.
* **§ 8, OGH RS0035315** (`ECLI:AT:OGH0002:1968:RS0035315`): »Ein Prozesskurator nach § 8 ZPO kann auch vom Berufungsgericht bestellt werden.« Auch das Berufungsgericht kann den Kurator bestellen; das Modell nimmt die Ebene des Gerichts nicht als Eingabe.
* **§ 8, OGH RS0121772** (`ECLI:AT:OGH0002:2007:RS0121772`): »Die Bestellung eines Vertreters für psychisch kranke und geistig behinderte Personen (§ 273 ABGB), die der inländischen Gerichtsbarkeit unterliegen (§ 110 JN), wurde zwar ausschließlich dem Sachwalterschaftsgericht übertragen, § 8 ZPO kommt aber dennoch zur Anwendung, wenn Gefahr in Verzug besteht.« Der Prozesskurator nach § 8 ist neben dem Sachwalterschaftsgericht bei Gefahr im Verzug möglich; das Modell sieht Gefahr im Verzug für den Gegner als Wertung (`kuratorBestellen`).
* **§ 10, OLG RW0000497** (`ECLI:AT:OLG0009:2010:RW0000497`): »Nach § 10 ZPO hat die veranlassende (verursachende) Partei die Kuratorkosten (im Zivilprozess) zunächst selbst zu bevorschussen.« Die veranlassende Partei hat die Kuratorkosten zunächst selbst zu bevorschussen, der Kurator hat einen direkten Anspruch gegen sie: das ist § 10 (`kuratorkostenBestreiten`).
* **§§ 6 bis 10, gelesen, nicht verwertet:** RS0035154, RS0049197, RS0005758, RS0059247 und RS0035331 (§ 6: Zeitpunkt der Vollmacht, Klagsänderung, Außerstreitverfahren, Gemeinde, Revisionsgericht), RS0111270, RS0037059, RS0035234, RS0035228, RS0110082, RS0135242, RS0107438 und RS0122225 (§ 6a: Zustellwesen, Unterbrechung, Bindung, Rechtsgestaltung, Sanierung), RS0065355 und die weiteren Rechtssätze zu § 7 (RS0035434, RS0035338, RS0005727, RS0035247, RS0035288, RW0000355, RS0035164: Verfahren außer Streitsachen, Einzelfälle), zu § 8 (RS0049011, RS0049150, RS0021322, RS0049275, RS0113944, RS0049239, RS0000658, RW0000619: Wirkungsbereich des Kurators, Notgeschäftsführer), zu § 9 (RS0049294, RS0049303, RS0035289) und zu § 10 (RWZ0000208, RFE0100026, RFE0100019, RW0000462, RW0000346, RW0000345, RW0000198, RS0035322, RS0129741: Bevorschussung, Kostenbestimmung, Rekurskosten, Zuständigkeit).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 6 Abs 2 Satz 1 sagt „angemessene Frist“; wie lang sie ist, entscheidet das Gericht (Eingabe `Mangel.fristEnde`). Zwei Wertungen bleiben Eingaben: ob der Mangel beseitigt werden „kann“ (`Mangel.behebbar`) und ob mit dem Verzug Gefahr verbunden ist.
* § 7 Abs 1 nennt zwei Fälle: Der Mangel kann nicht beseitigt werden, oder die Frist ist fruchtlos abgelaufen. Das Modell lässt den fruchtlosen Ablauf (er steht fest) eine offene Behebbarkeit schlagen (`fruchtlose_frist_schlaegt_offen`).
* § 7 Abs 2 verbietet den Ausspruch bei entgegenstehender bindender Entscheidung. Das Modell wendet es nur an, wo die Nichtigkeit sonst feststeht; bei offener Behebbarkeit könnte noch ein Auftrag ergehen (`bindende_entscheidung_offen_bleibt_offen`).
* § 6 Abs 3 Satz 2: „nur dann zulässig“ ist eine notwendige Bedingung; ist sie erfüllt, folgt daraus nicht, dass die Verlängerung zu gewähren ist (`Verlaengerung.nichtAusgeschlossen`, kein Umkehrschluss).
* § 6a Satz 4 erklärt „§ 6 Abs. 2 zweiter Satz und Abs. 3 erster Satz“ für sinngemäß anwendbar; das Modell wendet Abs 3 Satz 1 bei § 6a nur auf die Zulassung bei Gefahr an (OGH RS0037720), nicht auf Aufträge und Fristsetzung, die § 6a nicht nennt.
* § 8 Abs 1 verlangt einen Antrag des Gegners; ohne Antrag regelt § 8 die Bestellung nicht (`kurator_ohne_antrag_nicht_offen`). Für die Bestellung von Amts wegen in anderen Fällen siehe § 9 Abs 3 (nur das Verfahren, `giltAuchFuerAndereKuratorfaelle`).
* § 9 Abs 1 Satz 1 und 2 sind im RIS-Text an der Abkürzung „§.“ in zwei Sätze geteilt („im Sinne des §.“ und „8 Absatz 1, gestellten Antrag …“); das Modell liest sie als einen Satz.

## Befunde

* **Frist und Ausspruch (`frist_grenze`, `frist_laeuft_vor_ende`, `unbehebbar_nichtigkeit`, `fruchtlose_frist_schlaegt_offen`, `offen_bleibt_offen`, `behebbar_ohne_frist_auftrag`, `ohne_mangel_nichts`):** Am Fristende läuft die Frist noch, am Tag danach ist sie fruchtlos abgelaufen und die Nichtigkeit auszusprechen. Das Fristende selbst rechnet `gerichtlicheFristEnde` nach § 125 Abs 2 und § 126 Abs 2 ZPO (`frist_sonntag_wird_montag`, `frist_werktag_bleibt`).
* **Von Amts wegen (`mangel_in_jeder_lage`):** Solange der Mangel besteht, ist das Vorgehen nie „kein Mangel“; es gibt keine Eingabe „Antrag“.
* **Bindende Entscheidung (`bindende_entscheidung_verhindert`, `bindende_entscheidung_nach_fristablauf`, `bindende_entscheidung_nicht_beim_auftrag`, `bindende_entscheidung_offen_bleibt_offen`):** Der Ausspruch ist ausgeschlossen, wo er sonst feststünde; der Auftrag bleibt möglich.
* **Zulassung, Rechtsmittel, Verlängerung (`zulassung_beispiele`, `anfechtung_beispiele`, `verlaengerung_nur_bei_unbeeinflussbarer_behinderung`):** Bei Gefahr im Verzug besteht die Befugnis zur Zulassung (keine Pflicht); die Verfügungen des Abs 2 sind nicht gesondert anfechtbar, bei § 6a nur die Zulassung.
* **Verständigung des Pflegschaftsgerichts (`verstaendigung_beispiele`, `mitteilung_und_bindung`):** Fehlt die inländische Pflegschaftsgerichtsbarkeit feststehend, regelt § 6a nichts, auch bei offenen Anzeichen.
* **Kurator (`kurator_alle_voraussetzungen`, `kurator_ohne_antrag_nicht_offen`, `kurator_mit_vertreter_nicht_offen`, `kurator_prozessfaehige_partei_nicht_offen`, `kurator_ohne_prozesshandlung_nicht_offen`, `kurator_teilnahme_grenze`, `kurator_antraege_beispiele`):** Die Bestellung ist Pflicht, wenn alle Tatsachen feststehen und Gefahr im Verzug für den Gegner besteht; fehlt eine Tatsache, ist das Ergebnis nicht offen. Die Teilnahme endet mit dem Eintreten des gesetzlichen Vertreters.
* **Verfahren und Kosten (`form_ist_beschluss`, `verhandlung_grenze`, `erhebungen_beispiele`, `vorsitzender_beispiele`, `andere_kuratorfaelle`, `kosten_veranlasser`, `kosten_nicht_veranlasser_nicht_offen`):** Beschluss; ohne vorhergehende Verhandlung, wenn der Antrag nicht in einer Verhandlung gestellt wurde; der Vorsitzende nur vor Gerichtshöfen bei Senatszuweisung; die Kuratorkosten trägt die veranlassende Partei, für die andere begründet § 10 keine Pflicht.
* **Monotonie:** `vorgehen_monoton` und `kuratorBestellen_monoton` (Schnittstelle `Grundlagen.WertungSchnittstelle`).

**Annahmen:**
* Das Fristende der gerichtlichen Frist ist Eingabe (`Mangel.fristEnde`); `gerichtlicheFristEnde` berechnet es aus einer Frist in Tagen. Die Karfreitag-Annahme zur Notifikation nach dem Europäischen Fristenübereinkommen spielt für § 126 Abs 2 keine Rolle (`Regel.zpo126`).
* Der fruchtlose Ablauf setzt voraus, dass der Mangel noch besteht; eine Behebung innerhalb der Frist ist die Eingabe `besteht := false`.
* Die Frist ist keine Rückwärtsfrist; eine Verschiebung nach § 126 Abs 2 ist daher richtig angewendet.

## Mutationstest

`tools/mutiere.py`: 53 Mutanten, 41 gültig, 40 getötet, 1 überlebt, 12 ungültig. Sätze ohne brechenden Mutanten (6 von 37: `zpo126_karfreitag_unabhaengig`, `zulassung_beispiele`, `anfechtung_beispiele`, `kuratorBestellen_monoton`, `erhebungen_beispiele`, `kosten_nicht_veranlasser_nicht_offen`). `zpo126_karfreitag_unabhaengig` hält fest, dass der Karfreitag-Parameter von `Regel.zpo126.verschiebe` ohne Einfluss ist; der Überlebende, der ihn auf `true` setzt, ist gleichwertig (der Satz selbst bricht keinen Mutanten, weil er nur diese Gleichwertigkeit ausdrückt). Die Sätze ohne brechenden Mutanten sind Beispielsätze zu Definitionen, deren Mutanten andere Sätze desselben Moduls brechen, und allgemeine Monotonie- und Aussagesätze, die kein Mutant des Werkzeugs verletzt; weitere Prüfung ist nicht erfolgt. Ohne gültigen Mutanten des Werkzeugs, deshalb von Hand mutiert (ein Zweig oder eine Negation geändert) und von einem Satz des Moduls gebrochen: `zulassungBefugt`, `abgesondertAnfechtbar`, `erhebungenBefugt`.

## Nicht modelliert

* Der Inhalt der „erforderlichen Aufträge“ (§ 6 Abs 2): Welche Aufträge zur Behebung zu erteilen sind (Genehmigung nachbringen, Vertreter bestellen lassen), ist Einzelfall des Verfahrens; modelliert ist die Pflicht, Aufträge zu erteilen und eine Frist zu bestimmen.
* Wer den Kurator bestellt (Prozessgericht oder Pflegschaftsgericht), die Auswahl der Person, die Höhe der Kuratorkosten und ihre Bestimmung (§ 10 sagt nur, wer sie „zu bestreiten“ hat).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 10 ZPO, OGH RS0037720 (Schlusssatz § 6a) | `frist_grenze`, `fruchtlose_frist_schlaegt_offen`, `bindende_entscheidung_verhindert`, `kurator_alle_voraussetzungen`, `kosten_veranlasser`

namespace AustrianLawLean.ZPO.Prozessfaehigkeitsmangel

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Die gerichtliche Frist zur Behebung (§ 6 Abs 2 Satz 1) -/

/-- Das Ende einer vom Gericht nach Tagen bestimmten Frist: Der Tag der Zustellung zählt nicht mit (Tag plus Tage, § 125 Abs 1 und 2
    ZPO), fällt das Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag, endet die Frist am nächsten Tag, der keiner davon ist
    (§ 126 Abs 2 ZPO, `Regel.zpo126` aus `Grundlagen.Fristende`; die ZPO-Regel kennt den Karfreitag ausdrücklich, die Annahme zur Notifikation
    nach dem Europäischen Fristenübereinkommen spielt keine Rolle).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    @key p6/abs2/satz1 (Frist) -/
def gerichtlicheFristEnde (k : Fristkalender) (zustellung : Tag) (tage : Nat) : Tag :=
  letzterTag (fun a => Regel.zpo126.verschiebe k false (a + tage)) zustellung

/-- Der Karfreitag-Parameter von `verschiebe` ist für `Regel.zpo126` ohne Einfluss (`Regel.frei`, Fall `zpo126`, liest ihn nicht): § 126 Abs 2 ZPO
    nennt den Karfreitag ausdrücklich. Das Fristende hängt deshalb nicht von der Wertung zur Karfreitag-Notifikation ab. -/
theorem zpo126_karfreitag_unabhaengig (k : Fristkalender) (b : Bool) (t : Tag) :
    Regel.zpo126.verschiebe k b t = Regel.zpo126.verschiebe k false t := rfl

/-- Beispiel: Vierzehn Tage ab Zustellung am Sonntag, 13. 12. 2026, ergäben Sonntag, den 27. 12. 2026; die Frist endet am Montag, 28. 12. 2026. -/
theorem frist_sonntag_wird_montag :
    gerichtlicheFristEnde (argKalender .offen) (tagNr 2026 12 13) 14 = tagNr 2026 12 28 := by decide +kernel

/-- Ohne freien Tag am Ende bleibt es beim Tag plus Tage: Zustellung Montag, 14. 12. 2026, vierzehn Tage, Montag, 28. 12. 2026. -/
theorem frist_werktag_bleibt :
    gerichtlicheFristEnde (argKalender .offen) (tagNr 2026 12 14) 14 = tagNr 2026 12 28 := by decide +kernel

/-! ## Das Vorgehen bei einem Mangel (§§ 6, 7) -/

/-- Der Stand eines Mangels der Prozessfähigkeit, der gesetzlichen Vertretung oder der besonderen Ermächtigung zur Prozessführung. -/
structure Mangel where
  /-- Der Mangel besteht (noch). -/
  besteht : Bool
  /-- Kann der Mangel beseitigt werden (§ 6 Abs 2 Satz 1)? Eine Wertung. -/
  behebbar : Wertung
  /-- Das Ende der vom Gericht bestimmten Frist (`gerichtlicheFristEnde`); `none`, wenn noch keine bestimmt ist. -/
  fristEnde : Option Tag
  /-- Der Ausspruch der Nichtigkeit stünde eine von demselben oder einem anderen inländischen Gericht gefällte, noch bindende
      Entscheidung in Ansehung des Grundes der Nichtigkeit entgegen (§ 7 Abs 2). -/
  bindendeEntscheidungEntgegen : Bool

/-- Das Vorgehen des Gerichts. -/
inductive Vorgehen where
  /-- Kein Mangel: nichts zu veranlassen. -/
  | keinMangel
  /-- Aufträge zur Behebung erteilen und eine angemessene Frist bestimmen (§ 6 Abs 2 Satz 1). -/
  | auftragUndFristBestimmen
  /-- Die Frist läuft: Der Ausspruch über die Rechtsfolgen bleibt aufgeschoben (§ 6 Abs 2 Satz 1). -/
  | zuwarten
  /-- Die Nichtigkeit des betroffenen Verfahrens ist durch Beschluss auszusprechen (§ 7 Abs 1). -/
  | nichtigkeitAussprechen
  /-- Der Ausspruch kann nicht erfolgen: eine bindende Entscheidung steht entgegen (§ 7 Abs 2). -/
  | ausspruchAusgeschlossen
  /-- Das Vorgehen hängt davon ab, ob der Mangel beseitigt werden kann (offene Wertung). -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Vorgehen := Verfeinerbar.flach Vorgehen.offen

/-- Ist die gerichtliche Frist fruchtlos abgelaufen? Das Fristende selbst ist noch Teil der Frist: am Fristende ist sie nicht
    abgelaufen, am Tag danach schon. -/
def fruchtlosAbgelaufen (m : Mangel) (heute : Tag) : Bool :=
  match m.fristEnde with
  | none => false
  | some e => m.besteht && decide (e < heute)

/-- Das Vorgehen des Gerichts am Tag `heute`.
    * @key p6/abs1
    Der Mangel ist in jeder Lage des Rechtsstreites von Amts wegen zu berücksichtigen (keine Eingabe „Antrag“;
      `vorgehen_ohne_antrag`).
    * @key p6/abs2/satz1
    Kann der Mangel beseitigt werden, erteilt das Gericht Aufträge und bestimmt eine Frist
      (`auftragUndFristBestimmen`), bis zu deren fruchtlosem Ablauf der Ausspruch aufgeschoben bleibt (`zuwarten`). Wie lang die
      „angemessene“ Frist ist, bestimmt das Gericht; sie ist Eingabe (`Mangel.fristEnde`).
    * @key p7/abs1
    Kann der Mangel nicht beseitigt werden oder ist die Frist fruchtlos abgelaufen, spricht das Gericht die Nichtigkeit
      aus. Der fruchtlose Fristablauf steht fest und schlägt eine offene Beurteilung der Behebbarkeit.
    * @key p7/abs2
    Steht eine bindende Entscheidung entgegen, kann der Ausspruch nicht erfolgen. Das gilt nur, wenn die Nichtigkeit
      sonst auszusprechen wäre; bei offener Behebbarkeit (ohne fruchtlosen Fristablauf) bleibt das Vorgehen offen, denn es könnte
      noch ein Auftrag nach § 6 Abs 2 ergehen. -/
def vorgehen (m : Mangel) (heute : Tag) : Vorgehen :=
  if !m.besteht then .keinMangel
  else
    let ausspruch : Vorgehen :=
      if fruchtlosAbgelaufen m heute then .nichtigkeitAussprechen
      else match m.behebbar with
        | .nein => .nichtigkeitAussprechen
        | .ja => match m.fristEnde with
          | none => .auftragUndFristBestimmen
          | some _ => .zuwarten
        | .offen => .offen
    if m.bindendeEntscheidungEntgegen && ausspruch == .nichtigkeitAussprechen
    then .ausspruchAusgeschlossen
    else ausspruch

/-- Hilfsdefinition für die Beispiele: ein bestehender, behebbarer Mangel ohne bindende Entscheidung. -/
def musterMangel (b : Wertung) (frist : Option Tag) : Mangel :=
  { besteht := true, behebbar := b, fristEnde := frist, bindendeEntscheidungEntgegen := false }

theorem ohne_mangel_nichts (m : Mangel) (h : m.besteht = false) (t : Tag) : vorgehen m t = .keinMangel := by
  simp [vorgehen, h]

theorem behebbar_ohne_frist_auftrag (t : Tag) : vorgehen (musterMangel .ja none) t = .auftragUndFristBestimmen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

/-- Grenzfall: Am Fristende selbst läuft die Frist noch (aufgeschoben), am Tag danach ist sie fruchtlos abgelaufen. -/
theorem frist_grenze (e : Tag) :
    vorgehen (musterMangel .ja (some e)) e = .zuwarten ∧
    vorgehen (musterMangel .ja (some e)) (e + 1) = .nichtigkeitAussprechen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

theorem frist_laeuft_vor_ende (e t : Tag) (h : t ≤ e) : vorgehen (musterMangel .ja (some e)) t = .zuwarten := by
  have : ¬ e < t := Nat.not_lt.mpr h
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen, this]

theorem unbehebbar_nichtigkeit (f : Option Tag) (t : Tag) :
    vorgehen (musterMangel .nein f) t = .nichtigkeitAussprechen := by
  unfold vorgehen
  cases hf : fruchtlosAbgelaufen (musterMangel .nein f) t <;> simp_all [musterMangel]

/-- Feststehend schlägt offen: Ist die Frist fruchtlos abgelaufen, ist das Ergebnis auch bei offener Behebbarkeit die Nichtigkeit. -/
theorem fruchtlose_frist_schlaegt_offen (e : Tag) :
    vorgehen (musterMangel .offen (some e)) (e + 1) = .nichtigkeitAussprechen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

theorem offen_bleibt_offen (t : Tag) : vorgehen (musterMangel .offen none) t = .offen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

theorem offen_mit_laufender_frist_offen (e : Tag) : vorgehen (musterMangel .offen (some e)) e = .offen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

/-- § 7 Abs 2: Eine bindende Entscheidung verhindert den Ausspruch, wenn der Mangel nicht behebbar ist. -/
theorem bindende_entscheidung_verhindert (f : Option Tag) (t : Tag) :
    vorgehen { musterMangel .nein f with bindendeEntscheidungEntgegen := true } t = .ausspruchAusgeschlossen := by
  unfold vorgehen
  cases hf : fruchtlosAbgelaufen { musterMangel .nein f with bindendeEntscheidungEntgegen := true } t <;>
    simp_all [musterMangel]

/-- Feststehend schlägt offen: Nach fruchtlosem Fristablauf verhindert die bindende Entscheidung den Ausspruch auch bei offener
    Behebbarkeit. -/
theorem bindende_entscheidung_nach_fristablauf (e : Tag) :
    vorgehen { musterMangel .offen (some e) with bindendeEntscheidungEntgegen := true } (e + 1) = .ausspruchAusgeschlossen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

/-- Ohne feststehende Nichtigkeit bleibt eine offene Behebbarkeit auch bei bindender Entscheidung offen. -/
theorem bindende_entscheidung_offen_bleibt_offen (t : Tag) :
    vorgehen { musterMangel .offen none with bindendeEntscheidungEntgegen := true } t = .offen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

/-- § 7 Abs 2 betrifft nur den Ausspruch: Während eine behebbare Sache noch ohne Frist ist, bleibt es beim Auftrag. -/
theorem bindende_entscheidung_nicht_beim_auftrag (t : Tag) :
    vorgehen { musterMangel .ja none with bindendeEntscheidungEntgegen := true } t = .auftragUndFristBestimmen := by
  simp [vorgehen, musterMangel, fruchtlosAbgelaufen]

/-- § 6 Abs 1, „in jeder Lage des Rechtsstreites“: Zu jedem Zeitpunkt ist ein bestehender Mangel zu berücksichtigen (das Vorgehen
    ist nie `keinMangel`); es gibt keine Eingabe „Antrag“ und keine Lage, in der der Mangel unbeachtlich wäre. -/
theorem mangel_in_jeder_lage (m : Mangel) (h : m.besteht = true) (t : Tag) : vorgehen m t ≠ .keinMangel := by
  unfold vorgehen
  simp only [h, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  cases m.behebbar <;> cases fruchtlosAbgelaufen m t <;> cases m.fristEnde <;> cases m.bindendeEntscheidungEntgegen <;> simp

/-- Monotonie: Wird die Behebbarkeit entschieden, verfeinert sich das Vorgehen. -/
theorem vorgehen_monoton (m : Mangel) (t : Tag) :
    Monoton (fun w : Wertung => vorgehen { m with behebbar := w } t) := by
  intro w w' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h
  · subst h
    have hfl : ∀ w, fruchtlosAbgelaufen { m with behebbar := w } t = fruchtlosAbgelaufen m t := fun _ => rfl
    unfold vorgehen
    simp only [hfl]
    cases m.besteht <;> cases fruchtlosAbgelaufen m t <;> cases m.bindendeEntscheidungEntgegen <;>
      cases m.fristEnde <;> rcases w' <;> simp
  · subst h; simp

/-! ## Zulassung bei Gefahr im Verzug und Rechtsmittel (§ 6 Abs 2 Satz 2, Abs 3) -/

/-- Darf die prozessunfähige Partei oder ihr Vertreter noch vor Ablauf der Frist zu notwendigen Prozesshandlungen zugelassen
    werden? „Kann“: eine Befugnis, keine Pflicht. `gefahrMitVerzug` ist die Wertung, ob mit dem Verzug für die prozessunfähige
    Partei Gefahr verbunden ist.
    @key p6/abs2/satz2 -/
def zulassungBefugt (gefahrMitVerzug : Wertung) : Ausgang :=
  match gefahrMitVerzug with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Die Norm, auf die sich eine Verfügung stützt. -/
inductive Norm where
  /-- § 6 -/
  | p6
  /-- § 6a -/
  | p6a
  deriving DecidableEq, Repr

/-- Eine Verfügung des Prozessgerichts im Zusammenhang mit dem Mangel. -/
inductive Verfuegung where
  /-- Die Aufträge zur Behebung samt Fristbestimmung (§ 6 Abs 2 Satz 1). -/
  | auftragUndFrist
  /-- Die Zulassung zu notwendigen Prozesshandlungen vor Fristablauf (§ 6 Abs 2 Satz 2). -/
  | zulassungBeiGefahr
  /-- Jede andere Verfügung. -/
  | andere
  deriving DecidableEq, Repr

/-- Ist die Verfügung durch ein abgesondertes Rechtsmittel anfechtbar?
    @key p6/abs3/satz1
    Die „im Absatz 2 bezeichneten“ Verfügungen (Aufträge und Frist sowie Zulassung) können nicht gesondert
    angefochten werden. Für andere Verfügungen sagt Abs 3 nichts.
    @key p6a/t1/satz4
    Bei § 6a gilt § 6 Abs 3 Satz 1 sinngemäß, aber nur zusammen mit § 6 Abs 2 Satz 2, also für die
    Zulassung bei Gefahr (OGH RS0037720: der Schlusssatz gilt nur für Beschlüsse, mit denen das Prozessgericht trotz Verständigung des Pflegschaftsgerichts wegen Gefahr in Verzug die Partei zu notwendigen Prozesshandlungen zuließ). -/
def abgesondertAnfechtbar (n : Norm) (v : Verfuegung) : Ausgang :=
  match n, v with
  | .p6, .auftragUndFrist => .ausgeschlossen
  | .p6, .zulassungBeiGefahr => .ausgeschlossen
  | .p6a, .zulassungBeiGefahr => .ausgeschlossen
  | _, _ => .nichtGeregelt

/-- Kann die zur Behebung gewährte Frist verlängert werden?
    @key p6/abs3/satz2
    Nur wenn die Behebung durch Umstände behindert wird, auf deren Beseitigung die Partei oder ihr Vertreter
    keinen Einfluss nehmen kann. „Nur dann“ ist eine notwendige Bedingung: Ist sie erfüllt, ist die Verlängerung nicht
    ausgeschlossen; ob sie gewährt wird, sagt der Satz nicht. -/
inductive Verlaengerung where
  | ausgeschlossen
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Verlaengerung := Verfeinerbar.flach Verlaengerung.offen

/-- Verlängerung der Frist zur Behebung: abhängig von der Wertung, ob die Behinderung von der Partei nicht zu beeinflussen ist. -/
def fristverlaengerung (behinderungOhneEinfluss : Wertung) : Verlaengerung :=
  match behinderungOhneEinfluss with
  | .ja => .nichtAusgeschlossen
  | .nein => .ausgeschlossen
  | .offen => .offen

theorem verlaengerung_nur_bei_unbeeinflussbarer_behinderung :
    fristverlaengerung .nein = .ausgeschlossen ∧ fristverlaengerung .ja = .nichtAusgeschlossen ∧
    fristverlaengerung .offen = .offen := by decide

theorem zulassung_beispiele :
    zulassungBefugt .ja = .besteht ∧ zulassungBefugt .nein = .nichtGeregelt ∧ zulassungBefugt .offen = .offen := by decide

theorem anfechtung_beispiele :
    abgesondertAnfechtbar .p6 .auftragUndFrist = .ausgeschlossen ∧
    abgesondertAnfechtbar .p6 .zulassungBeiGefahr = .ausgeschlossen ∧
    abgesondertAnfechtbar .p6 .andere = .nichtGeregelt ∧
    abgesondertAnfechtbar .p6a .zulassungBeiGefahr = .ausgeschlossen ∧
    abgesondertAnfechtbar .p6a .auftragUndFrist = .nichtGeregelt ∧
    abgesondertAnfechtbar .p6a .andere = .nichtGeregelt := by decide

/-! ## Verständigung des Pflegschaftsgerichts (§ 6a) -/

/-- Ist das Pflegschaftsgericht zu verständigen? Voraussetzungen: Die Partei unterliegt der inländischen Pflegschaftsgerichtsbarkeit
    (§ 110 JN), und es ergeben sich Anzeichen dafür, dass sie aufgrund einer psychischen Krankheit oder vergleichbaren Beeinträchtigung
    ihrer Entscheidungsfähigkeit das Gerichtsverfahren nicht ohne Gefahr eines Nachteils für sich selbst besorgen kann (eine Wertung).
    Fehlt die Pflegschaftsgerichtsbarkeit feststehend, regelt § 6a den Fall nicht, auch wenn die Anzeichen offen sind.
    @key p6a/t1/satz1 -/
def verstaendigungPflicht (unterliegtInlaendischerPflegschaftsgerichtsbarkeit : Bool) (anzeichen : Wertung) : Ausgang :=
  if !unterliegtInlaendischerPflegschaftsgerichtsbarkeit then .nichtGeregelt
  else match anzeichen with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Das Pflegschaftsgericht hat dem Prozessgericht „ehestens“ mitzuteilen, ob ein (einstweiliger) Erwachsenenvertreter bestellt oder sonst
    eine entsprechende Maßnahme getroffen wird; die Pflicht setzt die Verständigung voraus. Eine Frist nennt § 6a nicht („ehestens“).
    @key p6a/t1/satz2 -/
def mitteilungPflicht (verstaendigt : Bool) : Ausgang :=
  if verstaendigt then .besteht else .nichtGeregelt

/-- An die Entscheidung des Pflegschaftsgerichts ist das Prozessgericht gebunden; ohne eine solche Entscheidung gibt es nichts zu binden.
    @key p6a/t1/satz3 -/
def prozessgerichtGebunden (entscheidungDesPflegschaftsgerichts : Bool) : Ausgang :=
  if entscheidungDesPflegschaftsgerichts then .besteht else .nichtGeregelt

theorem verstaendigung_beispiele :
    verstaendigungPflicht true .ja = .besteht ∧ verstaendigungPflicht true .nein = .nichtGeregelt ∧
    verstaendigungPflicht true .offen = .offen ∧ verstaendigungPflicht false .ja = .nichtGeregelt ∧
    verstaendigungPflicht false .offen = .nichtGeregelt := by decide

theorem mitteilung_und_bindung :
    mitteilungPflicht true = .besteht ∧ mitteilungPflicht false = .nichtGeregelt ∧
    prozessgerichtGebunden true = .besteht ∧ prozessgerichtGebunden false = .nichtGeregelt := by decide

/-! ## Der Kurator für die prozessunfähige Partei ohne Vertreter (§§ 8, 9, 10) -/

/-- Die Lage für die Bestellung eines Kurators (§ 8 Abs 1). -/
structure KuratorLage where
  /-- Die Partei ist prozessunfähig. -/
  parteiProzessunfaehig : Bool
  /-- Sie entbehrt eines gesetzlichen Vertreters. -/
  ohneGesetzlichenVertreter : Bool
  /-- Es soll eine Prozesshandlung wider sie vorgenommen werden. -/
  prozesshandlungWiderSie : Bool
  /-- Wäre mit dem Verzug für den Gegner Gefahr verbunden (Wertung)? -/
  gefahrImVerzugFuerGegner : Wertung
  /-- Der Gegner hat den Antrag gestellt. -/
  antragDesGegners : Bool

/-- Hat das Prozessgericht auf Antrag des Gegners einen Kurator zu bestellen?
    @key p8/abs1 -/
def kuratorBestellen (l : KuratorLage) : Ausgang :=
  if !(l.parteiProzessunfaehig && l.ohneGesetzlichenVertreter && l.prozesshandlungWiderSie && l.antragDesGegners)
  then .nichtGeregelt
  else match l.gefahrImVerzugFuerGegner with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Muster: alle Tatsachen erfüllt, die Gefahr nach Wertung `g`. -/
def musterKuratorLage (g : Wertung) : KuratorLage :=
  { parteiProzessunfaehig := true, ohneGesetzlichenVertreter := true, prozesshandlungWiderSie := true,
    gefahrImVerzugFuerGegner := g, antragDesGegners := true }

theorem kurator_alle_voraussetzungen :
    kuratorBestellen (musterKuratorLage .ja) = .besteht ∧ kuratorBestellen (musterKuratorLage .nein) = .nichtGeregelt ∧
    kuratorBestellen (musterKuratorLage .offen) = .offen := by decide

/-- Feststehend schlägt offen: Fehlt eine Tatsache, ist das Ergebnis nicht offen, auch wenn die Gefahr offen ist. -/
theorem kurator_ohne_antrag_nicht_offen :
    kuratorBestellen { musterKuratorLage .offen with antragDesGegners := false } = .nichtGeregelt := by decide

theorem kurator_mit_vertreter_nicht_offen :
    kuratorBestellen { musterKuratorLage .offen with ohneGesetzlichenVertreter := false } = .nichtGeregelt := by decide

theorem kurator_prozessfaehige_partei_nicht_offen :
    kuratorBestellen { musterKuratorLage .offen with parteiProzessunfaehig := false } = .nichtGeregelt := by decide

theorem kurator_ohne_prozesshandlung_nicht_offen :
    kuratorBestellen { musterKuratorLage .offen with prozesshandlungWiderSie := false } = .nichtGeregelt := by decide

/-- Monotonie in der Wertung zur Gefahr (Schnittstelle). -/
theorem kuratorBestellen_monoton (l : KuratorLage) :
    Monoton (fun g : Wertung => kuratorBestellen { l with gefahrImVerzugFuerGegner := g }) := by
  intro g g' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  rcases h with h | h
  · subst h
    cases l.parteiProzessunfaehig <;> cases l.ohneGesetzlichenVertreter <;> cases l.prozesshandlungWiderSie <;>
      cases l.antragDesGegners <;> rcases g' <;> simp [kuratorBestellen]
  · subst h; simp

/-- Teilnahme des Kurators am Verfahren: bis zum Eintreten des gesetzlichen Vertreters. Danach ordnet § 8 Abs 2 sie nicht mehr an.
    @key p8/abs2 -/
def kuratorTeilnahme (vertreterEingetreten : Bool) : Ausgang :=
  if vertreterEingetreten then .nichtGeregelt else .besteht

/-- Muss der Kurator, wenn nötig, die Bestellung des gesetzlichen Vertreters durch geeignete Anträge veranlassen? „Wenn nötig“ ist eine
    Wertung; nach dem Eintreten des Vertreters ordnet § 8 Abs 2 es nicht mehr an.
    @key p8/abs2 -/
def kuratorAntraege (vertreterEingetreten : Bool) (noetig : Wertung) : Ausgang :=
  if vertreterEingetreten then .nichtGeregelt
  else match noetig with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

theorem kurator_teilnahme_grenze :
    kuratorTeilnahme false = .besteht ∧ kuratorTeilnahme true = .nichtGeregelt := by decide

theorem kurator_antraege_beispiele :
    kuratorAntraege false .ja = .besteht ∧ kuratorAntraege false .nein = .nichtGeregelt ∧
    kuratorAntraege false .offen = .offen ∧ kuratorAntraege true .ja = .nichtGeregelt ∧
    kuratorAntraege true .offen = .nichtGeregelt := by decide

/-! ### Form und Zuständigkeit der Entscheidung (§ 9) -/

/-- Die Form der Entscheidung über die Kuratorbestellung. -/
inductive Form where
  | beschluss
  | urteil
  deriving DecidableEq, Repr

/-- Die Entscheidung über den Antrag nach § 8 Abs 1 ergeht durch Beschluss.
    @key p9/abs1/satz1 -/
def formKuratorantrag : Form := .beschluss

/-- Ergeht die Entscheidung ohne vorhergehende mündliche Verhandlung? Ja, wenn der Antrag nicht bei einer mündlichen Verhandlung gestellt
    wurde; wurde er dort gestellt, sagt § 9 Abs 1 Satz 2 dazu nichts (die Entscheidung ergeht dann nach den allgemeinen Regeln).
    @key p9/abs1/satz2 -/
def ohneVorhergehendeVerhandlung (antragInVerhandlungGestellt : Bool) : Ausgang :=
  if antragInVerhandlungGestellt then .nichtGeregelt else .besteht

/-- Dürfen vor der Entscheidung Erhebungen eingeleitet werden? „Alle zur Aufklärung erforderlichen“: Befugnis, soweit erforderlich
    (Wertung); nicht erforderliche Erhebungen deckt der Satz nicht.
    @key p9/abs1/satz3 -/
def erhebungenBefugt (erforderlich : Wertung) : Ausgang :=
  match erforderlich with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- Entscheidet der Vorsitzende des Senats allein? Im Verfahren vor Gerichtshöfen über einen nicht während einer mündlichen Verhandlung
    gestellten Antrag, wenn die Rechtssache einem Senat zugewiesen ist; sonst regelt Abs 2 es nicht.
    @key p9/abs2 -/
def vorsitzenderEntscheidet (gerichtshof antragInVerhandlungGestellt zugewiesenAnSenat : Bool) : Ausgang :=
  if gerichtshof && !antragInVerhandlungGestellt && zugewiesenAnSenat then .besteht else .nichtGeregelt

/-- Gilt das Verfahren (Beschluss, Vorsitzender, Erhebungen) auch für andere Fälle, in denen nach bürgerlichem Recht oder nach der ZPO
    durch das Prozessgericht für eine Partei in bürgerlichen Streitsachen ein Kurator zu bestellen ist?
    @key p9/abs3 -/
def giltAuchFuerAndereKuratorfaelle (anderesPozessgerichtKurator : Bool) : Ausgang :=
  if anderesPozessgerichtKurator then .besteht else .nichtGeregelt

theorem form_ist_beschluss : formKuratorantrag = .beschluss := rfl

theorem verhandlung_grenze :
    ohneVorhergehendeVerhandlung false = .besteht ∧ ohneVorhergehendeVerhandlung true = .nichtGeregelt := by decide

theorem erhebungen_beispiele :
    erhebungenBefugt .ja = .besteht ∧ erhebungenBefugt .nein = .nichtGeregelt ∧ erhebungenBefugt .offen = .offen := by decide

theorem vorsitzender_beispiele :
    vorsitzenderEntscheidet true false true = .besteht ∧ vorsitzenderEntscheidet false false true = .nichtGeregelt ∧
    vorsitzenderEntscheidet true true true = .nichtGeregelt ∧ vorsitzenderEntscheidet true false false = .nichtGeregelt := by decide

theorem andere_kuratorfaelle :
    giltAuchFuerAndereKuratorfaelle true = .besteht ∧ giltAuchFuerAndereKuratorfaelle false = .nichtGeregelt := by decide

/-! ### Die Kosten des Kurators (§ 10) -/

/-- Die Parteien des Rechtsstreits. -/
inductive Partei where
  | klaeger
  | beklagter
  deriving DecidableEq, Repr

/-- Hat die Partei `p` die Kosten des Kurators zu bestreiten? Es ist die Partei, durch deren Prozesshandlung die Bestellung oder Mitwirkung
    veranlasst wurde, für die zur zweckentsprechenden Rechtsverfolgung oder Rechtsverteidigung notwendigen Kosten (§ 41 ZPO; ob sie
    notwendig sind, ist eine Wertung), unbeschadet eines etwaigen Ersatzanspruchs der Partei. Für die andere Partei begründet § 10 keine
    Pflicht (`nichtGeregelt`, keine Verneinung).
    @key p10/t1 -/
def kuratorkostenBestreiten (veranlasser : Option Partei) (p : Partei) (notwendig : Wertung) : Ausgang :=
  if veranlasser = some p then
    (match notwendig with
      | .ja => .besteht
      | .nein => .nichtGeregelt
      | .offen => .offen)
  else .nichtGeregelt

theorem kosten_veranlasser :
    kuratorkostenBestreiten (some .klaeger) .klaeger .ja = .besteht ∧
    kuratorkostenBestreiten (some .klaeger) .beklagter .ja = .nichtGeregelt ∧
    kuratorkostenBestreiten none .klaeger .ja = .nichtGeregelt ∧
    kuratorkostenBestreiten (some .beklagter) .beklagter .nein = .nichtGeregelt ∧
    kuratorkostenBestreiten (some .beklagter) .beklagter .offen = .offen := by decide

/-- Nicht veranlassende Parteien bleiben außerhalb, auch wenn die Notwendigkeit offen ist (feststehend schlägt offen). -/
theorem kosten_nicht_veranlasser_nicht_offen (n : Wertung) :
    kuratorkostenBestreiten (some .klaeger) .beklagter n = .nichtGeregelt := by
  cases n <;> rfl

end AustrianLawLean.ZPO.Prozessfaehigkeitsmangel

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.Bescheid
import AustrianLawLean.AVG.Erlassung
import AustrianLawLean.BVG.Gemeinde


/-!
# Berufung: Zulässigkeit, Frist, aufschiebende Wirkung, Berufungsvorentscheidung, Entscheidung (§§ 63 bis 67 AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 63 (`NOR40148227`), § 64 (`NOR40148228`), § 64a (`NOR12066818`), § 65 (`NOR12063057`), § 66 (`NOR12066819`), § 67 (`NOR12063059`).

Zitate:
* **§ 63 AVG:**
  * § 63 Abs 1 Satz 1: „Der Instanzenzug in den Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde und das Recht zur Erhebung der Berufung richten sich nach den Verwaltungsvorschriften.“
  * § 63 Abs 1 Satz 2: „Gegen die Bewilligung oder die Verfügung der Wiederaufnahme und gegen die Bewilligung der Wiedereinsetzung ist eine Berufung nicht zulässig.“
  * § 63 Abs 2 Satz 1: „Gegen Verfahrensanordnungen ist eine abgesonderte Berufung nicht zulässig.“
  * § 63 Abs 2 Satz 2: „Sie können erst in der Berufung gegen den die Sache erledigenden Bescheid angefochten werden.“
  * § 63 Abs 3: „Die Berufung hat den Bescheid zu bezeichnen, gegen den sie sich richtet, und einen begründeten Berufungsantrag zu enthalten.“
  * § 63 Abs 4: „Eine Berufung ist nicht mehr zulässig, wenn die Partei nach der Zustellung oder Verkündung des Bescheides ausdrücklich auf die Berufung verzichtet hat.“
  * § 63 Abs 5 Satz 1: „Die Berufung ist von der Partei binnen zwei Wochen bei der Behörde einzubringen, die den Bescheid in erster Instanz erlassen hat.“
  * § 63 Abs 5 Satz 2: „Die Frist beginnt für jede Partei mit der an sie erfolgten Zustellung der schriftlichen Ausfertigung des Bescheides, im Fall bloß mündlicher Verkündung mit dieser.“
  * § 63 Abs 5 Satz 3: „Wird eine Berufung innerhalb dieser Frist bei der Berufungsbehörde eingebracht, so gilt dies als rechtzeitige Einbringung; die Berufungsbehörde hat die bei ihr eingebrachte Berufung unverzüglich an die Behörde erster Instanz weiterzuleiten.“
* **§ 64 AVG:**
  * § 64 Abs 1: „Eine rechtzeitig eingebrachte und zulässige Berufung hat aufschiebende Wirkung.“
  * § 64 Abs 2 Satz 1: „Die Behörde kann die aufschiebende Wirkung mit Bescheid ausschließen, wenn nach Abwägung der berührten öffentlichen Interessen und Interessen anderer Parteien der vorzeitige Vollzug des angefochtenen Bescheides oder die Ausübung der durch den angefochtenen Bescheid eingeräumten Berechtigung wegen Gefahr im Verzug dringend geboten ist.“
  * § 64 Abs 2 Satz 2: „Ein solcher Ausspruch ist tunlichst schon in den über die Hauptsache ergehenden Bescheid aufzunehmen.“
* **§ 64a AVG:**
  * § 64a Abs 1 Satz 1: „Die Behörde kann die Berufung binnen zwei Monaten nach Einlangen bei der Behörde erster Instanz durch Berufungsvorentscheidung erledigen.“
  * § 64a Abs 1 Satz 2: „Sie kann die Berufung nach Vornahme notwendiger Ergänzungen des Ermittlungsverfahrens als unzulässig oder verspätet zurückweisen, den Bescheid aufheben oder nach jeder Richtung abändern.“
  * § 64a Abs 2: „Jede Partei kann binnen zwei Wochen nach Zustellung der Berufungsvorentscheidung bei der Behörde den Antrag stellen, daß die Berufung der Berufungsbehörde zur Entscheidung vorgelegt wird (Vorlageantrag).“
  * § 64a Abs 3 Satz 1: „Mit Einlangen des Vorlageantrages tritt die Berufungsvorentscheidung außer Kraft.“
  * § 64a Abs 3 Satz 2: „Die Behörde hat die Parteien vom Außerkrafttreten der Berufungsvorentscheidung zu verständigen.“
  * § 64a Abs 3 Satz 3: „Verspätete oder unzulässige Vorlageanträge sind von ihr zurückzuweisen.“
* **§ 65 AVG:**
  * § 65: „Werden in einer Berufung neue Tatsachen oder Beweise, die der Behörde erheblich scheinen, vorgebracht, so hat sie hievon unverzüglich den etwaigen Berufungsgegnern Mitteilung zu machen und ihnen Gelegenheit zu geben, binnen angemessener, zwei Wochen nicht übersteigender Frist vom Inhalt der Berufung Kenntnis zu nehmen und sich dazu zu äußern.“
* **§ 66 AVG:**
  * § 66 Abs 1: „Notwendige Ergänzungen des Ermittlungsverfahrens hat die Berufungsbehörde durch eine im Instanzenzug untergeordnete Behörde durchführen zu lassen oder selbst vorzunehmen.“
  * § 66 Abs 2: „Ist der der Berufungsbehörde vorliegende Sachverhalt so mangelhaft, daß die Durchführung oder Wiederholung einer mündlichen Verhandlung unvermeidlich erscheint, so kann die Berufungsbehörde den angefochtenen Bescheid beheben und die Angelegenheit zur neuerlichen Verhandlung und Erlassung eines neuen Bescheides an eine im Instanzenzug untergeordnete Behörde zurückverweisen.“
  * § 66 Abs 3: „Die Berufungsbehörde kann jedoch die mündliche Verhandlung und unmittelbare Beweisaufnahme auch selbst durchführen, wenn hiemit eine Ersparnis an Zeit und Kosten verbunden ist.“
  * § 66 Abs 4 Satz 1: „Außer dem in Abs. 2 erwähnten Fall hat die Berufungsbehörde, sofern die Berufung nicht als unzulässig oder verspätet zurückzuweisen ist, immer in der Sache selbst zu entscheiden.“
  * § 66 Abs 4 Satz 2: „Sie ist berechtigt, sowohl im Spruch als auch hinsichtlich der Begründung (§ 60) ihre Anschauung an die Stelle jener der Unterbehörde zu setzen und demgemäß den angefochtenen Bescheid nach jeder Richtung abzuändern.“
* **§ 67 AVG:**
  * § 67 Satz 1: „Der III.“
  * § 67 Satz 2: „Teil gilt auch für die Bescheide der Berufungsbehörde, doch ist der Spruch auch dann zu begründen, wenn dem Berufungsantrag stattgegeben wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, jeweils die ersten 10 Treffer: § 63 (6 Treffer), § 64 (10 Treffer, mehr als zehn möglich, nur die ersten 10 gelesen), § 64a (0), § 65 (2), § 66 (10, nur die ersten 10 gelesen), § 67 (0). Nicht abgefragt: VwGH und VfGH (für die Berufung wären sie die wichtigere Quelle; die Rechtssätze des OGH geben sie nur mittelbar wieder). Gelesen und behalten, was zur Modellierung beiträgt; gestrichen wurden RS0049520 (Rechtsmittelantrag im gerichtlichen Rechtsmittelverfahren), RS0049515 und RS0010241 (formelle Rechtskraft, Wirkung von Entscheidungen), RS0049518 (Instanzenzug als Hierarchie), RS0043556 (§ 502 ZPO), RS0049543 (Parteienbegriff), RS0036867 und RS0049522 und RS0026034 (Wirkung von Bescheiden vor Gerichten), RS0108076 (Rettungspflicht nach AHG), RS0108075 (Nebenausspruch, im Folgesatz enthalten), RS0049525 und RS0049528 (Wirkung der Behebung auf Strafverfügungen), RS0049530 (im Folgesatz enthalten), RS0049570 und RS0049561 und RS0049713 und RS0049533 (Einzelfälle zu Anträgen, Bauansuchen, Rückforderung, Enteignung).
* § 64, OGH **RS0049521** (`ECLI:AT:OGH0002:1952:RS0049521`, 1Ob842/52; 5Ob287/64; 3Ob49/71; 1Ob229/02m; 3Ob91/25s; 3Ob82/26v; 2026-06-02): »Sowohl im Zivilprozeß als auch im Verwaltungsverfahren kommt nur rechtzeitig erhobenen, zulässigen Rechtsmitteln eine den Eintritt der Rechtskraft hemmende Wirkung zu.«
* § 64, OGH **RS0049523** (`ECLI:AT:OGH0002:1982:RS0049523`, 1Ob658/82; 1Ob229/02m; 2002-12-13): »Durch die aufschiebende Wirkung der Berufung werden die an den Bescheid geknüpften Rechtswirkungen hinausgeschoben; bei rechtsgestaltenden Bescheiden tritt die Rechtsgestaltung vorläufig nicht ein.«
* § 64, OGH **RS0108075** (`ECLI:AT:OGH0002:1997:RS0108075`, 1Ob145/97y; 1997-07-24): »Der Ausspruch gemäß § 64 Abs 2 AVG ist ein selbständiger Nebenausspruch der in der Hauptsache erlassenen Entscheidung im Sinne des § 59 Abs 1 AVG; er kann in Verbindung mit der Berufung in der Hauptsache bekämpft werden.«
* § 64, OGH **RS0108079** (`ECLI:AT:OGH0002:1997:RS0108079`, 1Ob145/97y; 1997-07-24): »Die Anfechtung des Ausspruchs nach § 64 Abs 2 AVG unterliegt demselben Instanzenzug wie der Ausspruch in der Hauptsache. Die Verwaltungsbehörde erster Instanz kann jedoch den Ausschluß der aufschiebenden Wirkung auch mit gesondertem Bescheid anordnen. Genauso kann die Berufungsbehörde über das Rechtsmittel gegen einen solchen Ausspruch mit einem von der Hauptsache getrennten Bescheid erkennen.«
* § 65, OGH **RS0049531** (`ECLI:AT:OGH0002:1993:RS0049531`, 1Ob8/93; 1993-06-22): »Die Berufungsbehörde hat nach § 66 Abs 4 AVG 1950 in Verbindung mit §§ 37, 39 und 56 AVG 1950 über die von Amts wegen vorzunehmende Feststellung des maßgebenden Sacherhalts die Änderung der Sachlage und Beweislage, welche erst nach Erlassung des erstinstanzlichen Bescheides eingetreten sind, zu berücksichtigen, auf neue Umstände Bedacht zu nehmen und in der Berufungsentscheidung zu berücksichtigen. Es besteht grundsätzlich kein Neuerungsverbot.«
* § 66, OGH **RS0049564** (`ECLI:AT:OGH0002:1976:RS0049564`, 7Ob768/76; 3Ob175/88; 1Ob8/93; 1993-06-22): »"Sache" im Sinne des § 66 Abs 4 AVG ist die Angelegenheit, die den Inhalt des Spruches des Bescheides der Unterbehörde gebildet hat. Im Falle der Trennbarkeit des Bescheides ist "Sache" der vom Rechtsmittel erfaßte Teil.«
* § 66, OGH **RS0049577** (`ECLI:AT:OGH0002:1976:RS0049577`, 7Ob768/76; 1976-11-18): »Die Berufungsbehörde ist nicht berechtigt, einen Bescheid hinsichtlich der unangefochten gebliebenen, trennbaren Teile abzuändern. Maßgebend ist hiebei, ob es sich um streng voneinander trennbare Gegenstände handelt, die durch mehrere selbständige Bescheide hätten erledigt werden können.«
* § 66, OGH **RS0049584** (`ECLI:AT:OGH0002:1976:RS0049584`, 7Ob768/76; 1976-11-18): »Über den Rahmen der "Sache" hinaus, durch den die Aufgabe der Berufungsbehörde abgegrenzt ist, darf in der Entscheidung nicht gegangen werden.«

Die Rechtssätze stützen `aufschiebendeWirkung_beispiele` (RS0049521, RS0049523; RS0108079: der Ausschluss ist ein Nebenausspruch, der mit demselben Instanzenzug anfechtbar ist, erster Instanz auch mit gesondertem Bescheid), `neuerung_erlaubt` (RS0049531: grundsätzlich kein Neuerungsverbot) und `abaenderung_beispiele` (RS0049564, RS0049577, RS0049584: „Sache“ als Rahmen, unangefochtene trennbare Teile bleiben außer Betracht).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 63 Abs 1 Satz 1 regelt nur den eigenen Wirkungsbereich der Gemeinde („richten sich nach den Verwaltungsvorschriften“); ein allgemeiner Satz, dass gegen Bescheide die Berufung zusteht, steht in § 63 nicht. Das Modell liefert für alle übrigen Bescheide `nichtGeregelt`, nicht „zulässig“ (`anfechtung`).
* § 63 Abs 3 nennt die Folgen eines Mangels (fehlender Berufungsantrag, fehlende Begründung) nicht; sie ergeben sich aus § 13 Abs 3 AVG, das nicht zu diesem Paket gehört. Das Modell prüft nur, ob die Bestandteile vorhanden sind (`inhaltBerufung`).
* § 63 Abs 5 Satz 2 sagt für die mündliche Verkündung „mit dieser“, wenn der Bescheid „bloß“ mündlich verkündet wurde; wird später noch eine Ausfertigung zugestellt, läuft die Frist ab der Zustellung. Das Modell folgt dem (`berufungsfristBeginn`).
* § 64a Abs 3 Satz 1 lässt die Berufungsvorentscheidung „mit Einlangen“ des Vorlageantrags außer Kraft treten, Satz 3 verlangt die Zurückweisung verspäteter oder unzulässiger Vorlageanträge. Wie sich das für den verspäteten Vorlageantrag verträgt, sagt der Text nicht; das Modell liefert dort `none` (`bvAusserKraft`).
* § 64 Abs 1 nennt die aufschiebende Wirkung nur für die rechtzeitig eingebrachte und zulässige Berufung; die Wirkung der verspäteten oder unzulässigen steht nicht im Text. Das Modell folgt RS0049521: nur rechtzeitig erhobene, zulässige Rechtsmittel hemmen den Eintritt der Rechtskraft.
* § 66 Abs 4 Satz 2 erlaubt die Abänderung „nach jeder Richtung“; ob dazu auch die Verschlechterung für den Berufungswerber zählt, sagt der Wortlaut nicht ausdrücklich. Das Modell führt die Richtung nicht als Eingang (`abaenderungZulaessig`), beschränkt aber auf die „Sache“ (RS0049564, RS0049577, RS0049584).

## Befunde

* **Berufung und Anfechtbarkeit (`anfechtung_beispiele`):** Gegen die Bewilligung oder Verfügung der Wiederaufnahme und die Bewilligung der Wiedereinsetzung ist die Berufung ausgeschlossen; gegen Verfahrensanordnungen nur gemeinsam mit der Berufung gegen den erledigenden Bescheid; für alle anderen Bescheide regelt § 63 die Zulässigkeit nicht.
* **Zwei Wochen ab Zustellung oder Verkündung (`berufungRechtzeitig_grenzen`, `berufungRechtzeitig_wie_61`):** Die Frist beginnt mit der Zustellung der Ausfertigung, sonst mit der Verkündung; am Endtag ist die Berufung rechtzeitig, am Tag danach nicht; Einbringung bei der Berufungsbehörde wahrt die Frist (Satz 3). Ohne Rechtsmittelbelehrung gilt die gesetzliche Frist von zwei Wochen wie in `AVG.Bescheid.rechtzeitig`.
* **Aufschiebende Wirkung (`aufschiebendeWirkung_beispiele`, `ausschluss_moeglich_mono`):** Sie hat nur die rechtzeitige, zulässige Berufung, und nur solange kein Ausschluss besteht; der Ausschluss braucht Gefahr im Verzug und dringende Gebotenheit nach Interessenabwägung.
* **Berufungsvorentscheidung (`bvEnde_beispiele`, `vorlageantrag_grenzen`, `bvAusserKraft_beispiele`):** Zwei Monate ab Einlangen (§ 32 Abs 2 mit Monatsende), der Vorlageantrag zwei Wochen ab Zustellung; die Berufungsvorentscheidung tritt mit dem rechtzeitigen Vorlageantrag außer Kraft.
* **Mitteilung neuer Tatsachen (`mitteilung_schlaegt_offen`, `aeusserungsfrist_grenzen`):** Die Äußerungsfrist ist angemessen und darf zwei Wochen (14 Tage) nicht übersteigen; 14 Tage sind zulässig, 15 nicht.
* **Entscheidung der Berufungsbehörde (`entscheidungsweg_beispiele`, `entscheidungsweg_sachentscheidung_regel`):** Unzulässige und verspätete Berufungen werden zurückgewiesen; sonst gilt die Sachentscheidung, es sei denn, die Zurückverweisung ist nach Abs 2 zulässig und gewählt; fehlt die Voraussetzung der Zurückverweisung feststehend, ist die Sachentscheidung sicher, auch bei offener Wahl.
* **Begründung des Berufungsbescheids (`begruendung_berufungsbescheid_immer`):** Der Spruch der Berufungsbehörde ist auch bei Stattgabe zu begründen; sonst gilt § 58 Abs 2 (`AVG.Bescheid.begruendungspflichtig`).

**Annahmen:**
* Alle Fristen laufen in ganzen Tagen (`AVG.Fristen`); die Einbringung gilt nach § 33 Abs 3 Z 1 AVG mit der Übergabe an den Zustelldienst (`rechtzeitigMitPostlauf`); die Berufungsvorentscheidung wird mit ihrem Erlassungstag gezählt, das Einlangen bei der Behörde erster Instanz ist der Fristbeginn.
* Die Tatsachen (zugestellt, eingebracht, ausdrücklicher Verzicht) bringt der Aufrufer mit; Unbestimmtes („angemessen“, „Gefahr im Verzug“, „dringend geboten“, „unvermeidlich“, „Ersparnis an Zeit und Kosten“) sind Wertungen mit der Voreinstellung offen.
* Der Verzicht nach Abs 4 ist nur nach Zustellung oder Verkündung erfasst; für einen früheren Verzicht trifft das Modell keine Aussage.

## Nicht modelliert

* @nicht-modelliert p64/abs2/satz2: Soll-Vorschrift („tunlichst“) ohne Rechtsfolge bei Verstoß; der Ausspruch gehört nach RS0108075 und RS0108079 ohnedies zu den selbständigen Nebenaussprüchen. Nur zitiert.
* @nicht-modelliert p63/abs1/satz1: Verweis für den eigenen Wirkungsbereich der Gemeinde auf die Verwaltungsvorschriften (Instanzenzug und Berufungsrecht); die Antwort liefert allein die fremde Vorschrift, der Text selbst enthält keine Voraussetzung, die sich rechnen ließe. Nur zitiert.
* @nicht-modelliert p66/abs3: Befugnis zur eigenen Verhandlung und Beweisaufnahme bei „Ersparnis an Zeit und Kosten“; die Ersparnis ist eine reine Wertung der Behörde, das Modell würde sie nur unverändert zurückgeben. Nur zitiert.
* @nicht-modelliert p66/abs1: Organisationsvorschrift (Durchführung durch eine untergeordnete Behörde oder durch die Berufungsbehörde selbst); keine Rechtsfolge, die sich vom Zustand unterscheidet. Nur zitiert.
* Der Instanzenzug im eigenen Wirkungsbereich der Gemeinde (Verwaltungsvorschriften), der Inhalt der Berufungsvorentscheidung, die Verständigung der Parteien im Einzelnen (nur als Pflicht erfasst), die Zustellung, das Parteiengehör im Berufungsverfahren über die Äußerungsfrist hinaus, der Berufungsverzicht vor Zustellung, die Rechtsfolgen von Mängeln der Berufung (§ 13 Abs 3), die Bindung an die Rechtsansicht der Berufungsbehörde bei Zurückverweisung, der Übergang zum Beschwerdeverfahren vor dem Verwaltungsgericht (VwGVG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 63 bis 67 AVG (Berufung, Berufungsvorentscheidung, Vorlageantrag, Entscheidung der Berufungsbehörde) | `anfechtung_beispiele`, `inhaltBerufung_beispiele`, `verzicht_beidseitig`

namespace AustrianLawLean.AVG.Berufung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AVG.Erlassung (Pruefung)

/-! ## Welches Rechtsmittel zuerst: Berufung in der Gemeinde oder Beschwerde (Art 118 Abs 4, 132 Abs 5 B-VG, § 63 Abs 1 AVG) -/

/-- Das erste Rechtsmittel gegen einen Bescheid einer Verwaltungsbehörde. -/
inductive ErstesRechtsmittel where
  /-- Berufung im Instanzenzug der Gemeinde. -/
  | berufung
  /-- Beschwerde an das Verwaltungsgericht. -/
  | beschwerde
  /-- Nicht entscheidbar: Rechtsmittelbelehrung des Bescheides lesen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 118 Abs 4 Satz 2 B-VG: Im eigenen Wirkungsbereich der Gemeinde gibt es einen zweistufigen Instanzenzug, den das Gesetz ausschließen kann; Art 132 Abs 5 B-VG: Beschwerde erst nach
    seiner Erschöpfung. `eigenerWirkungsbereich`: Hat eine Gemeindebehörde in einer Angelegenheit des eigenen Wirkungsbereiches entschieden? `ausgeschlossen`: Hat der Bundes- oder Landesgesetzgeber
    den Instanzenzug ausgeschlossen (nicht am Bescheid prüfbar außer über seine Belehrung)? Lesart: Außerhalb des eigenen Wirkungsbereiches der Gemeinde gibt es nach diesem Modell keine Berufung,
    sondern sogleich die Beschwerde (Art 130 Abs 1 Z 1 B-VG). Besondere Instanzenzüge, etwa bei Selbstverwaltungskörpern, sind nicht berücksichtigt. -/
def erstesRechtsmittel (eigenerWirkungsbereich ausgeschlossen : Wertung) : ErstesRechtsmittel :=
  match Wertung.und eigenerWirkungsbereich (Wertung.nicht ausgeschlossen) with
  | .ja => .berufung
  | .nein => .beschwerde
  | .offen => .offen

/-- **Beispiele (alle Ausgänge):** Gemeinde in eigener Sache ohne Ausschluss: Berufung. Mit Ausschluss oder außerhalb des eigenen Wirkungsbereiches: Beschwerde. Offen, wenn die entscheidende Frage offen ist. -/
theorem erstesRechtsmittel_beispiele :
    erstesRechtsmittel .ja .nein = .berufung ∧ erstesRechtsmittel .ja .ja = .beschwerde ∧ erstesRechtsmittel .nein .nein = .beschwerde ∧
    erstesRechtsmittel .nein .offen = .beschwerde ∧ erstesRechtsmittel .offen .ja = .beschwerde ∧ erstesRechtsmittel .offen .nein = .offen ∧
    erstesRechtsmittel .ja .offen = .offen := by decide

/-- **Satz:** Bei bekanntem Ausschluss stimmt das Ergebnis mit dem Instanzenzug des Art 118 Abs 4 (`BVG.Gemeinde.instanzenzug`) überein. -/
theorem erstesRechtsmittel_wie_art118 (ausgeschlossen : Bool) :
    (erstesRechtsmittel .ja (.ofBool ausgeschlossen) = .berufung ↔ BVG.Gemeinde.instanzenzug ausgeschlossen = .zweistufig) := by
  cases ausgeschlossen <;> decide

/-! ## § 63 AVG: Zulässigkeit, Inhalt, Verzicht und Frist -/

/-- Gegenstand einer möglichen Berufung, soweit § 63 AVG ihn unterscheidet. -/
inductive Gegenstand where
  /-- Die Bewilligung der Wiederaufnahme. -/
  | wiederaufnahmeBewilligung
  /-- Die Verfügung der Wiederaufnahme von Amts wegen. -/
  | wiederaufnahmeVerfuegung
  /-- Die Bewilligung der Wiedereinsetzung. -/
  | wiedereinsetzungBewilligung
  /-- Eine Verfahrensanordnung. -/
  | verfahrensanordnung
  /-- Jede andere Erledigung (auch die Abweisung eines Wiederaufnahme- oder Wiedereinsetzungsantrags). -/
  | sonstigeErledigung
  deriving DecidableEq, Repr

/-- Was § 63 zur Anfechtbarkeit sagt. -/
inductive Anfechtung where
  /-- Die Berufung ist nicht zulässig (Abs 1 Satz 2). -/
  | ausgeschlossen
  /-- Keine abgesonderte Berufung; erst in der Berufung gegen den erledigenden Bescheid (Abs 2). -/
  | nurMitErledigung
  /-- § 63 regelt die Zulässigkeit hier nicht (das heißt nicht, dass sie unzulässig wäre). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 63 Abs 1 Satz 2 und Abs 2 AVG: Gegen die Bewilligung oder die Verfügung der Wiederaufnahme und gegen die Bewilligung der Wiedereinsetzung
    ist eine Berufung nicht zulässig; gegen Verfahrensanordnungen ist eine abgesonderte Berufung nicht zulässig, sie können erst in der
    Berufung gegen den die Sache erledigenden Bescheid angefochten werden.
    @key p63/abs1/satz2
    @key p63/abs2/satz1
    @key p63/abs2/satz2 -/
def anfechtung (g : Gegenstand) : Anfechtung :=
  match g with
  | .wiederaufnahmeBewilligung => .ausgeschlossen
  | .wiederaufnahmeVerfuegung => .ausgeschlossen
  | .wiedereinsetzungBewilligung => .ausgeschlossen
  | .verfahrensanordnung => .nurMitErledigung
  | .sonstigeErledigung => .nichtGeregelt

/-- **Satz (Beispiele, alle Ausgänge):** Die drei Ausschlüsse, die Verfahrensanordnung und die übrigen Erledigungen. -/
theorem anfechtung_beispiele :
    anfechtung .wiederaufnahmeBewilligung = .ausgeschlossen ∧ anfechtung .wiederaufnahmeVerfuegung = .ausgeschlossen ∧
    anfechtung .wiedereinsetzungBewilligung = .ausgeschlossen ∧ anfechtung .verfahrensanordnung = .nurMitErledigung ∧
    anfechtung .sonstigeErledigung = .nichtGeregelt := by
  decide

/-- § 63 Abs 3 AVG: Die Berufung hat den Bescheid zu bezeichnen, gegen den sie sich richtet, und einen begründeten Berufungsantrag zu enthalten.
    Fehlt ein Bestandteil, widerspricht sie der Bestimmung; „begründet“ ist eine Wertung.
    @key p63/abs3 -/
def inhaltBerufung (bezeichnetBescheid antragVorhanden : Bool) (begruendet : Wertung) : Pruefung :=
  if !(bezeichnetBescheid && antragVorhanden) then .verstoesst
  else match begruendet with
    | .ja => .entspricht
    | .nein => .verstoesst
    | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Vollständig und begründet entspricht; ein fehlender Bestandteil verstößt auch bei offener Begründung; sonst
    entscheidet die Wertung. -/
theorem inhaltBerufung_beispiele :
    inhaltBerufung true true .ja = .entspricht ∧ inhaltBerufung true false .offen = .verstoesst ∧
    inhaltBerufung false true .ja = .verstoesst ∧ inhaltBerufung true true .nein = .verstoesst ∧
    inhaltBerufung true true .offen = .offen := by
  decide

/-- § 63 Abs 4 AVG: Eine Berufung ist nicht mehr zulässig, wenn die Partei nach der Zustellung oder Verkündung des Bescheides ausdrücklich auf die
    Berufung verzichtet hat. Wahr heißt: Abs 4 schließt die Berufung aus; falsch heißt nur, dass Abs 4 sie nicht ausschließt.
    @key p63/abs4 -/
def verzichtSchliesstAus (ausdruecklich nachZustellungOderVerkuendung : Bool) : Bool :=
  ausdruecklich && nachZustellungOderVerkuendung

/-- **Satz (beidseitig):** Nur der ausdrückliche Verzicht nach Zustellung oder Verkündung schließt die Berufung aus; ein bloß stillschweigender oder
    ein vorheriger Verzicht fällt nicht unter Abs 4. -/
theorem verzicht_beidseitig :
    verzichtSchliesstAus true true = true ∧ verzichtSchliesstAus true false = false ∧
    verzichtSchliesstAus false true = false := by
  decide

/-- § 63 Abs 5 Satz 2 AVG: Die Frist beginnt für jede Partei mit der an sie erfolgten Zustellung der schriftlichen Ausfertigung des Bescheides,
    im Fall bloß mündlicher Verkündung mit dieser. `none`: kein Beginn, die Frist läuft nicht.
    @key p63/abs5/satz2 -/
def berufungsfristBeginn (zustellung verkuendung : Option Tag) : Option Tag :=
  match zustellung with
  | some z => some z
  | none => verkuendung

/-- Wo die Berufung eingebracht wird. -/
inductive Einbringungsort where
  /-- Bei der Behörde, die den Bescheid in erster Instanz erlassen hat (Abs 5 Satz 1). -/
  | erstinstanz
  /-- Bei der Berufungsbehörde (Abs 5 Satz 3). -/
  | berufungsbehoerde
  /-- Bei einer anderen Stelle. -/
  | andereStelle
  deriving DecidableEq, Repr

/-- § 63 Abs 5 Satz 1 und 3 AVG: Die Berufung ist binnen zwei Wochen bei der Behörde erster Instanz einzubringen; wird sie innerhalb der Frist
    bei der Berufungsbehörde eingebracht, gilt dies als rechtzeitige Einbringung. `uebergabe`: Tag der Übergabe an den Zustelldienst oder der
    Einbringung (§ 33 Abs 3 Z 1 AVG). `none`: der Text sagt nichts (Frist nicht begonnen oder Einbringung bei einer anderen Stelle).
    @key p63/abs5/satz1
    @key p63/abs5/satz3 -/
def berufungRechtzeitig (k : Kalender) (zustellung verkuendung : Option Tag) (ort : Einbringungsort) (uebergabe : Tag) : Option Bool :=
  match berufungsfristBeginn zustellung verkuendung, ort with
  | none, _ => none
  | _, .andereStelle => none
  | some b, _ => some (rechtzeitigMitPostlauf (fristEndeWochen k b 2) uebergabe)

/-- § 63 Abs 5 Satz 3 AVG: Die Berufungsbehörde hat die bei ihr eingebrachte Berufung unverzüglich an die Behörde erster Instanz weiterzuleiten.
    Wahr heißt: es besteht die Pflicht; falsch heißt nur, dass Satz 3 sie nicht anordnet.
    @key p63/abs5/satz3 -/
def weiterzuleiten (ort : Einbringungsort) : Bool := decide (ort = .berufungsbehoerde)

/-- **Satz (Grenzfälle, beidseitig):** Zustellung Montag, 7. 12. 2026: Ende Montag, 21. 12. 2026; am Endtag rechtzeitig, am Tag danach nicht; bei der
    Berufungsbehörde dasselbe; bei einer anderen Stelle ist das Ergebnis `none`; ohne Zustellung und Verkündung ebenfalls `none` (keine Frist); bei bloß mündlicher
    Verkündung am Montag, 7. 12. 2026 beginnt die Frist mit dieser, die später zugestellte Ausfertigung (9. 12. 2026) verschiebt den Beginn. -/
theorem berufungRechtzeitig_grenzen :
    berufungRechtzeitig kalender2026 (some (tagNr 2026 12 7)) none .erstinstanz (tagNr 2026 12 21) = some true ∧
    berufungRechtzeitig kalender2026 (some (tagNr 2026 12 7)) none .erstinstanz (tagNr 2026 12 22) = some false ∧
    berufungRechtzeitig kalender2026 (some (tagNr 2026 12 7)) none .berufungsbehoerde (tagNr 2026 12 21) = some true ∧
    berufungRechtzeitig kalender2026 (some (tagNr 2026 12 7)) none .andereStelle (tagNr 2026 12 21) = none ∧
    berufungRechtzeitig kalender2026 none none .erstinstanz (tagNr 2026 12 21) = none ∧
    berufungRechtzeitig kalender2026 none (some (tagNr 2026 12 7)) .erstinstanz (tagNr 2026 12 21) = some true ∧
    berufungRechtzeitig kalender2026 (some (tagNr 2026 12 9)) (some (tagNr 2026 12 7)) .erstinstanz (tagNr 2026 12 23) = some true ∧
    berufungRechtzeitig kalender2026 (some (tagNr 2026 12 9)) (some (tagNr 2026 12 7)) .erstinstanz (tagNr 2026 12 24) = some false := by
  decide +kernel

/-- **Satz (wie die allgemeine Regel des § 61 Abs 2):** Ohne Rechtsmittelbelehrung gilt die gesetzliche Frist von zwei Wochen; die Rechtzeitigkeit
    stimmt dann mit `AVG.Bescheid.rechtzeitig` überein. -/
theorem berufungRechtzeitig_wie_61 (k : Kalender) (z : Tag) (ort : Einbringungsort) (h : ort ≠ .andereStelle) (u : Tag) :
    berufungRechtzeitig k (some z) none ort u = some (AustrianLawLean.AVG.Bescheid.rechtzeitig k 2 .fehlt z u) := by
  cases ort <;> first | exact absurd rfl h | rfl

/-! ## § 64 AVG: aufschiebende Wirkung -/

/-- § 64 Abs 1 AVG: Eine rechtzeitig eingebrachte und zulässige Berufung hat aufschiebende Wirkung; nach RS0049521 haben nur solche Rechtsmittel eine
    den Eintritt der Rechtskraft hemmende Wirkung. `ausschlussBescheid`: die Behörde hat die Wirkung nach Abs 2 mit Bescheid ausgeschlossen.
    @key p64/abs1 -/
def aufschiebendeWirkung (rechtzeitig zulaessig ausschlussBescheid : Bool) : Bool :=
  rechtzeitig && zulaessig && !ausschlussBescheid

/-- **Satz (Beispiele, beidseitig; RS0049521, RS0049523):** Rechtzeitig, zulässig, ohne Ausschluss: Wirkung; jeweils eines davon anders: keine. -/
theorem aufschiebendeWirkung_beispiele :
    aufschiebendeWirkung true true false = true ∧ aufschiebendeWirkung false true false = false ∧
    aufschiebendeWirkung true false false = false ∧ aufschiebendeWirkung true true true = false := by
  decide

/-- § 64 Abs 2 Satz 1 AVG: Die Behörde kann die aufschiebende Wirkung mit Bescheid ausschließen, wenn nach Abwägung der berührten öffentlichen
    Interessen und der Interessen anderer Parteien der vorzeitige Vollzug oder die Ausübung der eingeräumten Berechtigung wegen Gefahr im Verzug
    dringend geboten ist. `ja`: Ausschluss möglich; `nein`: nicht möglich; die Ausübung bleibt Ermessen der Behörde (nicht modelliert).
    @key p64/abs2/satz1 -/
def ausschlussMoeglich (gefahrImVerzug dringendGeboten : Wertung) : Wertung := Wertung.und gefahrImVerzug dringendGeboten

/-- **Satz (Beispiele, feststehend schlägt offen):** Fehlt eine Voraussetzung feststehend, ist der Ausschluss nicht möglich, auch wenn die andere
    offen ist. -/
theorem ausschluss_beispiele :
    ausschlussMoeglich .ja .ja = .ja ∧ ausschlussMoeglich .nein .offen = .nein ∧ ausschlussMoeglich .offen .nein = .nein ∧
    ausschlussMoeglich .ja .offen = .offen := by
  decide

/-- **Satz (Monotonie):** Entscheidet man eine der Wertungen, verfeinert sich das Ergebnis. -/
theorem ausschluss_moeglich_mono {g g' d d' : Wertung} (hg : Wertung.Verfeinert g g') (hd : Wertung.Verfeinert d d') :
    Wertung.Verfeinert (ausschlussMoeglich g d) (ausschlussMoeglich g' d') :=
  Wertung.und_mono hg hd

/-! ## § 64a AVG: Berufungsvorentscheidung -/

/-- § 64a Abs 1 Satz 1 AVG: Die Behörde kann die Berufung binnen zwei Monaten nach Einlangen bei der Behörde erster Instanz durch
    Berufungsvorentscheidung erledigen (§ 32 Abs 2: gleicher Tag des zweiten Folgemonats, bei fehlendem Tag der letzte Tag; § 33 Abs 2).
    @key p64a/abs1/satz1 -/
def bvEnde (k : Kalender) (einlangen : Tag) : Tag := fristEndeMonate k (Datum.ofTag einlangen) 2

/-- Die Berufungsvorentscheidung ist rechtzeitig, wenn sie spätestens am Endtag ergeht. -/
def bvRechtzeitig (k : Kalender) (einlangen erlassen : Tag) : Bool := decide (erlassen ≤ bvEnde k einlangen)

/-- **Satz (Grenzfälle, beidseitig):** Einlangen Montag, 5. 10. 2026: rechnerisches Ende Samstag, 5. 12. 2026, verschoben auf Montag, 7. 12. 2026;
    der Tag danach ist zu spät. Einlangen am 31. 12. 2026: der Februar 2027 hat keinen 31. Tag, die Frist endet am 28. 2. 2027 (ein Sonntag), also
    am Montag, 1. 3. 2027. -/
theorem bvEnde_beispiele :
    bvEnde kalender2026 (tagNr 2026 10 5) = tagNr 2026 12 7 ∧
    bvRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 12 7) = true ∧
    bvRechtzeitig kalender2026 (tagNr 2026 10 5) (tagNr 2026 12 8) = false ∧
    bvEnde kalender2026 (tagNr 2026 12 31) = tagNr 2027 3 1 := by
  decide +kernel

/-- § 64a Abs 2 AVG: Jede Partei kann binnen zwei Wochen nach Zustellung der Berufungsvorentscheidung den Vorlageantrag stellen (Übergabe an den
    Zustelldienst, § 33 Abs 3 Z 1).
    @key p64a/abs2 -/
def vorlageantragRechtzeitig (k : Kalender) (zustellung uebergabe : Tag) : Bool :=
  rechtzeitigMitPostlauf (fristEndeWochen k zustellung 2) uebergabe

/-- **Satz (Grenzfälle, beidseitig):** Zustellung Montag, 7. 12. 2026: am 21. 12. rechtzeitig, am 22. 12. nicht. -/
theorem vorlageantrag_grenzen :
    vorlageantragRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21) = true ∧
    vorlageantragRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22) = false := by
  decide +kernel

/-- § 64a Abs 3 Satz 1 AVG: Mit Einlangen des Vorlageantrages tritt die Berufungsvorentscheidung außer Kraft. Der Text nennt die Rechtzeitigkeit
    nicht; für einen verspäteten Vorlageantrag liefert das Modell `none` (Satz 3 verlangt dessen Zurückweisung, das Verhältnis ist offen).
    @key p64a/abs3/satz1 -/
def bvAusserKraft (vorlageantragEingelangt rechtzeitig : Bool) : Option Bool :=
  if !vorlageantragEingelangt then some false
  else if rechtzeitig then some true else none

/-- § 64a Abs 3 Satz 2 AVG: Die Behörde hat die Parteien vom Außerkrafttreten zu verständigen. Wahr heißt: die Pflicht besteht.
    @key p64a/abs3/satz2 -/
def verstaendigungGeschuldet (bv : Option Bool) : Bool := decide (bv = some true)

/-- § 64a Abs 3 Satz 3 AVG: Verspätete oder unzulässige Vorlageanträge sind zurückzuweisen. Wahr heißt: die Pflicht besteht.
    @key p64a/abs3/satz3 -/
def zurueckzuweisen (rechtzeitig zulaessig : Bool) : Bool := !(rechtzeitig && zulaessig)

/-- **Satz (Beispiele, alle Ausgänge):** Ohne Vorlageantrag bleibt die Berufungsvorentscheidung; mit rechtzeitigem tritt sie außer Kraft und die
    Parteien sind zu verständigen; beim verspäteten bleibt das Außerkrafttreten `none`, die Zurückweisung wird aber verlangt. -/
theorem bvAusserKraft_beispiele :
    bvAusserKraft false true = some false ∧ bvAusserKraft true true = some true ∧ bvAusserKraft true false = none ∧
    verstaendigungGeschuldet (bvAusserKraft true true) = true ∧ verstaendigungGeschuldet (bvAusserKraft true false) = false ∧
    zurueckzuweisen false true = true ∧ zurueckzuweisen true false = true ∧ zurueckzuweisen true true = false := by
  decide

/-- Die Inhalte, die § 64a Abs 1 Satz 2 AVG der Berufungsvorentscheidung zulässt. -/
inductive BvInhalt where
  /-- Zurückweisung der Berufung als unzulässig. -/
  | zurueckweisungUnzulaessig
  /-- Zurückweisung der Berufung als verspätet. -/
  | zurueckweisungVerspaetet
  /-- Aufhebung des Bescheides. -/
  | aufhebung
  /-- Abänderung nach jeder Richtung. -/
  | abaenderung
  deriving DecidableEq, Repr

/-- § 64a Abs 1 Satz 2 AVG: Die Behörde kann die Berufung (nach Vornahme notwendiger Ergänzungen des Ermittlungsverfahrens) als unzulässig oder verspätet
    zurückweisen, den Bescheid aufheben oder nach jeder Richtung abändern. Die Menge der zulässigen Inhalte; die Zurückweisung nur, soweit die Berufung
    tatsächlich unzulässig beziehungsweise verspätet ist (so gelesen, der Text sagt es mit „als“). Die Ergänzung des Ermittlungsverfahrens ist keine Eingabe.
    @key p64a/abs1/satz2 -/
def bvInhaltZulaessig (i : BvInhalt) (unzulaessig verspaetet : Bool) : Bool :=
  match i with
  | .zurueckweisungUnzulaessig => unzulaessig
  | .zurueckweisungVerspaetet => verspaetet
  | .aufhebung => true
  | .abaenderung => true

/-- **Satz (beidseitig):** Aufhebung und Abänderung sind stets zulässige Inhalte; Zurückweisung nur bei Unzulässigkeit beziehungsweise Verspätung. -/
theorem bvInhaltZulaessig_beispiele :
    bvInhaltZulaessig .aufhebung false false = true ∧ bvInhaltZulaessig .abaenderung false false = true ∧
    bvInhaltZulaessig .zurueckweisungUnzulaessig true false = true ∧ bvInhaltZulaessig .zurueckweisungUnzulaessig false true = false ∧
    bvInhaltZulaessig .zurueckweisungVerspaetet false true = true ∧ bvInhaltZulaessig .zurueckweisungVerspaetet true false = false := by
  decide

/-! ## § 65 AVG: Mitteilung neuer Tatsachen -/

/-- § 65 AVG: Werden in einer Berufung neue Tatsachen oder Beweise vorgebracht, die der Behörde erheblich scheinen, hat sie hievon unverzüglich die
    etwaigen Berufungsgegner zu verständigen. `ja`: Mitteilung geschuldet; `nein`: nicht (kein neues Vorbringen, nicht erheblich oder kein
    Berufungsgegner); die Erheblichkeit ist eine Wertung.
    @key p65/t1 -/
def mitteilungGeschuldet (neuesVorbringen : Bool) (erheblich : Wertung) (berufungsgegner : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool neuesVorbringen) (Wertung.und erheblich (Wertung.ofBool berufungsgegner))

/-- **Satz (feststehend schlägt offen):** Ohne neues Vorbringen oder ohne Berufungsgegner ist keine Mitteilung geschuldet, auch wenn die Erheblichkeit
    offen ist. -/
theorem mitteilung_schlaegt_offen :
    mitteilungGeschuldet false .offen true = .nein ∧ mitteilungGeschuldet true .offen false = .nein ∧
    mitteilungGeschuldet true .offen true = .offen ∧ mitteilungGeschuldet true .ja true = .ja := by
  decide

/-- § 65 AVG: Den Berufungsgegnern ist Gelegenheit zu geben, binnen angemessener, zwei Wochen nicht übersteigender Frist Kenntnis zu nehmen und
    sich zu äußern. Die Frist in Tagen (zwei Wochen sind 14 Tage); die Angemessenheit ist eine Wertung.
    @key p65/t1 -/
def aeusserungsfristZulaessig (tage : Nat) (angemessen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (tage ≤ 14))) angemessen

/-- **Satz (Grenzfälle, beidseitig):** 14 Tage sind zulässig, 15 nicht (auch bei offener Angemessenheit). -/
theorem aeusserungsfrist_grenzen :
    aeusserungsfristZulaessig 14 .ja = .ja ∧ aeusserungsfristZulaessig 15 .ja = .nein ∧ aeusserungsfristZulaessig 15 .offen = .nein ∧
    aeusserungsfristZulaessig 14 .offen = .offen := by
  decide

/-- Rechtsprechung RS0049531 zu § 66 Abs 4 in Verbindung mit §§ 37, 39, 56 AVG: Es besteht grundsätzlich kein Neuerungsverbot; die Berufungsbehörde
    berücksichtigt Änderungen der Sach- und Beweislage nach dem erstinstanzlichen Bescheid. Das Neuerungsverbot ist hier die Wertung des Aufrufers,
    das Ergebnis ist `nein`, außer er entscheidet anders. -/
def neuerungErlaubt (verbotNachSpezialvorschrift : Wertung) : Wertung := Wertung.nicht verbotNachSpezialvorschrift

/-- **Satz (RS0049531, beidseitig):** Gibt es kein besonderes Verbot, ist Neues erlaubt; gibt es eines feststehend, nicht; sonst offen. -/
theorem neuerung_erlaubt :
    neuerungErlaubt .nein = .ja ∧ neuerungErlaubt .ja = .nein ∧ neuerungErlaubt .offen = .offen := by
  decide

/-! ## § 66 AVG: Entscheidung der Berufungsbehörde -/

/-- Wie die Berufungsbehörde entscheidet. -/
inductive Entscheidungsweg where
  /-- Zurückweisung als unzulässig oder verspätet (Abs 4 Satz 1). -/
  | zurueckweisung
  /-- Behebung und Zurückverweisung (Abs 2). -/
  | zurueckverweisung
  /-- Entscheidung in der Sache selbst (Abs 4). -/
  | sachentscheidung
  /-- Hängt an der offenen Wertung zur Zurückverweisung. -/
  | offen
  deriving DecidableEq, Repr

/-- `Entscheidungsweg` als flacher Ergebnistyp. -/
instance : Verfeinerbar Entscheidungsweg := Verfeinerbar.flach Entscheidungsweg.offen

/-- § 66 Abs 2 AVG (Rechtslage, nicht Wahl): Ob die Zurückverweisung zulässig ist. Bei unzulässiger oder verspäteter Berufung nein; sonst die
    Wertung, ob die Durchführung oder Wiederholung einer mündlichen Verhandlung unvermeidlich erscheint (offen bleibt offen). -/
def zurueckverweisungZulaessig (unzulaessigOderVerspaetet : Bool) (verhandlungUnvermeidlich : Wertung) : Wertung :=
  if unzulaessigOderVerspaetet then .nein else verhandlungUnvermeidlich

/-- **Satz (Rechtslage getrennt von der Wahl):** Die Zulässigkeit hängt nicht davon ab, ob die Behörde zurückverweist. -/
theorem zurueckverweisungZulaessig_beispiele :
    zurueckverweisungZulaessig false .ja = .ja ∧ zurueckverweisungZulaessig false .nein = .nein ∧ zurueckverweisungZulaessig false .offen = .offen ∧
    zurueckverweisungZulaessig true .ja = .nein := by
  decide

/-- § 66 Abs 2 und 4 Satz 1 AVG: Ist der Sachverhalt so mangelhaft, dass die Durchführung oder Wiederholung einer mündlichen Verhandlung
    unvermeidlich erscheint (`verhandlungUnvermeidlich`, Wertung), kann die Berufungsbehörde den Bescheid beheben und zurückverweisen (`gewaehlt`:
    sie tut es; das ist eine Tatsache, die Rechtslage steht in `zurueckverweisungZulaessig`); außer in diesem Fall hat sie, sofern die Berufung nicht zurückzuweisen ist, immer in der Sache selbst zu entscheiden. Der Rückgabewert ist der Weg, den die Behörde mit der gegebenen Wahl einschlägt; wählt sie die Zurückverweisung
    ohne Voraussetzung, ist das Ergebnis `sachentscheidung`, die Entscheidung bleibt in der Sache.
    @key p66/abs2
    @key p66/abs4/satz1 -/
def entscheidungsweg (unzulaessigOderVerspaetet gewaehlt : Bool) (verhandlungUnvermeidlich : Wertung) : Entscheidungsweg :=
  if unzulaessigOderVerspaetet then .zurueckweisung
  else if !gewaehlt then .sachentscheidung
  else match verhandlungUnvermeidlich with
    | .ja => .zurueckverweisung
    | .nein => .sachentscheidung
    | .offen => .offen

/-- **Satz (Beispiele, alle Ausgänge):** Zurückweisung, Zurückverweisung, Sachentscheidung und offen. -/
theorem entscheidungsweg_beispiele :
    entscheidungsweg true false .nein = .zurueckweisung ∧ entscheidungsweg false true .ja = .zurueckverweisung ∧
    entscheidungsweg false true .nein = .sachentscheidung ∧ entscheidungsweg false false .ja = .sachentscheidung ∧
    entscheidungsweg false true .offen = .offen := by
  decide

/-- **Satz (feststehend schlägt offen, Regel „immer in der Sache selbst“):** Wird die Zurückverweisung nicht gewählt oder fehlt ihre Voraussetzung
    feststehend, ist die Sachentscheidung sicher, auch bei offener Wertung. -/
theorem entscheidungsweg_sachentscheidung_regel (g : Bool) (w : Wertung) :
    entscheidungsweg false false w = .sachentscheidung ∧ entscheidungsweg false g .nein = .sachentscheidung := by
  cases g <;> simp [entscheidungsweg]

/-- **Satz (Monotonie):** Entscheidet man die Wertung, verfeinert sich der Entscheidungsweg. -/
theorem entscheidungsweg_monoton (u g : Bool) : Monoton (fun w : Wertung => entscheidungsweg u g w) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show entscheidungsweg u g a = .offen ∨ entscheidungsweg u g a = entscheidungsweg u g a'
  rcases h' with rfl | rfl
  · cases u <;> cases g <;> cases a' <;> simp [entscheidungsweg]
  · exact Or.inr rfl

/-- § 66 Abs 4 Satz 2 AVG: Die Berufungsbehörde ist berechtigt, im Spruch und in der Begründung ihre Anschauung an die Stelle jener der Unterbehörde
    zu setzen und den Bescheid nach jeder Richtung abzuändern. Die Grenze ist die „Sache“ (RS0049564, RS0049584); unangefochtene, trennbare Teile
    darf sie nicht abändern (RS0049577). `Die Richtung der Abänderung (zum Vorteil oder Nachteil des Berufungswerbers) ist kein Eingang: „nach jeder Richtung“ bindet sie nicht.
    @key p66/abs4/satz2 -/
def abaenderungZulaessig (imRahmenDerSache trennbarerTeilUnangefochten : Bool) : Bool :=
  imRahmenDerSache && !trennbarerTeilUnangefochten && true

/-- **Satz (Beispiele, beidseitig; RS0049564, RS0049577, RS0049584):** Im Rahmen der Sache zulässig; außerhalb nicht; unangefochtene trennbare Teile
    nicht. -/
theorem abaenderung_beispiele :
    abaenderungZulaessig true false = true ∧ abaenderungZulaessig false false = false ∧
    abaenderungZulaessig true true = false := by
  decide

/-! ## § 67 AVG: Bescheide der Berufungsbehörde -/

/-- § 67 AVG: Der III. Teil gilt auch für die Bescheide der Berufungsbehörde, doch ist der Spruch auch dann zu begründen, wenn dem Berufungsantrag
    stattgegeben wird. Für Berufungsbescheide ist die Begründung stets geschuldet; sonst gilt § 58 Abs 2 AVG (`AVG.Bescheid.begruendungspflichtig`).
    @key p67/t1/satz1
    @key p67/t1/satz2 -/
def begruendungGeschuldet (berufungsbescheid vollinhaltlichRechnungGetragen abgesprochenUeberEinwendungen : Bool) : Bool :=
  berufungsbescheid ||
    AustrianLawLean.AVG.Bescheid.begruendungspflichtig vollinhaltlichRechnungGetragen abgesprochenUeberEinwendungen

/-- **Satz (Berufungsbescheid, auch bei Stattgabe):** Der Spruch der Berufungsbehörde ist stets zu begründen; bei Bescheiden erster Instanz, denen
    der Standpunkt der Partei vollinhaltlich entspricht und die über keine Einwendungen absprechen, entfällt die Pflicht. -/
theorem begruendung_berufungsbescheid_immer :
    (∀ v a, begruendungGeschuldet true v a = true) ∧ begruendungGeschuldet false true false = false ∧
    begruendungGeschuldet false false false = true := by
  refine ⟨fun v a => rfl, rfl, rfl⟩

/-- **Satz (Pflicht zur Weiterleitung, beidseitig):** Nur bei der Berufungsbehörde eingebracht besteht die Pflicht aus Satz 3. -/
theorem weiterzuleiten_nur_berufungsbehoerde :
    weiterzuleiten .berufungsbehoerde = true ∧ weiterzuleiten .andereStelle = false := by
  decide

end AustrianLawLean.AVG.Berufung

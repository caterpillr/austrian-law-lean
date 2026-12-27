import AustrianLawLean.AngG.Arbeitsvertrag
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Dienstvertrag: Freizeit in der Kündigungsfrist, vorzeitige Auflösung und ihre Folgen (§§ 1160 bis 1162d ABGB)

Fassung: RIS, geltende Fassung vom 14. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1160 (`NOR40210623`, Überschrift „Freizeit während der Kündigungsfrist“), § 1161 (`NOR40120165`, Überschrift „Insolvenzverfahren“), § 1162 (`NOR12018898`, Überschrift „Vorzeitige Auflösung“), § 1162a (`NOR12018899`), § 1162b (`NOR12018900`), § 1162c (`NOR12018901`) und § 1162d (`NOR12018902`), im Sechsundzwanzigsten Hauptstück, Abschnitt „1. Dienstvertrag“. Die Kündigung selbst (§ 1159, `NOR40273789`, Fristen, Termine, freie Dienstverhältnisse) steht in `AngG.Arbeitsvertrag` und wird hier nicht noch einmal modelliert; zum Zeugnis (§ 1163) und zu den zwingenden Vorschriften (§ 1164) siehe `ABGB.DienstvertragPflichten`.

Zitate:
* **§ 1160 ABGB:** „(1) Bei Kündigung durch den Dienstgeber ist dem Dienstnehmer während der Kündigungsfrist auf sein Verlangen wöchentlich mindestens ein Fünftel der regelmäßigen wöchentlichen Arbeitszeit ohne Schmälerung des Entgelts freizugeben. (2) Ansprüche nach Abs. 1 bestehen nicht, wenn der Dienstnehmer einen Anspruch auf eine Pension aus der gesetzlichen Pensionsversicherung hat, sofern eine Bescheinigung über die vorläufige Krankenversicherung vom Pensionsversicherungsträger ausgestellt wurde. (3) Durch Kollektivvertrag können abweichende Regelungen getroffen werden.“
* **§ 1161 ABGB:** „Welche Wirkungen die Eröffnung des Insolvenzverfahrens über das Vermögen des Dienstgebers auf das Dienstverhältnis hat, bestimmt die Insolvenzordnung.“
* **§ 1162 ABGB:** „Das Dienstverhältnis kann, wenn es für bestimmte Zeit eingegangen wurde, vor Ablauf dieser Zeit, sonst aber ohne Einhaltung einer Kündigungsfrist von jedem Teile aus wichtigen Gründen gelöst werden.“
* **§ 1162a ABGB:** „Wenn der Dienstnehmer ohne wichtigen Grund vorzeitig austritt, kann der Dienstgeber entweder dessen Wiedereintritt zur Dienstleistung nebst Schadenersatz oder Schadenersatz wegen Nichterfüllung des Vertrages verlangen. Wird der Dienstnehmer wegen eines Verschuldens vorzeitig entlassen, so hat er Schadenersatz wegen Nichterfüllung des Vertrages zu leisten. Für die schon bewirkten Leistungen, deren Entgelt noch nicht fällig ist, steht dem Dienstnehmer ein Anspruch auf den entsprechenden Teil des Entgelts nur insoweit zu, als sie nicht durch die vorzeitige Auflösung des Dienstverhältnisses für den Dienstgeber ihren Wert ganz oder zum größten Teil eingebüßt haben.“
* **§ 1162b ABGB:** „Wenn der Dienstgeber den Dienstnehmer ohne wichtigen Grund vorzeitig entläßt oder wenn ihn ein Verschulden an dem vorzeitigen Austritte des Dienstnehmers trifft, behält dieser, unbeschadet weitergehenden Schadenersatzes, seine vertragsgemäßen Ansprüche auf das Entgelt für den Zeitraum, der bis zur Beendigung des Dienstverhältnisses durch Ablauf der Vertragszeit oder durch ordnungsmäßige Kündigung hätte verstreichen müssen, unter Anrechnung dessen, was er infolge des Unterbleibens der Dienstleistung erspart oder durch anderweitige Verwendung erworben oder zu erwerben absichtlich versäumt hat. Soweit jedoch der oben genannte Zeitraum drei Monate nicht übersteigt, kann der Dienstnehmer das ganze für diese Zeit gebührende Entgelt ohne Abzug sofort fordern.“
* **§ 1162c ABGB:** „Trifft beide Teile ein Verschulden an der vorzeitigen Lösung des Dienstverhältnisses, so hat der Richter nach freiem Ermessen zu entscheiden, ob und in welcher Höhe ein Ersatz gebührt.“
* **§ 1162d ABGB:** „Ansprüche wegen vorzeitigen Austrittes oder vorzeitiger Entlassung im Sinne der §§ 1162a und 1162b müssen bei sonstigem Ausschlusse binnen sechs Monaten nach Ablauf des Tages, an dem sie erhoben werden konnten, gerichtlich geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 14. 12. 2026, jeweils Justiz, mit Text, `ris.py judikatur "ABGB §<Nr>" --text --anzahl 10`: § 1160 (8 Treffer, alle gelesen), § 1161 (2 Treffer, alle gelesen), § 1162 (273 Treffer), § 1162a (12 Treffer), § 1162b (89 Treffer), § 1162c (16 Treffer) und § 1162d (22 Treffer): bei mehr als zehn Treffern jeweils die ersten zehn gelesen (einige nur im Anfang), die übrigen nicht abgefragt. Nicht abgefragt: VwGH und VfGH.
* **§ 1160, OGH RS0028274** (`ECLI:AT:OGH0002:1993:RS0028274`, 9 ObA 604/92): »Das Gesetz setzt lediglich eine Kündigung voraus; es ist daher gleichgültig, ob der Dienstgeber oder der Dienstnehmer kündigt.« (Der Rechtssatz steht bei § 1160 ABGB und § 22 AngG; den Zusammenhang der Entscheidung, der Rechtssatz RS0028272 aus derselben Entscheidung betrifft befristete Dienstverhältnisse, habe ich nicht gelesen.) **RS0121537** (`ECLI:AT:OGH0002:2006:RS0121537`, 9 ObA 131/05p): Verweigert der Dienstgeber trotz Begehrens die Freizeit während der Kündigungsfrist, gebührt dem Dienstnehmer eine Entschädigung des Freistellungsanspruchs in Geld; die Höhe richtet sich nach dem konkreten Entgelt für die Zeiten, in denen er bezahlten Sonderurlaub hätte konsumieren können (Wortlaut gekürzt).
* **§ 1160, OGH RS0028266** (`ECLI:AT:OGH0002:1976:RS0028266`): Der Dienstgeber könne das Begehren auf Freizeit zur Postensuche nur aus schwerwiegenden betrieblichen Gründen ablehnen (Anfang des Rechtssatzes). **RS0114301** (`ECLI:AT:OGH0002:2000:RS0114301`): Der Zweck der Postensuchtage liege grundsätzlich darin, dem Arbeitnehmer das Auffinden eines neuen Arbeitsplatzes zu erleichtern (Anfang des Rechtssatzes).
* **§ 1161, OGH RS0021530** (`ECLI:AT:OGH0002:1991:RS0021530`, zuletzt 8 ObS 4/24g): § 1162b und der durch § 1161 verwiesene § 25 KO gingen nicht von der persönlichen Abhängigkeit des Dienstnehmers aus und seien nicht am Schutz des sozial Schwächeren orientiert. **RS0021734** (`ECLI:AT:OGH0002:1991:RS0021734`): »§ 25 KO und die zu ihm ergangene Rechtsprechung ist auch auf den freien Dienstvertrag anzuwenden.«
* **§ 1162, OGH RS0031799** (`ECLI:AT:OGH0002:1973:RS0031799`, zuletzt 2025): »Gründe für die vorzeitige Lösung eines Dienstverhältnisses sind bei sonstiger Verwirkung des Entlassungsrechtes unverzüglich, dass heißt ohne schuldhaftes Zögern, geltend zu machen.« **RS0031587** (`ECLI:AT:OGH0002:1956:RS0031587`): »Der Grundsatz, dass Entlassungsgründe unverzüglich geltend zu machen sind, darf nicht überspannt werden.« **RS0031571** (`ECLI:AT:OGH0002:1955:RS0031571`): Ob eine Entlassung rechtzeitig war, lasse sich nur nach den Umständen des einzelnen Falles beurteilen; die Unterlassung der sofortigen Geltendmachung führe nicht zur Verwirkung, wenn das Zögern in der Sachlage begründet war (Wortlaut gekürzt). **RS0028612** (`ECLI:AT:OGH0002:1976:RS0028612`): Die Auflösungserklärung sei so zu beurteilen, wie sie der Empfänger nach Wortlaut und Geschäftszweck bei objektiver Betrachtung verstehen konnte (Anfang des Rechtssatzes).
* **§ 1162a, OGH RS0110350** (`ECLI:AT:OGH0002:1998:RS0110350`, 9 ObA 127/98m): »Der aus seinem Verschulden entlassene Arbeitnehmer ist nur für jenen Zeitraum ersatzpflichtig, den er unter Beachtung von Kündigungsterminen unter Einhaltung der gebotenen Kündigungsfrist oder bis zum Ablauf einer Befristung des Arbeitsverhältnisses beim Arbeitgeber noch hätte verbringen müssen.« **RS0028158** (`ECLI:AT:OGH0002:1934:RS0028158`): Bei einem unter das AngG fallenden Dienstverhältnis stehe dem Dienstgeber gegen den vertragsbrüchigen Dienstnehmer »nur ein Anspruch auf Schadenersatz und nicht auf Leistung der vertragsmäßigen Dienste« zu. **RS0028194** (`ECLI:AT:OGH0002:1974:RS0028194`): Dem AngG sei eine § 1162a entsprechende Regelung fremd; § 1162a sei auf die zeitwidrige Kündigung eines Angestellten durch den Arbeitgeber nicht analog anzuwenden. **RS0021614** (`ECLI:AT:OGH0002:1978:RS0021614`): War das Dienstverhältnis nicht auf bestimmte Zeit geschlossen, liege im Austritt jedenfalls die Willenserklärung, das Dienstverhältnis zum nächstmöglichen Zeitpunkt zu lösen.
* **§ 1162b, OGH RS0119684** (`ECLI:AT:OGH0002:2004:RS0119684`, zuletzt 2025): Der nach § 25 Abs 1 KO austretende Arbeitnehmer leite seine Ansprüche aus § 29 AngG (§ 1162b) ab und sei auf den Zeitraum beschränkt, der bis zur Beendigung durch ordnungsgemäße Kündigung hätte verstreichen müssen (Wortlaut gekürzt). **RS0120259** (`ECLI:AT:OGH0002:2005:RS0120259`): Der Anrechnungsausschluss des § 1162b letzter Satz beziehungsweise § 29 Abs 2 AngG komme zur Anwendung (Wortlaut gekürzt). **RS0021543** (`ECLI:AT:OGH0002:1975:RS0021543`): Die anzurechnende Ersparnis oder den anrechnungspflichtigen Erwerb müsse der Dienstgeber behaupten und beweisen. **RS0028233** (`ECLI:AT:OGH0002:1992:RS0028233`): Der Fortsetzungsanspruch, der die Leistungsbereitschaft des Arbeitnehmers voraussetzt, könne nicht zeitlich unbegrenzt geltend gemacht werden. **RS0028317** (`ECLI:AT:OGH0002:1991:RS0028317`, abgefragt am 27. Dezember 2026): nennt für § 1162b ABGB und § 29 AngG den Ausschluss der Anrechnung für die ersten drei Monate; das spricht für Lesart B (für das AngG ebenso RS0028296, `AngG.Aufloesung19`).
* **§ 1162c, OGH RS0116864** (`ECLI:AT:OGH0002:2002:RS0116864`, zuletzt 2024): »Die Mitverschuldensregel des § 1162c ABGB beziehungsweise des § 32 AngG ist grundsätzlich nur bei berechtigter vorzeitiger Auflösung - insbesondere dann, wenn beide Teile ein Verschulden trifft, das als so schwerwiegend zu beurteilen ist, dass auf beiden Seiten jeweils ein Austrittsgrund bzw ein Entlassungsgrund verwirklicht wird (vergleiche zum Beispiel 8 ObA 202/95 = Arb 11.427) - anwendbar, und zwar unabhängig davon, ob der Erklärende Arbeitgeber oder Arbeitnehmer ist. Soweit ganz vereinzelt auch bei ungerechtfertigter vorzeitiger Auflösung die Mitverschuldensregel angewendet wurde, muss ein zusätzliches für den vorzeitigen Beendigungsausspruch kausales schuldhaftes Verhalten des anderen Teiles vorliegen.« **RS0021719** (`ECLI:AT:OGH0002:1991:RS0021719`): »§ 1162 c ABGB dient nicht dazu, im Falle einer ungerechtfertigten Entlassung die den Arbeitgeber aus diesem Grund treffenden Rechtsfolgen zu mindern.« **RS0028246** (`ECLI:AT:OGH0002:1983:RS0028246`): Der zweite mögliche Fall der Kulpakompensation liege vor, wenn sich die vorzeitige Auflösung als ungerechtfertigt erweist, der Erklärungsempfänger aber ein schuldhaftes Verhalten eingenommen hat, das im Zusammenwirken mit einem ebenfalls schuldhaften Verhalten des Erklärenden für die Auflösung ursächlich war.
* **§ 1162d, OGH RS0029680** (`ECLI:AT:OGH0002:1982:RS0029680`): »Die Ausschlussfrist des § 1162d ABGB beziehungsweise § 34 AngG gilt für die sogenannte Kündigungsentschädigung, nicht jedoch für Ansprüche auf Abfertigung, Wohnungsbeihilfe und Urlaubsentgelt (§ 6 UrlG).« **RS0021731** (`ECLI:AT:OGH0002:1986:RS0021731`): »Die Frist des § 1162 d ABGB darf nicht durch Einzelvertrag oder Kollektivvertrag zum Nachteil des Dienstnehmers verkürzt werden.« **RS0029720** (`ECLI:AT:OGH0002:1958:RS0029720`): Die Frist könne für den Dienstnehmer verlängert werden. **RS0029697** (`ECLI:AT:OGH0002:1954:RS0029697`, zuletzt 9 ObA 77/23y): »Die Fristen des § 34 AngG, § 34 GutsAngG, § 44 SchSpG, § 1162 d ABGB sind gesetzlich Ausschlußfristen oder Präklusivfristen, auf die § 1 des Fristengesetzes vom 02.07.1947, BGBl Nr 193, Anwendung findet.« (`rechtzeitig1162d`). **RS0122371** (`ECLI:AT:OGH0002:2007:RS0122371`): Ansprüche auf Entgeltfortzahlung nach § 5 EFZG wegen unberechtigter Entlassung im Krankenstand unterlägen der sechsmonatigen Fallfrist des § 1162d.

## Spannungen

### Entlassungs- und Austrittsgründe müssen unverzüglich geltend gemacht werden
**Art:** Ergänzung

**Wortlaut:** § 1162 „Das Dienstverhältnis kann, wenn es für bestimmte Zeit eingegangen wurde, vor Ablauf dieser Zeit, sonst aber ohne Einhaltung einer Kündigungsfrist von jedem Teile aus wichtigen Gründen gelöst werden.“ (`NOR12018898`; eine Frist zur Geltendmachung des Grundes steht nicht im Text)

**Rechtsprechung:** OGH RS0031799 (1973, zuletzt 2025): »Gründe für die vorzeitige Lösung eines Dienstverhältnisses sind bei sonstiger Verwirkung des Entlassungsrechtes unverzüglich, dass heißt ohne schuldhaftes Zögern, geltend zu machen.« RS0031587: »Der Grundsatz, dass Entlassungsgründe unverzüglich geltend zu machen sind, darf nicht überspannt werden.«

**Modell:** `aufloesungZulaessig1162` folgt dem Wortlaut (nur der wichtige Grund), `aufloesungZulaessig1162Rspr` verlangt zusätzlich die unverzügliche Geltendmachung; `lesarten_1162_weichen_nur_bei_verspaetung` beweist, wann sie sich unterscheiden (Grund steht fest und die Geltendmachung nicht, oder Grund offen und Verspätung steht fest). Der Rechtssatz spricht vom Entlassungsrecht; ob er ebenso für den Austritt gilt, ist nicht gelesen; das Modell wendet ihn auf die vorzeitige Auflösung beider Teile an.

### Mitverschulden nach § 1162c nur bei berechtigter Auflösung oder zusätzlichem kausalem Verhalten
**Art:** Einschränkung

**Wortlaut:** § 1162c „Trifft beide Teile ein Verschulden an der vorzeitigen Lösung des Dienstverhältnisses, so hat der Richter nach freiem Ermessen zu entscheiden, ob und in welcher Höhe ein Ersatz gebührt.“ (`NOR12018901`)

**Rechtsprechung:** OGH RS0116864 (2002, zuletzt 2024): Die Mitverschuldensregel sei »grundsätzlich nur bei berechtigter vorzeitiger Auflösung« anwendbar; bei ungerechtfertigter Auflösung müsse »ein zusätzliches für den vorzeitigen Beendigungsausspruch kausales schuldhaftes Verhalten des anderen Teiles vorliegen«. RS0021719: »§ 1162 c ABGB dient nicht dazu, im Falle einer ungerechtfertigten Entlassung die den Arbeitgeber aus diesem Grund treffenden Rechtsfolgen zu mindern.«

**Modell:** `anwendbar1162c` folgt dem Wortlaut (Verschulden beider Teile), `anwendbar1162cRspr` den Rechtssätzen; `lesarten_1162c_weichen_ab` zeigt an einem Beispiel den Unterschied (ungerechtfertigte Auflösung, Verschulden beider, kein zusätzliches kausales Verhalten: Wortlaut ja, Rechtsprechung nein).

**Wortlautfragen ohne Rechtssatz, die das Modell offenlässt oder nach dem Wortlaut entscheidet** (nicht als Spannung geführt):
* § 1160 Abs 1 setzt die „Kündigung durch den Dienstgeber“ voraus; RS0028274 sagt, es sei gleichgültig, ob Dienstgeber oder Dienstnehmer kündigt. Das Modell folgt dem Wortlaut (Dienstgeberkündigung), weil mir der Zusammenhang der Entscheidung nicht bekannt ist; die Eingabe `kuendigungDurchDienstgeber` macht die andere Lesart sichtbar.
* § 1160 Abs 1 verlangt „mindestens ein Fünftel“ der regelmäßigen wöchentlichen Arbeitszeit; ob aufgerundet wird, sagt der Wortlaut nicht. Das Modell prüft das Fünftel ohne Rundung (`5 * Freizeit ≥ Arbeitszeit`) und führt die aufgerundete Mindestdauer getrennt.
* § 1162b Satz 2 sagt, soweit der Zeitraum drei Monate „nicht übersteigt“, könne der Dienstnehmer das ganze Entgelt ohne Abzug sofort fordern. Ob das nur bei einem Gesamtzeitraum bis zu drei Monaten gilt (Lesart A) oder für die ersten drei Monate eines längeren Zeitraums (Lesart B), sagt der Wortlaut nicht; das Modell führt beide (`entschaedigungA`, `entschaedigungB`) und beweist, wann sie übereinstimmen. Die Rechtsprechung folgt Lesart B (RS0028317).
* § 1162d knüpft den Fristbeginn an den „Ablauf des Tages“, an dem die Ansprüche erhoben werden konnten. Ob der Tag selbst oder der Folgetag das Ereignis im Sinn des § 902 Abs 2 ist, sagt der Wortlaut nicht; das Modell führt beide Lesarten (`fristendeA`, `fristendeB`).
* § 1162a Satz 1 spricht vom Austritt ‚ohne wichtigen Grund‘, Satz 2 von Entlassung „wegen eines Verschuldens“; Satz 3 knüpft an die „vorzeitige Auflösung“ an. Der Wortlaut sagt nicht, ob „ganz oder zum größten Teil“ eingebüßt mehr als die Hälfte meint; das Modell führt es als Wertung.
* § 1162 sagt nicht, wer den wichtigen Grund beweist und welche Gründe es gibt (die Beispiele nennen das AngG, §§ 26, 27); das Modell nimmt den Grund als Wertung.

## Befunde

* **§ 1160: Freizeit gebührt auf Verlangen bei Dienstgeberkündigung, nicht bei Pensionsanspruch mit Bescheinigung und nicht, soweit der Kollektivvertrag abweichend regelt; die Mindestmenge ist ein Fünftel der Wochenarbeitszeit, und das Ergebnis stimmt mit der Regel des § 22 AngG (`pruefePostensuchtage`) überein (`freizeit_fuenftel_grenze`, `anspruch_stimmt_mit_angg`, `ohne_verlangen_kein_anspruch`).**
* **§ 1162: Das Dienstverhältnis ist vor Ablauf der Befristung oder ohne Kündigungsfrist aus wichtigem Grund lösbar; nach der Rechtsprechung nur bei unverzüglicher Geltendmachung (`aufloesung_ohne_grund_nein`, `lesarten_1162_weichen_nur_bei_verspaetung`).**
* **§ 1162a: Der Dienstgeber kann beim Austritt ohne wichtigen Grund zwischen Wiedereintritt nebst Schadenersatz und Schadenersatz wegen Nichterfüllung wählen, bei verschuldeter Entlassung schuldet der Dienstnehmer Schadenersatz; für bewirkte Leistungen mit noch nicht fälligem Entgelt gebührt der Teil nur, soweit der Wert nicht eingebüßt ist (`wiedereintritt_nur_beim_austritt`, `entlassung_nur_schadenersatz`, `bewirkte_leistung_wert_eingebuesst`, `bewirkte_leistung_offen`).**
* **§ 1162b: Das Entgelt für die Zeit bis zur ordnungsmäßigen Beendigung bleibt, vermindert um Ersparnis und Erwerb; bis zu drei Monaten ist es ohne Abzug sofort zu fordern; die beiden Lesarten des Wortlauts stimmen überein, wenn der Zeitraum nicht länger als drei Monate ist (`drei_monate_grenze`, `lesarten_stimmen_bis_drei_monate`, `lesarten_weichen_bei_langem_zeitraum`).**
* **§ 1162c: Der Wortlaut verlangt Verschulden beider Teile, die Rechtsprechung schränkt auf berechtigte Auflösungen und zusätzliches kausales Verhalten ein (`lesarten_1162c_weichen_ab`, `berechtigt_beide_verschulden`).**
* **§ 1162d: Die Ausschlussfrist läuft sechs Monate; am letzten Tag ist die Klage noch rechtzeitig, am folgenden nicht, und die beiden Lesarten zum Fristbeginn unterscheiden sich am Monatsende um einen Tag (`frist_grenzen`, `lesarten_fristbeginn`).**

**Annahmen:** (1) Alle Tatsachen (Verlangen, Kündigender, Pensionsbescheinigung, Befristung, Entgeltbeträge in Cent, Tage) sind Eingaben. (2) „Wichtiger Grund“, „unverzüglich“, „Verschulden“, „Wert ganz oder zum größten Teil eingebüßt“ und „berechtigte Auflösung“ sind Wertungen (`ja`, `nein`, `offen`; Kleene-Verknüpfung). (3) Die Mindestfreizeit nach § 1160 wird in Minuten je Woche gerechnet. (4) Die Dauer von drei Monaten und die Frist von sechs Monaten werden mit `Datum.plusMonate` gerechnet (§ 902 Abs 2: Der Tag, der nach Zahl dem Ereignistag entspricht, bei Fehlen der letzte Tag des Monats); der letzte Tag der Frist gehört noch zur Frist (§ 903 Satz 2). Bei § 1162d rückt ein Fristende an einem freien Tag auf den nächsten Werktag (RS0029697); beim Zeitraum des § 1162b wird nicht verschoben. (5) Geld in ganzen Cent; die Anrechnung ist bei null abgeschnitten.

## Nicht modelliert

* § 1160: die Höhe der Entschädigung bei Verweigerung (RS0121537), die schwerwiegenden betrieblichen Gründe (RS0028266), befristete Dienstverhältnisse (RS0028272), der Zweck der Postensuchtage (RS0114301) und der Kollektivvertrag im Einzelnen.
* § 1161: Verweisvorschrift auf die Insolvenzordnung; die Wirkungen der Eröffnung des Insolvenzverfahrens auf das Dienstverhältnis (RS0021530, RS0021734) sind nicht modelliert.
* § 1162: die Gründe selbst (§§ 26, 27 AngG), die Auslegung der Auflösungserklärung (RS0028612), der Fortsetzungsanspruch (RS0028233), besonderer Kündigungs- und Entlassungsschutz.
* § 1162a: die Höhe des Schadenersatzes (RS0110350 begrenzt den Zeitraum auf die Dauer der Kündigungsfrist oder Befristung), Konventionalstrafe, der Anwendungsbereich gegenüber dem AngG (RS0028158, RS0028194), der Austritt als Wille, zum nächstmöglichen Zeitpunkt zu lösen (RS0021614).
* § 1162b: die Anrechnung im Einzelnen und ihre Beweislast (RS0021543), der Anrechnungsausschluss in der Insolvenz (RS0120259) und die Ansprüche im Insolvenzverfahren (RS0119684).
* § 1162c: die Höhe des Ersatzes nach freiem Ermessen und die Fälle der Kulpakompensation im Einzelnen (RS0028246).
* § 1162d: der Umfang der Ansprüche, die unter die Frist fallen (RS0029680, RS0122371), die analoge Anwendung des § 1497 (RS0029716); die Zwingendstellung (RS0021731, RS0029720) steht in `ABGB.DienstvertragPflichten`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1160–1162d ABGB, OGH RS0028274, RS0031799, RS0116864, RS0021719, RS0029680, RS0021731 | `mindestdauer_ist_kleinste_ausreichende`, `anspruch_stimmt_mit_angg`, `lesarten_1162_weichen_nur_bei_verspaetung`, `lesarten_1162c_weichen_ab`, `lesarten_fristbeginn`

namespace AustrianLawLean.ABGB.DienstvertragAufloesung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel)

/-! ## Freizeit während der Kündigungsfrist (§ 1160) -/

/-- § 1160 Abs 1 bis 3: Der Anspruch besteht auf Verlangen des Dienstnehmers bei Kündigung durch den Dienstgeber, nicht bei Pensionsanspruch mit Bescheinigung über die vorläufige Krankenversicherung (Abs 2) und nicht, soweit ein Kollektivvertrag abweichend regelt (Abs 3). -/
def anspruch1160 (verlangt kuendigungDurchDienstgeber pensionMitBescheinigung kvRegeltAnders : Bool) : Bool :=
  verlangt && kuendigungDurchDienstgeber && !pensionMitBescheinigung && !kvRegeltAnders

/-- § 1160 Abs 1: Die Freizeit beträgt wöchentlich mindestens ein Fünftel der regelmäßigen wöchentlichen Arbeitszeit (Minuten, aufgerundet). -/
def mindestFreizeitMinuten (wochenarbeitszeitMinuten : Nat) : Nat := (wochenarbeitszeitMinuten + 4) / 5

/-- § 1160 Abs 1: Die gewährte Freizeit reicht, wenn sie mindestens ein Fünftel der regelmäßigen wöchentlichen Arbeitszeit beträgt (Kreuzmultiplikation, ohne Rundung). -/
def freizeitAusreichend (gewaehrtMinuten wochenarbeitszeitMinuten : Nat) : Bool :=
  decide (wochenarbeitszeitMinuten ≤ 5 * gewaehrtMinuten)

/-- **Befund (§ 1160 Abs 1, Grenze):** Bei 40 Wochenstunden (2400 Minuten) reichen 480 Minuten (ein Fünftel), 479 nicht; die aufgerundete Mindestdauer ist bei 2401 Minuten 481. -/
theorem freizeit_fuenftel_grenze :
    freizeitAusreichend 480 2400 = true ∧ freizeitAusreichend 479 2400 = false ∧
    mindestFreizeitMinuten 2400 = 480 ∧ mindestFreizeitMinuten 2401 = 481 := by
  decide

/-- **Befund (§ 1160 Abs 1):** Die aufgerundete Mindestdauer ist genau die kleinste ausreichende Freizeit. -/
theorem mindestdauer_ist_kleinste_ausreichende (w g : Nat) :
    freizeitAusreichend g w = true ↔ mindestFreizeitMinuten w ≤ g := by
  simp only [freizeitAusreichend, mindestFreizeitMinuten, decide_eq_true_eq]
  omega

/-- **Befund (§ 1160 Abs 1 bis 3):** Der Anspruch besteht genau dann, wenn verlangt, durch den Dienstgeber gekündigt, keine Pensionsbescheinigung und keine abweichende Regelung des Kollektivvertrags vorliegen. -/
theorem anspruch_gdw (v k p c : Bool) :
    anspruch1160 v k p c = true ↔ (v = true ∧ k = true ∧ p = false ∧ c = false) := by
  cases v <;> cases k <;> cases p <;> cases c <;> simp [anspruch1160]

/-- **Befund (§ 1160 Abs 1, „auf sein Verlangen“):** Ohne Verlangen besteht kein Anspruch. -/
theorem ohne_verlangen_kein_anspruch (k p c : Bool) : anspruch1160 false k p c = false := by
  simp [anspruch1160]

/-- **Befund (§ 1160, Verhältnis zu § 22 AngG):** Das Ergebnis stimmt mit der Regel des § 22 AngG überein, die `AngG.Arbeitsvertrag.pruefePostensuchtage` modelliert: Bei Verlangen besteht der Anspruch genau dann, wenn die Prüfung den Fünftel-Anspruch ergibt. -/
theorem anspruch_stimmt_mit_angg (k p c : Bool) :
    anspruch1160 true k p c = true ↔
      AngG.Arbeitsvertrag.pruefePostensuchtage k p c = .anspruchEinFuenftelWoche := by
  cases k <;> cases p <;> cases c <;> simp [anspruch1160, AngG.Arbeitsvertrag.pruefePostensuchtage]

/-! ## Vorzeitige Auflösung (§ 1162) -/

/-- § 1162 (Wortlaut): Das Dienstverhältnis kann aus wichtigen Gründen gelöst werden; eine Frist zur Geltendmachung nennt der Text nicht. -/
def aufloesungZulaessig1162 (wichtigerGrund : Wertung) : Wertung := wichtigerGrund

/-- § 1162 (Rechtsprechung, RS0031799): Der Grund ist bei sonstiger Verwirkung unverzüglich geltend zu machen. -/
def aufloesungZulaessig1162Rspr (wichtigerGrund unverzueglichGeltendGemacht : Wertung) : Wertung :=
  Wertung.und wichtigerGrund unverzueglichGeltendGemacht

/-- **Befund (§ 1162):** Ohne wichtigen Grund ist die Lösung nach § 1162 nicht zulässig, in beiden Lesarten, gleich wie es um die Unverzüglichkeit steht. -/
theorem aufloesung_ohne_grund_nein (u : Wertung) :
    aufloesungZulaessig1162 .nein = .nein ∧ aufloesungZulaessig1162Rspr .nein u = .nein := by
  cases u <;> decide

/-- **Lesarten (§ 1162, Spannung zu RS0031799):** Wortlaut und Rechtsprechung stimmen überein, wenn die unverzügliche Geltendmachung feststeht oder der Grund ausgeschlossen ist; sie weichen ab, wenn der Grund feststeht und die Unverzüglichkeit nicht, oder wenn der Grund offen ist und die Verspätung feststeht. -/
theorem lesarten_1162_weichen_nur_bei_verspaetung (g u : Wertung) :
    aufloesungZulaessig1162 g ≠ aufloesungZulaessig1162Rspr g u ↔
      ((g = .ja ∧ u ≠ .ja) ∨ (g = .offen ∧ u = .nein)) := by
  cases g <;> cases u <;> decide

/-! ## Folgen des vorzeitigen Austritts und der Entlassung (§ 1162a) -/

/-- Art der vorzeitigen Auflösung nach § 1162a. -/
inductive Aufloesung where
  /-- Austritt des Dienstnehmers ohne wichtigen Grund. -/
  | austrittOhneWichtigenGrund
  /-- Entlassung des Dienstnehmers wegen eines Verschuldens. -/
  | entlassungWegenVerschuldens
  /-- Eine andere Auflösung; § 1162a Satz 1 und 2 greifen nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Ersatzanspruch nach § 1162a. -/
inductive Ersatz where
  /-- „Wiedereintritt zur Dienstleistung nebst Schadenersatz“ (Anspruch des Dienstgebers). -/
  | wiedereintrittNebstSchadenersatz
  /-- „Schadenersatz wegen Nichterfüllung des Vertrages“. -/
  | schadenersatzWegenNichterfuellung
  deriving DecidableEq, Repr

/-- § 1162a Satz 1 und 2: Beim Austritt ohne wichtigen Grund kann der Dienstgeber wählen; bei verschuldeter Entlassung schuldet der Dienstnehmer Schadenersatz wegen Nichterfüllung. -/
def waehlbar1162a : Aufloesung → List Ersatz
  | .austrittOhneWichtigenGrund => [.wiedereintrittNebstSchadenersatz, .schadenersatzWegenNichterfuellung]
  | .entlassungWegenVerschuldens => [.schadenersatzWegenNichterfuellung]
  | .andere => []

/-- Ergebnis nach § 1162a Satz 3. -/
inductive Teilentgelt where
  /-- Der Teil des Entgelts steht zu (Cent). -/
  | betrag (cent : Nat)
  /-- Der Wert ist ganz oder zum größten Teil eingebüßt: kein Anspruch. -/
  | entfaellt
  /-- Ob der Wert eingebüßt ist, steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1162a Satz 3: Für bewirkte Leistungen, deren Entgelt noch nicht fällig ist, steht der entsprechende Teil des Entgelts nur zu, soweit sie nicht für den Dienstgeber ihren Wert ganz oder zum größten Teil eingebüßt haben (je Leistung; `anteilCent` ist der auf sie entfallende Teil). -/
def teilentgelt1162a (anteilCent : Nat) (wertGanzOderZumGroesstenTeilEingebuesst : Wertung) : Teilentgelt :=
  match wertGanzOderZumGroesstenTeilEingebuesst with
  | .ja => .entfaellt
  | .nein => .betrag anteilCent
  | .offen => .offen

/-- **Befund (§ 1162a Satz 1 und 2):** Einen Wiedereintritt kann nur der Dienstgeber beim Austritt ohne wichtigen Grund verlangen; bei verschuldeter Entlassung bleibt nur der Schadenersatz. -/
theorem wiedereintritt_nur_beim_austritt (a : Aufloesung) :
    Ersatz.wiedereintrittNebstSchadenersatz ∈ waehlbar1162a a ↔ a = .austrittOhneWichtigenGrund := by
  cases a <;> decide

/-- **Befund (§ 1162a Satz 2):** Bei verschuldeter Entlassung ist der Schadenersatz wegen Nichterfüllung die einzige Möglichkeit; bei anderer Auflösung gibt § 1162a nichts. -/
theorem entlassung_nur_schadenersatz :
    waehlbar1162a .entlassungWegenVerschuldens = [.schadenersatzWegenNichterfuellung] ∧ waehlbar1162a .andere = [] := by
  decide

/-- **Befund (§ 1162a Satz 3):** Hat die Leistung ihren Wert ganz oder zum größten Teil eingebüßt, entfällt der Teil; sonst steht er in voller Höhe zu. -/
theorem bewirkte_leistung_wert_eingebuesst (c : Nat) :
    teilentgelt1162a c .ja = .entfaellt ∧ teilentgelt1162a c .nein = .betrag c := ⟨rfl, rfl⟩

/-- **Befund (§ 1162a Satz 3):** Steht die Einbuße nicht fest, bleibt das Ergebnis offen. -/
theorem bewirkte_leistung_offen (c : Nat) : teilentgelt1162a c .offen = .offen := rfl

/-! ## Kündigungsentschädigung (§ 1162b) -/

/-- § 1162b Satz 2: Der Zeitraum übersteigt drei Monate, wenn sein Ende nach dem Tag liegt, der drei Monate nach dem Beginn (dem Tag der vorzeitigen Beendigung) fällt. -/
def uebersteigtDreiMonate (beginn ende : Datum) : Bool := Datum.lt (Datum.plusMonate beginn 3) ende

/-- Ergebnis der Kündigungsentschädigung: Betrag, der sofort ohne Abzug gefordert werden kann, und Betrag, der unter Anrechnung (schon abgezogen) geschuldet wird. -/
structure Entschaedigung where
  /-- Sofort und ohne Abzug zu fordernder Betrag in Cent. -/
  sofortOhneAbzugCent : Nat
  /-- Betrag nach Anrechnung in Cent. -/
  nachAnrechnungCent : Nat
  deriving DecidableEq, Repr

/-- Lesart A zu § 1162b Satz 2: Nur wenn der gesamte Zeitraum drei Monate nicht übersteigt, ist das ganze Entgelt ohne Abzug sofort zu fordern; sonst gilt für alles die Anrechnung. -/
def entschaedigungA (zeitraumUebersteigtDreiMonate : Bool) (entgeltErsteDreiMonateCent entgeltRestCent anrechnungCent : Nat) : Entschaedigung :=
  if zeitraumUebersteigtDreiMonate then ⟨0, entgeltErsteDreiMonateCent + entgeltRestCent - anrechnungCent⟩
  else ⟨entgeltErsteDreiMonateCent + entgeltRestCent, 0⟩

/-- Lesart B zu § 1162b Satz 2: Das Entgelt für die ersten drei Monate ist stets ohne Abzug sofort zu fordern; für den Rest gilt die Anrechnung. -/
def entschaedigungB (entgeltErsteDreiMonateCent entgeltRestCent anrechnungCent : Nat) : Entschaedigung :=
  ⟨entgeltErsteDreiMonateCent, entgeltRestCent - anrechnungCent⟩

/-- **Befund (§ 1162b Satz 2, Grenze):** Beginn 31. 1. 2027: Ende am 30. 4. 2027 übersteigt drei Monate nicht, Ende am 1. 5. 2027 schon; Beginn 1. 12. 2027: 1. 3. 2028 nicht, 2. 3. 2028 schon. -/
theorem drei_monate_grenze :
    uebersteigtDreiMonate ⟨2027, 1, 31⟩ ⟨2027, 4, 30⟩ = false ∧ uebersteigtDreiMonate ⟨2027, 1, 31⟩ ⟨2027, 5, 1⟩ = true ∧
    uebersteigtDreiMonate ⟨2027, 12, 1⟩ ⟨2028, 3, 1⟩ = false ∧ uebersteigtDreiMonate ⟨2027, 12, 1⟩ ⟨2028, 3, 2⟩ = true := by
  decide +kernel

/-- **Lesarten (§ 1162b Satz 2):** Übersteigt der Zeitraum drei Monate nicht (dann ist nichts „Rest“), stimmen beide Lesarten überein. -/
theorem lesarten_stimmen_bis_drei_monate (d3 anr : Nat) :
    entschaedigungA false d3 0 anr = entschaedigungB d3 0 anr := by
  simp [entschaedigungA, entschaedigungB]

/-- **Lesarten (§ 1162b Satz 2):** Bei einem Zeitraum über drei Monate unterscheiden sich die Lesarten: Lesart A gibt nichts sofort ohne Abzug, Lesart B die ersten drei Monate (Beispiel: 3 000 Euro für die ersten drei Monate, 1 000 Euro Rest, 500 Euro Anrechnung). -/
theorem lesarten_weichen_bei_langem_zeitraum :
    entschaedigungA true 300000 100000 50000 = ⟨0, 350000⟩ ∧ entschaedigungB 300000 100000 50000 = ⟨300000, 50000⟩ ∧
    entschaedigungA true 300000 100000 50000 ≠ entschaedigungB 300000 100000 50000 := by
  decide

/-! ## Mitverschulden (§ 1162c) -/

/-- § 1162c (Wortlaut): Anwendbar, wenn beide Teile ein Verschulden an der vorzeitigen Lösung trifft; dann entscheidet der Richter nach freiem Ermessen, ob und in welcher Höhe ein Ersatz gebührt. -/
def anwendbar1162c (verschuldenDienstgeber verschuldenDienstnehmer : Wertung) : Wertung :=
  Wertung.und verschuldenDienstgeber verschuldenDienstnehmer

/-- § 1162c (Rechtsprechung, RS0116864, RS0021719): Anwendbar bei berechtigter vorzeitiger Auflösung, wenn beide Teile ein Verschulden trifft; bei ungerechtfertigter Auflösung nur mit einem zusätzlichen, für den Beendigungsausspruch kausalen schuldhaften Verhalten des anderen Teils. -/
def anwendbar1162cRspr (aufloesungBerechtigt verschuldenBeide zusaetzlichesKausalesVerhalten : Wertung) : Wertung :=
  Wertung.oder (Wertung.und aufloesungBerechtigt verschuldenBeide)
    (Wertung.und (Wertung.nicht aufloesungBerechtigt) zusaetzlichesKausalesVerhalten)

/-- **Lesarten (§ 1162c, Spannung zu RS0116864):** Bei ungerechtfertigter Auflösung, Verschulden beider Teile und ohne zusätzliches kausales Verhalten gibt der Wortlaut ja, die Rechtsprechung nein. -/
theorem lesarten_1162c_weichen_ab :
    anwendbar1162c .ja .ja = .ja ∧ anwendbar1162cRspr .nein .ja .nein = .nein := by
  decide

/-- **Befund (§ 1162c):** Bei berechtigter Auflösung und Verschulden beider Teile ist § 1162c in beiden Lesarten anwendbar. -/
theorem berechtigt_beide_verschulden :
    anwendbar1162c .ja .ja = .ja ∧ anwendbar1162cRspr .ja .ja .nein = .ja := by
  decide

/-- **Befund (§ 1162c, Rechtsprechung):** Ohne Verschulden beider Teile und ohne zusätzliches kausales Verhalten ist § 1162c in keiner Lesart anwendbar, bei berechtigter oder ungerechtfertigter Auflösung. -/
theorem ohne_verschulden_nicht_anwendbar :
    anwendbar1162c .nein .ja = .nein ∧ anwendbar1162cRspr .ja .nein .nein = .nein ∧ anwendbar1162cRspr .nein .nein .nein = .nein := by
  decide

/-! ## Ausschlussfrist (§ 1162d) -/

/-- Lesart A zu § 1162d: Der Tag, an dem der Anspruch erhoben werden konnte, ist das Ereignis; die Frist von sechs Monaten endet an dem Tag, der nach Zahl diesem Tag entspricht (§ 902 Abs 2). -/
def fristendeA (anspruchTag : Datum) : Datum := Datum.plusMonate anspruchTag 6

/-- Lesart B zu § 1162d: Das Ereignis ist der „Ablauf des Tages“, also der Beginn des Folgetags. -/
def fristendeB (anspruchTag : Datum) : Datum := Datum.plusMonate (Datum.folgetag anspruchTag) 6

/-- § 1162d ABGB (und § 34 AngG, `AngG.Aufloesung19.rechtzeitig34`): Ist die Klage am `klage` rechtzeitig, wenn die sechs Monate am Tag `ereignis` begonnen haben
    (Lesart A; für Lesart B übergibt man den Folgetag)? Fällt der letzte Tag auf einen freien Tag, gilt der nächste Werktag (RS0029697, Fristengesetz), für den
    Karfreitag bleibt das offen; die Hemmung im Frühjahr 2020 wird nach beiden Zählweisen gerechnet. `none`: Daten vor 2000. -/
def rechtzeitig1162d (ereignis klage : Datum) : Option Wertung :=
  if ereignis.jahr < 2000 then none
  else
    let k := argKalender .offen
    let p := Grundlagen.HemmungFruehjahr2020.endenMonate k ereignis (·.plusMonate 6)
    let test := fun e : Datum => (Regel.zivilrecht.ende k e.toTag).rechtzeitig klage.toTag
    some (Grundlagen.HemmungFruehjahr2020.beideEnden p test)

/-- **Befund (§ 1162d, Grenze):** Konnte der Anspruch am 15. 3. 2027 erhoben werden, ist die Klage am 15. 9. rechtzeitig, am 16. 9. nicht. Fällt das Ende auf
    einen Samstag (4. 3. 2027, rechnerisch 4. 9.), ist die Klage am Montag, 6. 9., noch rechtzeitig. -/
theorem frist_grenzen :
    rechtzeitig1162d ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = some .ja ∧
    rechtzeitig1162d ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .nein ∧
    rechtzeitig1162d ⟨2027, 3, 4⟩ ⟨2027, 9, 6⟩ = some .ja ∧
    rechtzeitig1162d ⟨2027, 3, 4⟩ ⟨2027, 9, 7⟩ = some .nein ∧
    rechtzeitig1162d ⟨1999, 3, 15⟩ ⟨1999, 9, 15⟩ = none ∧
    rechtzeitig1162d ⟨2000, 1, 14⟩ ⟨2000, 7, 14⟩ = some .ja ∧
    rechtzeitig1162d ⟨2026, 9, 26⟩ ⟨2027, 3, 29⟩ = some .offen := by
  decide +kernel

/-- **Lesarten (§ 1162d, Wortlautfrage):** Am Monatsende unterscheiden sich die Lesarten um einen Tag: Konnte der Anspruch am 31. 8. 2027 erhoben werden, endet die Frist nach Lesart A am 28. 2. 2028, nach Lesart B am 1. 3. 2028 (Schaltjahr 2028: 29. 2.); am 15. 3. 2027 enden beide am 15. bzw. 16. 9. 2027. -/
theorem lesarten_fristbeginn :
    fristendeA ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ ∧ fristendeB ⟨2027, 8, 31⟩ = ⟨2028, 3, 1⟩ ∧
    fristendeA ⟨2027, 3, 15⟩ = ⟨2027, 9, 15⟩ ∧ fristendeB ⟨2027, 3, 15⟩ = ⟨2027, 9, 16⟩ := by
  decide +kernel

end AustrianLawLean.ABGB.DienstvertragAufloesung

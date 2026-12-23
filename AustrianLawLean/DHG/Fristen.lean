import AustrianLawLean.DHG.Haftung
import AustrianLawLean.ABGB.VerjaehrungHemmung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstnehmerhaftung: Erlöschen nach sechs Monaten, Aufrechnung (§§ 6, 7 DHG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Dienstnehmerhaftpflichtgesetz (Gesetzesnummer 10008209), Art. I § 6 (`NOR12095209`) und § 7
(`NOR12095210`); ABGB § 902 (`NOR12018626`) und § 903 (`NOR12018627`). Eine kundgemachte künftige Fassung gibt es nicht (Abfrage von § 2 mit `--datum 2027-06-01`; gleiche Dokumentnummern für § 6 und § 7 in der
Liste des Gesetzes).

Zitate:
* **§ 6 DHG:** „Auf einem minderen Grad des Versehens beruhende Schadenersatz- oder Rückgriffsansprüche zwischen Dienstgeber und Dienstnehmer (§ 2 Abs. 1, § 3 Abs. 2 bis 4, § 4 Abs. 2 und 4) erlöschen, wenn sie nicht
  binnen sechs Monaten nach Ablauf des Tages, an dem sie erhoben werden können, gerichtlich geltend gemacht werden.“
* **§ 7 Abs 1 DHG:** „Während des aufrechten Bestandes des Dienstverhältnisses ist eine Aufrechnung von Ansprüchen gegen den Dienstnehmer nach diesem Bundesgesetz nur zulässig, wenn der Dienstnehmer nicht innerhalb von 14 Tagen
  ab Zugehen der Aufrechnungserklärung dieser widerspricht.“
* **§ 7 Abs 2 DHG:** „Abs. 1 gilt nicht für eine Aufrechnung auf Grund eines rechtskräftigen Urteils.“
* **§ 902 Abs 1 ABGB:** „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis
  fällt, von dem der Fristenlauf beginnt.“ **Abs 2:** „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses
  entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“
* **§ 903 ABGB:** „Ein Recht, dessen Erwerbung an einen bestimmten Tag gebunden ist, wird mit dem Anfang dieses Tages erworben. Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses treten erst
  mit dem Ablauf des letzten Tages der Frist ein. Fällt der für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle, vorbehaltlich gegenteiliger
  Vereinbarung, der nächstfolgende Werktag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 6 DHG (`NOR12095209`) steht unverändert seit dem 24. April 1965. Auf Schadensfälle, die vor dem Inkrafttreten des Gesetzes eingetreten sind, sind die bisherigen Bestimmungen anzuwenden (Art II Abs 1, BGBl. Nr. 80/1965); die Funktionen dieses Moduls setzen einen späteren Schadensfall voraus. Art II der Novelle 1983 (BGBl. Nr. 169/1983)
betrifft nur die §§ 2 bis 4.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DHG §6" --gericht Justiz --text` (am 23. Dezember 2026 alle 26 Treffer) und `"DHG §7"` (die ersten neun). Aus dem Wortlaut der Rechtssätze:
* **OGH RS0055092** (Norm DHG § 6): »Mit der Präklusivfrist des § 6 DHG soll das im Arbeitsleben wünschenswerte Ziel erreicht werden, daß über das allfällige Bestehen oder Nichtbestehen von Ansprüchen möglichst rasch Klarheit geschaffen wird.« Und: »Das Erlöschen des Anspruches nach Ablauf der Ausschlußfrist hat daher zur Folge, daß dieser Anspruch nach diesem Zeitpunkt auch nicht mehr im Wege der Aufrechnung geltend gemacht werden kann.«
* **OGH RS0055081** (Norm DHG § 6): »Die Ausschlußfrist des § 6 DHG beginnt erst dann, wenn der Schade wirklich entsteht oder doch mit Sicherheit voraussehbar ist.« **OGH RS0055119** (Norm DHG § 6): »Die Sechsmonatsfrist beginnt
  auch zu laufen, wenn Schädiger und Schaden, nicht aber dessen Höhe bekannt sind.«
* **OGH RS0055011** (Norm DHG § 6): »Die zu § 1489 ABGB entwickelten Grundsätze, daß die Möglichkeit der Schadensermittlung genüge und für den Beginn der Verjährungsfrist nicht entscheidend sei, ob sich der Anspruchsberechtigte subjektiv in
  einem Irrtum befunden habe, sondern ob ihm objektiv alle für das Entstehen des Anspruches maßgebenden Tatbestände bekannt gewesen seien, sowie, daß für den Beginn der Verjährung genüge, wenn der Verletzte solche Umstände kenne, die ihm
  ermöglichen, den Verletzer in zumutbarer Weise ohne besondere Mühe festzustellen, sind auch auf den Beginn der Frist des § 6 DHG anzuwenden.«
* **OGH RS0038121** (Norm DHG § 3; DHG § 4; DHG § 6): »Der Rückgriffsanspruch entsteht erst nach Ersatzleistung des Dienstgebers an den Dritten. Solange der Dienstgeber dem Dritten den Schaden nicht ersetzt hat, steht ihm ein
  Rückgriffsanspruch gegen den Dienstnehmer daher nicht zu. Daraus folgt, daß die im § 6 DHG festgelegte Frist von sechs Monaten nicht vor diesem Zeitpunkt zu laufen beginnt.«
* **OGH RS0034575** (Norm ABGB § 1497; DHG § 2; DHG § 6): »Ein bloß deklaratives Anerkenntnis unterbricht entsprechend den Umständen - ebenso wie ein konstitutives - den Lauf der Fallfrist des § 6 DHG im Sinne des § 1497 ABGB; die Anwendung
  des richterlichen Mäßigungsrechtes im Sinne des § 2 DHG wird dadurch aber nicht ausgeschlossen.«
* **OGH RS0054892** (Norm DHG § 3; DHG § 6; 4 Ob 2/80, 25. 3. 1980; ECLI:AT:OGH0002:1980:RS0054892; RIS-Dokumentnummer JJR_19800325_OGH0002_0040OB00002_8000000_004): »Die Frist des § 6 DHG zur Geltendmachung eines Vergütungsanspruches gemäß § 3 DHG wird durch den aufrechten Bestand des Dienstverhältnisses nicht gehemmt.« Der Rechtssatz nennt weder Abs 2 noch Abs 3 von § 3 und den Grad des Versehens nicht; ein Entscheidungstext zu 4 Ob 2/80 ist im RIS nicht abrufbar.
* **OGH RS0055087** (Norm DHG § 6): »Die Frist des § 6 DHG als Ausschlußfrist verlängerbar (hier im Hinblick auf Vergleichsverhandlungen während des Fristenlaufes).«
* **OGH 4 Ob 2/75** (8. 4. 1975, SZ 48/39, ECLI:AT:OGH0002:1975:0040OB00002.75.0408.000; Volltext gelesen): Ein Dienstgeber (Baumeister) klagte den Dienstnehmer; behauptet war die Abrede, bis zum Abschluss eines Vergleichs nicht zu klagen. Der OGH hält sie als Verlängerung »bis zu einem zwar nicht nach dem Kalender festgelegten, aber durch den Fortgang der Vergleichsverhandlungen bestimmten Endzeitpunkt« für möglich und hat zur Klärung aufgehoben. Zu § 5 DHG: »Daß eine solche Vereinbarung hinsichtlich der Frist des § 6 DHG schlechthin unzulässig wäre, kann dem Gesetz nicht entnommen werden; das Gegenteil ist vielmehr aus der Anordnung des § 5 DHG zu erschließen«. Nach dem Scheitern der Verhandlungen ist nach der Entscheidung »innerhalb angemessener Frist Klage zu erheben« (`ausgangBisVergleich`). Dazu **RS0034479**: »Anders als Verjährungsfristen (§ 1502 ABGB), können Ausschluß - (Präklusivfristen) - Fristen durch Parteienvereinbarung grundsätzlich auch verlängert werden.«
* **OGH RS0032716** (Norm DHG § 2; DHG § 5; DHG § 6): »Die Bestimmungen des § 5 DHG stehen der Gültigkeit eines Vergleiches oder eines konstitutiven Anerkenntnisses, mit dem nach Schadenseintritt ein Betrag versprochen wird, der über dem durch eine richtige Mäßigung (§ 2 DHG) gemilderten liegt, grundsätzlich nicht entgegen. Die Bestimmung des § 6 DHG soll die Vertragsteile keineswegs zwingen, das Gericht anzurufen, und einer gütlichen Einigung nicht im Wege stehen.«
* **OGH RS0034629** (Norm DHG § 6): »Ein Anerkenntnis oder ein Vergleich unterbricht die Fallfrist des § 6 DHG gemäß dem § 1497 ABGB (so schon Arb 9702 mit weiteren Hinweisen).«
* **OGH RS0055172** (Norm DHG § 7): »Es bedarf eines ausdrücklichen Widerspruches gegen eine Aufrechnungserklärung des Dienstgebers während des Bestandes des Dienstverhältnisses, um eine Aufrechnung von Ansprüchen nach dem DHG gegen den
  Dienstnehmer zu verhindern.« **OGH RS0055187** (Norm DHG § 7): »Nach Beendigung des Dienstverhältnisses ist eine Aufrechnung - abgesehen von sonstigen Hindernissen (zB § 293 Abs 3 EO) - zulässig.«
* **OGH RS0116554** (Norm DHG § 7 Abs 1): »§7 DHG eröffnet dem Dienstnehmer die Möglichkeit, durch Widerspruch zu erreichen, dass der Dienstgeber seine (behaupteten) Schadenersatzansprüche einklagen muss.«
* **OGH RS0055178** (Norm DHG § 7): »§ 7 DHG ist auf den Zeitpunkt der Aufrechnungserklärung und nicht auf deren Folgen, also auch nicht darauf abgestellt, daß die Aufrechnung auf den Zeitpunkt zurückwirkt, zu dem sich Forderung und Gegenforderung
  aufrecht gegenüberstanden.«

Kein Praxisfall: Die Rechtssätze zu §§ 6 und 7 nennen keine Zahlen, die eine Rechnung tragen.

## Materialien

Gelesen an den gescannten Originalen auf parlament.gv.at (abgerufen am 23. Dezember 2026). Materialien sind Auslegungsbehelf, keine Rechtsprechung.
* **RV 631 BlgNR X. GP (1965), Entwurfstext:** § 3 Abs 3 ist schon die Vergütung für den ‚durch eine entschuldbare Fehlleistung zugefügten Schaden‘; § 6 lautet im Entwurf ‚Ansprüche aus den §§ 2 bis 4 müssen bei sonstigem Ausschluß binnen sechs Monaten […] gerichtlich geltend gemacht werden.‘
* **AB 653 BlgNR X. GP (1965), Zu § 6 lit a:** ‚Durch diese Bestimmung sollen alle jene Ansprüche erfaßt werden, die in den §§ 2 bis 4 der Regierungsvorlage geregelt sind.‘ Um die Absicht deutlicher auszudrücken (der Bericht erörtert dabei den unmittelbaren Ersatzanspruch des Dienstgebers nach § 2), setzt der Ausschuss die heutigen Worte mit der Klammer ‚(§ 2 Abs. 1, § 3 Abs. 2 bis 4, § 4 Abs. 2 und 4)‘ ein; § 3 Abs 2 bis 4 blieb dabei unverändert. Die entschuldbare Fehlleistung nennt der Bericht an dieser Stelle nicht mit Namen.
* **AB 653, Zu § 6 lit c:** ‚Hingegen kann auf die Ausschlußfrist während ihres Laufes nach dem Grundsatz der Vertragsfreiheit verzichtet und ihre Verlängerung von den Parteien vereinbart werden‘.
* **AB 653, Zu § 6 lit d:** zum konstitutiven Anerkenntnis, siehe „Spannungen“.
* **RV 1280 BlgNR XV. GP (1982), Zu Art. I Z 3 und 4:** Die Ausdehnung der Mäßigung auf grobe Fahrlässigkeit ändert § 6 bewusst nicht; es erscheine sachlich gerechtfertigt, ‚Ansprüche, die sich auf ein grobes Verschulden gründen, nicht ebenfalls schon nach Ablauf der verhältnismäßig kurzen Frist von sechs Monaten erlöschen zu lassen.‘ Der Ausschussbericht (AB 1423 BlgNR XV. GP) ändert an § 6 nichts.

## Spannungen

### Ein konstitutives Anerkenntnis unterbricht nach dem OGH die Frist des § 6, nach dem Ausschussbericht erfasst sie die Forderung nicht mehr
**Art:** Materialien

**Wortlaut:** § 6 DHG „erlöschen, wenn sie nicht binnen sechs Monaten nach Ablauf des Tages, an dem sie erhoben werden können, gerichtlich geltend gemacht werden“ (`NOR12095209`); zum Anerkenntnis sagt er nichts.

**Rechtsprechung:** OGH RS0034575: »Ein bloß deklaratives Anerkenntnis unterbricht entsprechend den Umständen - ebenso wie ein konstitutives - den Lauf der Fallfrist des § 6 DHG im Sinne des § 1497 ABGB; die Anwendung des richterlichen Mäßigungsrechtes im Sinne des § 2 DHG wird dadurch aber nicht ausgeschlossen.«

**Materialien:** AB 653 BlgNR X. GP, Zu § 6 lit d: Beim konstitutiven Anerkenntnisvertrag, der ‚eine neue selbständige Verpflichtung schafft‘, ‚erfaßt die Präklusivfrist die solcherart veränderte Forderung nicht mehr.‘

**Modell:** folgt dem OGH (in 4 Ob 45/85 lag nur ein deklaratives Anerkenntnis vor; die Worte zum konstitutiven sind dort nebenbei gesagt, nicht tragend); `ausgang` unterscheidet die beiden Arten des Anerkenntnisses nicht und lässt nach jedem rechtzeitigen Anerkenntnis eine neue sechsmonatige Frist laufen; die volle neue Frist ist eine Lesart (der Rechtssatz sagt »entsprechend den Umständen«). Das Beispiel `beispiel_anerkenntnis_neue_frist_endet` zeigt, was das Modell dann ergibt; nach dem Ausschussbericht erfasst die Frist die konstitutiv anerkannte Forderung nicht.

## Annahmen (Lesart)

* **Fristende:** § 6 spricht von „sechs Monaten nach Ablauf des Tages, an dem sie erhoben werden können“. Das Modell setzt den Tag, an dem der Anspruch erhoben werden kann (`erhebbarAb`), als Ereignis im Sinn des § 902 Abs 2 ABGB: Das Ende fällt auf den Tag
  des sechsten Monats, der dem Tag des Ereignisses entspricht, fehlt er, auf den letzten Tag des Monats (`fristende`). § 902 ABGB gilt nach seinem Wortlaut für jede „durch Vertrag oder Gesetz bestimmte Frist“. Ob das Ereignis der Tag selbst oder der folgende Tag ist
  („nach Ablauf des Tages“), ist nicht entschieden; das Modell nimmt den Tag selbst, der Unterschied beträgt höchstens einen Tag.
* **Verschiebung:** Für Verjährungsfristen verschiebt die Rechtsprechung ein auf einen Sonntag oder Feiertag fallendes Ende nach § 903 Satz 3 ABGB (siehe `ABGB.VerjaehrungHemmung.endeMitFeiertag`, RS0017550 dort). Für die Fallfrist des § 6 ist das Analogie; `rechtzeitigMitFeiertag` rechnet so,
  `rechtzeitigWortlaut` ohne; die Klage wird für die Verschiebung als Handlung am Fristende behandelt. Der Samstag gilt nach dem bloßen Wortlaut des § 903 Satz 3 nicht als freier Tag; nach Art 5 des Fristenübereinkommens (Voreinstellung des Zivilrechts, `Grundlagen/Fristende.lean`, `ABGB.VerjaehrungHemmung.endeZivil`) verschiebt auch ein Ende am Samstag auf den Montag, das rechnet dieses Modul (noch) nicht. Der Kalender (Beispiel `AVG.Fristen.kalender2026`, nur 2026 und 2027) ist Parameter.
* **Beginn:** Für den Schadenersatzanspruch nach § 2: der spätere Tag aus Schadenseintritt und objektiver Kenntnis von Schaden und Schädiger (RS0055081, RS0055119, RS0055011); für Vergütung und Rückgriff nach §§ 3 und 4: nicht vor der Ersatzleistung an den Dritten (RS0038121), und nicht
  vor der Kenntnis (RS0055011, Analogie). `erhebbarAb` bildet das ab.
* **Entschuldbare Fehlleistung:** § 6 spricht von Ansprüchen, die auf einem minderen Grad des Versehens beruhen, nennt in der Klammer aber ausdrücklich „§ 3 Abs. 2 bis 4“, also auch Abs 3 (Vergütung des Dienstnehmers bei entschuldbarer Fehlleistung). Das Modell lässt die Frist darum auch für diesen Fall laufen (`unterliegtFrist`). Dafür sprechen die Klammer, die der Ausschuss selbst eingefügt hat, als § 3 Abs 3 schon die Vergütung bei entschuldbarer Fehlleistung war, und der Zweck, den er nennt (Ansprüche aus den §§ 2 bis 4; AB 653, siehe oben; Issue #135). Dagegen spricht, dass dieselbe Fassung mit den Worten vom minderen Grad des Versehens beginnt. Eine Entscheidung, die ausdrücklich die Vergütung nach Abs 3 betrifft, wurde nicht gefunden (RIS-Judikatur zu DHG § 3 und § 6, Volltext ‚entschuldbare Fehlleistung‘; RS0054892, OGH 4 Ob 2/80, nennt nur den »Vergütungsanspruches gemäß § 3 DHG«; 4 Ob 3/73 und 4 Ob 156/80 betreffen den Rückgriff des Dienstgebers). Schadenersatz und Rückgriff des Dienstgebers gibt es bei entschuldbarer Fehlleistung ohnehin nicht (§ 2 Abs 3, § 4 Abs 3).
* **Verlängerung:** Die Parteien können die Frist während ihres Laufes verlängern (RS0055087; AB 653 Zu § 6 lit c). `ausgangVerlaengert` nimmt den Lauf vom Tag nach der Erhebbarkeit (§ 6: „nach Ablauf des Tages“) bis zum Fristende an; ein vereinbartes Ende an einem freien Tag verschiebt sich wie das gesetzliche (Analogie, § 903 Satz 3 ABGB). Eine Vereinbarung vor Beginn des Laufes und ein „neues Ende“ vor dem gesetzlichen regeln die Quellen nicht: Hängt das Ergebnis davon ab, ob sie wirkt, ist es `none`, sonst steht es fest. Eine Vereinbarung nach Ablauf ändert nichts, weil der Anspruch dann erloschen ist (RS0055092). Modelliert ist nur **eine** Vereinbarung: „Ablauf“ heißt Ablauf des gesetzlichen Endes, eine zweite Verlängerung der schon verlängerten Frist kann das Modell nicht abbilden. § 5 DHG steht einer Verlängerung nicht entgegen, auch nicht einer zu Lasten des Dienstnehmers (4 Ob 2/75: § 5 betrifft nur die Rechte aus den §§ 2 bis 4, nicht die Frist des § 6); Art II Abs 2 spricht wortgleich von den Rechten aus den §§ 2 bis 4 (Schluss des Modells, die Entscheidung nennt ihn nicht). Die Richtung des Anspruchs ist darum keine Eingabe. Wie im ganzen Modul gelten Daten ab 2000 (`Datum.toTag`).
* **Anerkenntnis:** Ein Anerkenntnis unterbricht den Lauf der Frist (RS0034575 im Sinn des § 1497 ABGB): Ein Anerkenntnis binnen der Frist lässt eine neue sechsmonatige Frist ab dem Anerkenntnis beginnen; ein Anerkenntnis nach Fristablauf ändert nichts. Ein Anerkenntnis vor der Erhebbarkeit verkürzt die Frist nicht (es ist noch keine Frist zu unterbrechen).

## Befunde

* Die Frist gilt für den minderen Grad des Versehens und (Lesart, durch AB 653 gestützt, siehe oben) für die Vergütung nach § 3 Abs 3 bei entschuldbarer Fehlleistung; bei grobem Versehen und Vorsatz gilt sie nicht, dort sind die allgemeinen Verjährungsfristen maßgebend (`ausgang_grob_und_vorsatz_ohne_paragraph6`, `beispiel_entschuldbar_frist`).
* Eine Klage am letzten Tag ist rechtzeitig, eine Klage einen Tag später nicht (`beispiel_frist`); ein Fristende an einem Sonntag verschiebt sich auf den Montag, wenn man § 903 Satz 3 ABGB analog anwendet (`beispiel_sonntag`), nach dem bloßen Wortlaut nicht.
* Wer wortlautgetreu rechtzeitig klagt, ist auch bei Verschiebung rechtzeitig, nie umgekehrt (`wortlaut_rechtzeitig_dann_mitFeiertag`, `mitFeiertag_nicht_umgekehrt`).
* Eine während des Laufes vereinbarte Verlängerung schadet dem Anspruchsteller nie (`verlaengerung_schadet_nie`), eine Vereinbarung nach Fristablauf rettet nichts (`verlaengerung_nach_ablauf_wirkungslos`).
* Auch eine Abrede ohne Enddatum (bis zum Vergleich) verlängert (4 Ob 2/75, `ausgangBisVergleich`, `bisVergleich_schadet_nie`); nach dem Scheitern entscheidet, ob die Klage in angemessener Frist kommt.
* Ist der Anspruch erloschen, kann der Dienstgeber auch nicht mehr aufrechnen (`erloschen_keine_aufrechnung`, RS0055092).
* § 7: Die Aufrechnung während des Dienstverhältnisses wird erst nach 14 Tagen ohne Widerspruch zulässig; ein rechtzeitiger Widerspruch macht sie unzulässig; nach Beendigung des Dienstverhältnisses und bei einem rechtskräftigen Urteil greift § 7 nicht (`aufrechnung_beispiele`).

## Nicht modelliert

* Verjährung nach ABGB bei grobem Versehen und Vorsatz (`ABGB.VerjaehrungSchadenersatz`), die Hemmung und Unterbrechung im Einzelnen (nur ein Anerkenntnis; ein Vergleich, RS0034629, steht ihm gleich und ist nicht eigens modelliert), der Verzicht auf die Frist (AB 653 Zu § 6 lit c), das Zusammentreffen von Verlängerung und Anerkenntnis, Fristen, die vor einem Gericht nach der ZPO laufen (Klagseinbringung, Zustellung).
* Sonstige Hindernisse der Aufrechnung (§ 293 Abs 3 EO, Existenzminimum), der „rechtliche Zusammenhang“ von Forderung und Gegenforderung (Normen EO § 293 und ZPO § 391; RS0003908 und RS0003888: nicht schon wegen des Dienstverhältnisses allein), die Rückwirkung der Aufrechnung (RS0055178).
* Die COVID-19-Sonderregeln zu Fristen des Jahres 2020.
* Die Länge der Frist in anderen Fassungen; Fristen im Rechtsmittelverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 DHG (Sechsmonatsfrist, Aufrechnung und Widerspruch), mit § 902 und § 903 ABGB, OGH RS0034575, RS0055187, RS0055092 | `ausgang_grob_und_vorsatz_ohne_paragraph6`, `wortlaut_rechtzeitig_dann_mitFeiertag`, `erloschen_keine_aufrechnung`, `widerspruch_rechtzeitig_unzulaessig`, `verlaengerung_nach_ablauf_wirkungslos`, `bisVergleich_schadet_nie`, `erloschen_nie_zulaessig`, `urteil_oder_ende_nicht_beschraenkt`

namespace AustrianLawLean.DHG.Fristen

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender plusMonate tagNr kalender2026)
open AustrianLawLean.DHG.Haftung (Grad)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.VerjaehrungHemmung (endeMitFeiertag)

/-- Welcher Anspruch nach dem DHG gemeint ist (für den Beginn der Frist). -/
inductive Anspruchsart where
  /-- Schadenersatzanspruch des Dienstgebers (§ 2 Abs 1). -/
  | schadenersatz
  /-- Vergütungsanspruch des Dienstnehmers (§ 3 Abs 2 bis 4). -/
  | verguetung
  /-- Rückgriffsanspruch des Dienstgebers (§ 4 Abs 2 und 4). -/
  | rueckgriff
  deriving DecidableEq, Repr

/-- § 6 DHG, RS0055081, RS0055119, RS0055011, RS0038121: Der Tag, an dem der Anspruch erhoben werden kann: beim Schadenersatz der spätere Tag aus Schadenseintritt und objektiver Kenntnis von Schaden und Schädiger (nicht der Höhe),
    bei Vergütung und Rückgriff der spätere Tag aus Ersatzleistung an den Dritten und Kenntnis. -/
def erhebbarAb (art : Anspruchsart) (schadenEingetreten kenntnis ersatzleistung : Tag) : Tag :=
  match art with
  | .schadenersatz => max schadenEingetreten kenntnis
  | .verguetung => max ersatzleistung kenntnis
  | .rueckgriff => max ersatzleistung kenntnis

/-- § 6 DHG in Verbindung mit § 902 Abs 2 ABGB: Das Ende der sechsmonatigen Frist, wenn der Anspruch am Tag erhebbar erhoben werden kann (derselbe Tag im sechsten Monat danach, sonst der letzte Tag des Monats). -/
def fristende (erhebbar : Datum) : Tag := (plusMonate erhebbar 6).toTag

/-- § 6 DHG: Eine Klage am Tag `klage` ist rechtzeitig nach dem bloßen Wortlaut (ohne Verschiebung). -/
def rechtzeitigWortlaut (erhebbar : Datum) (klage : Tag) : Bool := decide (klage ≤ fristende erhebbar)

/-- § 6 DHG, § 903 Satz 3 ABGB analog: Eine Klage ist rechtzeitig, wenn sie bis zum Fristende eingebracht wurde, das bei einem Sonntag oder Feiertag auf den nächsten Werktag verschoben wird (Kalender `k`). -/
def rechtzeitigMitFeiertag (k : Kalender) (erhebbar : Datum) (klage : Tag) : Bool :=
  decide (klage ≤ endeMitFeiertag k (fristende erhebbar))

/-- Ob die Frist des § 6 überhaupt gilt: für einen Anspruch, der auf einem minderen Grad des Versehens beruht, und (Lesart) für die Vergütung bei entschuldbarer Fehlleistung, die § 6 mit „§ 3 Abs. 2 bis 4“ ausdrücklich nennt;
    nicht bei grobem Versehen und Vorsatz. -/
def unterliegtFrist (g : Grad) : Bool := g == .mindererGrad || g == .entschuldbareFehlleistung

/-- Ausgang der Prüfung nach § 6. -/
inductive Ausgang where
  /-- Der Anspruch ist erloschen (nicht rechtzeitig gerichtlich geltend gemacht). -/
  | erloschen
  /-- Der Anspruch besteht nach § 6 weiter (rechtzeitig geltend gemacht oder die Frist läuft noch). -/
  | bestehtNachParagraph6
  /-- § 6 gilt nicht (grobes Versehen, Vorsatz); es gelten andere Fristen. -/
  | keinParagraph6
  deriving DecidableEq, Repr

/-- § 6 DHG: Ob der Anspruch am Tag `heute` erloschen ist, wenn nach Kalender `k` und dem Tag der Erhebbarkeit erhebbar nicht gerichtlich geltend gemacht wurde (`klage := none`) oder am Tag `klage` geklagt wurde. Ein Anerkenntnis
    am Tag anerkenntnis binnen der Frist (RS0034575) lässt eine neue sechsmonatige Frist ab dem Anerkenntnis beginnen; verkürzt wird die Frist dadurch nie. -/
def ausgang (k : Kalender) (g : Grad) (erhebbar : Datum) (anerkenntnis : Option Datum) (klage : Option Tag) (heute : Tag) : Ausgang :=
  if !unterliegtFrist g then .keinParagraph6
  else
    let ende0 := endeMitFeiertag k (fristende erhebbar)
    let ende :=
      match anerkenntnis with
      | some a => if a.toTag ≤ ende0 then max ende0 (endeMitFeiertag k (fristende a)) else ende0
      | none => ende0
    match klage with
    | some t => if t ≤ ende then .bestehtNachParagraph6 else .erloschen
    | none => if heute ≤ ende then .bestehtNachParagraph6 else .erloschen

/-! ### Sätze zu § 6 -/

/-- Befund (§ 6): Bei grobem Versehen und bei Vorsatz ist der Ausgang immer `keinParagraph6`: die Frist des § 6 gilt dort nicht. (Definitionssatz, ausgewiesen: wertet `unterliegtFrist` aus, die Aussage steckt im Wortlaut „minderen Grad des Versehens“.) -/
theorem ausgang_grob_und_vorsatz_ohne_paragraph6 (k : Kalender) (g : Grad) (e : Datum) (a : Option Datum) (kl : Option Tag) (h : Tag)
    (hg : g = .groberGrad ∨ g = .vorsatz) : ausgang k g e a kl h = .keinParagraph6 := by
  rcases hg with rfl | rfl <;> simp [ausgang, unterliegtFrist]

/-- Befund (§ 6, § 903 Satz 3 ABGB): Wer nach dem bloßen Wortlaut rechtzeitig klagt, ist auch mit der Verschiebung rechtzeitig. -/
theorem wortlaut_rechtzeitig_dann_mitFeiertag (k : Kalender) (e : Datum) (klage : Tag) (h : rechtzeitigWortlaut e klage = true) :
    rechtzeitigMitFeiertag k e klage = true := by
  have h1 : klage ≤ fristende e := of_decide_eq_true h
  have h2 : fristende e ≤ endeMitFeiertag k (fristende e) :=
    AustrianLawLean.ABGB.VerjaehrungHemmung.endeMitFeiertag_nie_frueher k (fristende e)
  exact decide_eq_true (Nat.le_trans h1 h2)

/-- Befund: Die Verschiebung kann eine Klage retten, die nach dem Wortlaut verspätet wäre: Die Umkehrung des vorigen Satzes gilt nicht (Gegenbeispiel in `beispiel_sonntag`). -/
theorem mitFeiertag_nicht_umgekehrt :
    ∃ (e : Datum) (klage : Tag), rechtzeitigMitFeiertag kalender2026 e klage = true ∧ rechtzeitigWortlaut e klage = false :=
  ⟨⟨2026, 12, 6⟩, tagNr 2027 6 7, by decide, by decide⟩

/-- Eine Vereinbarung der Parteien, die Frist des § 6 zu verlängern (RS0055087; AB 653 BlgNR X. GP, Zu § 6 lit c). -/
structure Verlaengerung where
  /-- Tag der Vereinbarung. -/
  vereinbartAm : Datum
  /-- Vereinbartes neues Fristende. -/
  bis : Datum

/-- § 6 DHG, RS0055087: Ausgang, wenn die Parteien die Verlängerung `v` vereinbart haben (eine Vereinbarung, ohne Anerkenntnis). Die Richtung des Anspruchs ist keine Eingabe, weil § 5 DHG eine Verlängerung nicht hindert (4 Ob 2/75, siehe Kopf). Eine Vereinbarung nach dem gesetzlichen Ende ändert nichts (RS0055092). Vor Beginn des Laufes vereinbart oder mit
    einem Ende vor dem gesetzlichen regeln die Quellen ihre Wirkung nicht: bis zum früheren der beiden Enden `bestehtNachParagraph6`, nach dem späteren `erloschen`, dazwischen `none`. -/
def ausgangVerlaengert (k : Kalender) (g : Grad) (erhebbar : Datum) (v : Verlaengerung) (klage : Option Tag) (heute : Tag) : Option Ausgang :=
  if !unterliegtFrist g then some .keinParagraph6
  else
    let ende0 := endeMitFeiertag k (fristende erhebbar)
    let neu := endeMitFeiertag k v.bis.toTag
    if ende0 < v.vereinbartAm.toTag then some (ausgang k g erhebbar none klage heute)
    else if v.vereinbartAm.toTag ≤ erhebbar.toTag ∨ neu < ende0 then
      (if klage.getD heute ≤ min ende0 neu then some .bestehtNachParagraph6
       else if max ende0 neu < klage.getD heute then some .erloschen else none)
    else some (if klage.getD heute ≤ neu then .bestehtNachParagraph6 else .erloschen)

/-- § 6 DHG, OGH 4 Ob 2/75: Ausgang, wenn die Parteien am Tag `vereinbartAm` vereinbart haben, bis zum Abschluss eines Vergleichs nicht zu klagen (Verlängerung ohne Enddatum). `gescheitertAm`: Tag, an dem die Vergleichsverhandlungen gescheitert sind, `none`, solange sie laufen. `klageInAngemessenerFrist`: ob die Klage (ohne Klage: die Zeit bis `heute`) noch innerhalb angemessener Frist nach dem Scheitern liegt; das ist eine Wertung des Gerichts. Bis zum gesetzlichen Ende bleibt der Anspruch jedenfalls bestehen, eine Vereinbarung nach diesem Ende ändert nichts. Vor Beginn des Laufes vereinbart ist die Wirkung darüber hinaus nicht geregelt. -/
def ausgangBisVergleich (k : Kalender) (g : Grad) (erhebbar vereinbartAm : Datum) (gescheitertAm : Option Datum) (klage : Option Tag) (heute : Tag)
    (klageInAngemessenerFrist : Wertung := .offen) : Option Ausgang :=
  if !unterliegtFrist g then some .keinParagraph6
  else
    let ende0 := endeMitFeiertag k (fristende erhebbar)
    if ende0 < vereinbartAm.toTag then some (ausgang k g erhebbar none klage heute)
    else if klage.getD heute ≤ ende0 then some .bestehtNachParagraph6
    else if vereinbartAm.toTag ≤ erhebbar.toTag then none
    else match gescheitertAm with
      | none => some .bestehtNachParagraph6
      | some s =>
        if klage.getD heute ≤ s.toTag then some .bestehtNachParagraph6
        else match klageInAngemessenerFrist with
          | .ja => some .bestehtNachParagraph6
          | .nein => some .erloschen
          | .offen => none

/-- Befund (RS0055087): Was ohne Vereinbarung nach § 6 noch besteht, besteht auch mit der Abrede bis zum Vergleich. -/
theorem bisVergleich_schadet_nie (k : Kalender) (g : Grad) (e am : Datum) (s : Option Datum) (kl : Option Tag) (h : Tag) (w : Wertung)
    (h0 : ausgang k g e none kl h = .bestehtNachParagraph6) :
    ausgangBisVergleich k g e am s kl h w = some .bestehtNachParagraph6 := by
  by_cases hg : unterliegtFrist g = true
  · have hle : kl.getD h ≤ endeMitFeiertag k (fristende e) := by
      cases kl <;> simp [ausgang, hg] at h0 <;> exact h0
    simp only [ausgangBisVergleich, hg, Bool.not_true, Bool.false_eq_true, ite_false]
    split
    · rw [h0]
    · rfl
  · simp [ausgang, hg] at h0

/-- Beispiele (4 Ob 2/75): Erhebbar am 15. Jänner 2027, gesetzliches Ende 15. Juli 2027, Abrede am 1. Juli. Laufen die Verhandlungen, ist eine Klage am 1. Oktober rechtzeitig. Scheitern sie am 1. September, ist eine Klage an diesem Tag
    rechtzeitig; am 15. September hängt es an der angemessenen Frist (ohne Antwort dazu nicht entschieden). Eine Abrede erst am 16. Juli kommt zu spät, eine am 15. Jänner (vor Beginn des Laufes) ist über den 15. Juli hinaus nicht geregelt. -/
theorem beispiel_bis_vergleich :
    let e : Datum := ⟨2027, 1, 15⟩
    let aus := fun (am : Datum) (s : Option Datum) (k : Datum) (w : Wertung) =>
      ausgangBisVergleich kalender2026 .mindererGrad e am s (some k.toTag) (tagNr 2027 12 1) w
    aus ⟨2027, 7, 1⟩ none ⟨2027, 10, 1⟩ .offen = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ .nein = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2027, 9, 15⟩ .offen = none ∧
    aus ⟨2027, 7, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2027, 9, 15⟩ .ja = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 1⟩ (some ⟨2027, 9, 1⟩) ⟨2027, 9, 15⟩ .nein = some .erloschen ∧
    aus ⟨2027, 7, 1⟩ (some ⟨2027, 7, 2⟩) ⟨2027, 7, 15⟩ .nein = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 15⟩ none ⟨2027, 7, 16⟩ .offen = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 16⟩ none ⟨2027, 7, 16⟩ .ja = some .erloschen ∧
    aus ⟨2027, 1, 15⟩ none ⟨2027, 7, 15⟩ .offen = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 1, 15⟩ none ⟨2027, 7, 16⟩ .ja = none ∧
    ausgangBisVergleich kalender2026 .mindererGrad e ⟨2027, 7, 1⟩ (some ⟨2027, 9, 1⟩) (some (tagNr 2027 9 15)) (tagNr 2027 12 1) = none ∧
    ausgangBisVergleich kalender2026 .groberGrad e ⟨2027, 7, 1⟩ none none (tagNr 2027 12 1) = some .keinParagraph6 := by
  decide

example : ausgangBisVergleich kalender2026 .mindererGrad ⟨2027, 1, 15⟩ ⟨2027, 7, 1⟩ (some ⟨2027, 9, 1⟩) (some (tagNr 2027 7 15)) (tagNr 2027 12 1) .nein
    = some .bestehtNachParagraph6 :=
  bisVergleich_schadet_nie _ _ _ _ _ _ _ _ (by decide)

/-- Befund (§ 6, RS0055092): Eine erst nach Fristablauf getroffene Vereinbarung ändert das Ergebnis nicht. -/
theorem verlaengerung_nach_ablauf_wirkungslos (k : Kalender) (g : Grad) (e : Datum) (v : Verlaengerung) (kl : Option Tag) (h : Tag)
    (hv : endeMitFeiertag k (fristende e) < v.vereinbartAm.toTag) : ausgangVerlaengert k g e v kl h = some (ausgang k g e none kl h) := by
  cases g <;> simp [ausgangVerlaengert, unterliegtFrist, ausgang, hv]

/-- Befund (RS0055087): Was ohne Vereinbarung nach § 6 noch besteht, besteht auch mit einer Verlängerung weiter, soweit die Quellen den Fall regeln (`r` ist das Ergebnis mit Vereinbarung). -/
theorem verlaengerung_schadet_nie (k : Kalender) (g : Grad) (e : Datum) (v : Verlaengerung) (kl : Option Tag) (h : Tag) (r : Ausgang)
    (h0 : ausgang k g e none kl h = .bestehtNachParagraph6) (hr : ausgangVerlaengert k g e v kl h = some r) : r = .bestehtNachParagraph6 := by
  by_cases hg : unterliegtFrist g = true
  · have hle : kl.getD h ≤ endeMitFeiertag k (fristende e) := by
      cases kl <;> simp [ausgang, hg] at h0 <;> exact h0
    simp only [ausgangVerlaengert, hg, Bool.not_true, Bool.false_eq_true, ite_false] at hr
    split at hr
    · rw [h0] at hr; exact (Option.some.inj hr).symm
    · split at hr
      · split at hr
        · exact (Option.some.inj hr).symm
        · split at hr
          · rename_i _ h2; exact absurd h2 (Nat.not_lt.mpr (Nat.le_trans hle (Nat.le_max_left _ _)))
          · cases hr
      · rename_i _ hn
        have : kl.getD h ≤ endeMitFeiertag k v.bis.toTag := Nat.le_trans hle (Nat.le_of_not_lt (fun hlt => hn (Or.inr hlt)))
        rw [ite_eq_left this] at hr; exact (Option.some.inj hr).symm
  · simp [ausgang, hg] at h0

/-- Beispiele: Erhebbar am 15. Jänner 2027, gesetzliches Ende 15. Juli 2027. Vereinbarung bis 30. September: am 1. Juli, am 16. Jänner (erster Tag des Laufes) oder am 15. Juli (letzter Tag) getroffen, ist die Klage am 30. September rechtzeitig; am 1. Oktober nicht.
    Am 16. Juli vereinbart: erloschen. Vor Beginn vereinbart oder „bis 30. Juni“: Klage am 1. März rechtzeitig, am 1. Oktober zu spät, dazwischen (1. September bzw. 1. Juli) nicht geregelt. -/
theorem beispiel_verlaengerung :
    let e : Datum := ⟨2027, 1, 15⟩
    let aus := fun (am bis k : Datum) => ausgangVerlaengert kalender2026 .mindererGrad e ⟨am, bis⟩ (some k.toTag) (tagNr 2027 12 1)
    aus ⟨2027, 7, 1⟩ ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 1, 16⟩ ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 1, 15⟩ ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ = none ∧
    aus ⟨2027, 7, 15⟩ ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 15⟩ ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ = some .erloschen ∧
    aus ⟨2027, 7, 16⟩ ⟨2027, 9, 30⟩ ⟨2027, 9, 30⟩ = some .erloschen ∧
    aus ⟨2027, 1, 14⟩ ⟨2027, 9, 30⟩ ⟨2027, 3, 1⟩ = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 1, 14⟩ ⟨2027, 9, 30⟩ ⟨2027, 9, 1⟩ = none ∧
    aus ⟨2027, 1, 14⟩ ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ = some .erloschen ∧
    aus ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 6, 30⟩ = some .bestehtNachParagraph6 ∧
    aus ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = none ∧
    aus ⟨2027, 7, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 7, 16⟩ = some .erloschen ∧
    ausgangVerlaengert kalender2026 .groberGrad e ⟨⟨2027, 7, 1⟩, ⟨2027, 9, 30⟩⟩ none (tagNr 2027 12 1) = some .keinParagraph6 := by
  decide

/-- Beispiel (§ 1497 ABGB): Ein Anerkenntnis am 1. Jänner 2027, vor der Erhebbarkeit am 15. Jänner, verkürzt die Frist nicht: Am 10. Juli besteht der Anspruch noch. -/
theorem beispiel_anerkenntnis_vor_erhebbarkeit :
    ausgang kalender2026 .mindererGrad ⟨2027, 1, 15⟩ (some ⟨2027, 1, 1⟩) none (tagNr 2027 7 10) = .bestehtNachParagraph6 := by
  decide

/-- Beispiel zu den beiden Sätzen: die Vereinbarung nach Ablauf (16. Juli) lässt das gesetzliche Ergebnis stehen; die rechtzeitige Klage am 15. Juli bleibt es auch mit Verlängerung. -/
example :
    ausgangVerlaengert kalender2026 .mindererGrad ⟨2027, 1, 15⟩ ⟨⟨2027, 7, 16⟩, ⟨2027, 9, 30⟩⟩ none (tagNr 2027 9 1)
      = some (ausgang kalender2026 .mindererGrad ⟨2027, 1, 15⟩ none none (tagNr 2027 9 1)) :=
  verlaengerung_nach_ablauf_wirkungslos _ _ _ _ _ _ (by decide)

example : Ausgang.bestehtNachParagraph6 = .bestehtNachParagraph6 :=
  verlaengerung_schadet_nie kalender2026 .mindererGrad ⟨2027, 1, 15⟩ ⟨⟨2027, 7, 1⟩, ⟨2027, 9, 30⟩⟩ (some (tagNr 2027 7 15)) (tagNr 2027 12 1) _
    (by decide) (by decide)

/-- Lesart des OGH (RS0034575) am Beispiel: Nach einem Anerkenntnis am 1. Juni 2027 läuft die neue Frist bis 1. Dezember 2027; am 2. Dezember ist der Anspruch im Modell erloschen. Nach AB 653 Zu § 6 lit d erfasst die Frist eine
    konstitutiv anerkannte Forderung nicht mehr (siehe „Spannungen“). -/
theorem beispiel_anerkenntnis_neue_frist_endet :
    ausgang kalender2026 .mindererGrad ⟨2027, 1, 15⟩ (some ⟨2027, 6, 1⟩) none (tagNr 2027 12 2) = .erloschen := by
  decide

/-- Befund (RS0055092): Ist der Anspruch nach § 6 erloschen, ist er nicht mehr aufrechenbar. -/
inductive Aufrechenbar where
  | ja
  | nein
  deriving DecidableEq, Repr

/-- RS0055092: Ein erloschener Anspruch ist nach Fristablauf nicht mehr im Wege der Aufrechnung geltend zu machen. -/
def aufrechenbarNachParagraph6 (a : Ausgang) : Aufrechenbar :=
  match a with
  | .erloschen => .nein
  | _ => .ja

/-- Befund (RS0055092): Erloschen heißt nicht aufrechenbar. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem erloschen_keine_aufrechnung : aufrechenbarNachParagraph6 .erloschen = .nein := rfl

/-- Beispiele: Der Anspruch ist am 15. Jänner 2027 (Freitag) erhebbar, minderer Grad; Fristende 15. Juli 2027 (Donnerstag). Klage am 15. Juli: besteht; am 16. Juli: erloschen; ohne Klage am 20. Juli: erloschen, am 15. Juli: besteht.
    Grober Grad: § 6 gilt nicht. Ein Anerkenntnis am 1. Juni 2027 (binnen der Frist) lässt eine neue Frist bis 1. Dezember 2027 laufen; ein Anerkenntnis am 16. Juli (nach Fristablauf) ändert nichts. -/
theorem beispiel_frist :
    let e : Datum := ⟨2027, 1, 15⟩
    fristende e = tagNr 2027 7 15 ∧
    ausgang kalender2026 .mindererGrad e none (some (tagNr 2027 7 15)) (tagNr 2027 7 20) = .bestehtNachParagraph6 ∧
    ausgang kalender2026 .mindererGrad e none (some (tagNr 2027 7 16)) (tagNr 2027 7 20) = .erloschen ∧
    ausgang kalender2026 .mindererGrad e none none (tagNr 2027 7 20) = .erloschen ∧
    ausgang kalender2026 .mindererGrad e none none (tagNr 2027 7 15) = .bestehtNachParagraph6 ∧
    ausgang kalender2026 .groberGrad e none none (tagNr 2027 7 20) = .keinParagraph6 ∧
    ausgang kalender2026 .mindererGrad e (some ⟨2027, 6, 1⟩) none (tagNr 2027 12 1) = .bestehtNachParagraph6 ∧
    ausgang kalender2026 .mindererGrad e (some ⟨2027, 7, 16⟩) none (tagNr 2027 12 1) = .erloschen := by
  decide

/-- Beispiel (Lesart zu § 3 Abs 3): Die Vergütung des Dienstnehmers bei entschuldbarer Fehlleistung ist am 15. Jänner 2027 erhebbar; die Frist läuft bis 15. Juli 2027: ohne Klage am 15. Juli besteht der Anspruch, am 16. Juli ist er erloschen. -/
theorem beispiel_entschuldbar_frist :
    ausgang kalender2026 .entschuldbareFehlleistung ⟨2027, 1, 15⟩ none none (tagNr 2027 7 15) = .bestehtNachParagraph6 ∧
    ausgang kalender2026 .entschuldbareFehlleistung ⟨2027, 1, 15⟩ none none (tagNr 2027 7 16) = .erloschen := by
  decide

/-- Beispiel (Klemmregel und Verschiebung): Der Anspruch ist am 31. August 2026 erhebbar; sechs Monate später gibt es den 31. Februar nicht, das Ende ist der 28. Februar 2027 (Sonntag). Wortlaut: Klage am 1. März 2027 (Montag) verspätet;
    mit Verschiebung nach § 903 Satz 3 ABGB analog: Fristende Montag 1. März 2027, die Klage ist rechtzeitig. -/
theorem beispiel_sonntag :
    let e : Datum := ⟨2026, 8, 31⟩
    fristende e = tagNr 2027 2 28 ∧ rechtzeitigWortlaut e (tagNr 2027 3 1) = false ∧ rechtzeitigMitFeiertag kalender2026 e (tagNr 2027 3 1) = true ∧
    rechtzeitigMitFeiertag kalender2026 e (tagNr 2027 3 2) = false := by
  decide

/-- Beispiel (Beginn): Schadenersatz: Schaden am 1. Juni, Kenntnis am 10. Juni: Beginn am 10. Juni. Rückgriff: Der Dritte wurde am 20. Juni bezahlt, Kenntnis am 5. Juni: Beginn am 20. Juni. -/
theorem beispiel_beginn :
    erhebbarAb .schadenersatz (tagNr 2026 6 1) (tagNr 2026 6 10) (tagNr 2026 6 20) = tagNr 2026 6 10 ∧
    erhebbarAb .rueckgriff (tagNr 2026 6 1) (tagNr 2026 6 5) (tagNr 2026 6 20) = tagNr 2026 6 20 ∧
    erhebbarAb .verguetung (tagNr 2026 6 1) (tagNr 2026 6 25) (tagNr 2026 6 20) = tagNr 2026 6 25 := by
  decide

/-! ## § 7: Aufrechnung -/

/-- Ob eine Aufrechnung des Dienstgebers mit einem Anspruch nach dem DHG zulässig ist (§ 7). -/
inductive Aufrechnung where
  /-- § 7 beschränkt nicht (Dienstverhältnis beendet, RS0055187, oder Aufrechnung auf Grund eines rechtskräftigen Urteils, Abs 2); sonstige Hindernisse bleiben. -/
  | nichtDurchParagraph7Beschraenkt
  /-- Zulässig: Der Dienstnehmer hat nicht innerhalb von 14 Tagen widersprochen. -/
  | zulaessig
  /-- Unzulässig: Der Dienstnehmer hat rechtzeitig widersprochen. -/
  | unzulaessigWegenWiderspruch
  /-- Noch offen: Die 14 Tage laufen noch, ein Widerspruch liegt nicht vor. -/
  | frist14TageLaeuft
  /-- Der Anspruch ist nach § 6 erloschen (RS0055092). -/
  | anspruchErloschen
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2 DHG in Verbindung mit § 902 Abs 1 und § 903 Satz 3 ABGB: Das Ende der 14 Tage ist der Zugangstag plus 14 (der Tag des Zugehens zählt nicht mit), verschoben nach § 903 Satz 3 ABGB, weil der Widerspruch
    eine Erklärung ist. -/
def widerspruchsende (k : Kalender) (zugang : Tag) : Tag := endeMitFeiertag k (zugang + 14)

/-- § 7 DHG: Die Zulässigkeit der Aufrechnung, wenn die Aufrechnungserklärung am Tag `zugang` zugegangen ist, der Dienstnehmer am Tag `widerspruch` widersprochen hat (oder nicht) und heute `heute` ist. -/
def aufrechnung (k : Kalender) (anspruchErloschen dienstverhaeltnisAufrecht rechtskraeftigesUrteil : Bool) (zugang : Tag) (widerspruch : Option Tag) (heute : Tag) : Aufrechnung :=
  if anspruchErloschen then .anspruchErloschen
  else if !dienstverhaeltnisAufrecht || rechtskraeftigesUrteil then .nichtDurchParagraph7Beschraenkt
  else
    match widerspruch with
    | some w => if w ≤ widerspruchsende k zugang then .unzulaessigWegenWiderspruch else
        (if widerspruchsende k zugang < heute then .zulaessig else .frist14TageLaeuft)
    | none => if widerspruchsende k zugang < heute then .zulaessig else .frist14TageLaeuft

/-- Befund (§ 7 Abs 1): Ein rechtzeitiger Widerspruch macht die Aufrechnung während des Dienstverhältnisses (ohne rechtskräftiges Urteil) unzulässig, unabhängig vom Heute. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem widerspruch_rechtzeitig_unzulaessig (k : Kalender) (z w h : Tag) (hw : w ≤ widerspruchsende k z) :
    aufrechnung k false true false z (some w) h = .unzulaessigWegenWiderspruch := by
  simp [aufrechnung, hw]

/-- Befund (RS0055092): Ist der Anspruch erloschen, ist die Aufrechnung nie zulässig, was immer der Dienstnehmer tut. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem erloschen_nie_zulaessig (k : Kalender) (d u : Bool) (z : Tag) (w : Option Tag) (h : Tag) :
    aufrechnung k true d u z w h = .anspruchErloschen := by
  simp [aufrechnung]

/-- Befund (§ 7 Abs 2, RS0055187): Bei rechtskräftigem Urteil oder nach Beendigung des Dienstverhältnisses beschränkt § 7 nicht (wenn der Anspruch nicht erloschen ist). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem urteil_oder_ende_nicht_beschraenkt (k : Kalender) (d u : Bool) (z : Tag) (w : Option Tag) (h : Tag) (hd : d = false ∨ u = true) :
    aufrechnung k false d u z w h = .nichtDurchParagraph7Beschraenkt := by
  rcases hd with hd | hu
  · simp [aufrechnung, hd]
  · simp [aufrechnung, hu]

/-- Beispiele: Zugang der Aufrechnungserklärung am Montag, 4. Jänner 2027 (Feiertag 6. Jänner dazwischen); die 14 Tage enden am Montag, 18. Jänner 2027. Ohne Widerspruch ist die Aufrechnung ab 19. Jänner zulässig, am 18. Jänner läuft die Frist noch;
    ein Widerspruch am 18. Jänner (Frist) macht sie unzulässig, einer am 19. nicht (dann ist sie zulässig, wenn heute der 20. ist); ein Zugang am Samstag, 2. Jänner 2027 hat das Ende am 16. Jänner (Samstag): der Samstag gilt nach dem Wortlaut des § 903 Satz 3 nicht als Feiertag, die Frist endet am Samstag (nach Art 5 des Fristenübereinkommens rückte sie auf Montag, 18. Jänner). -/
theorem aufrechnung_beispiele :
    widerspruchsende kalender2026 (tagNr 2027 1 4) = tagNr 2027 1 18 ∧
    aufrechnung kalender2026 false true false (tagNr 2027 1 4) none (tagNr 2027 1 19) = .zulaessig ∧
    aufrechnung kalender2026 false true false (tagNr 2027 1 4) none (tagNr 2027 1 18) = .frist14TageLaeuft ∧
    aufrechnung kalender2026 false true false (tagNr 2027 1 4) (some (tagNr 2027 1 18)) (tagNr 2027 1 20) = .unzulaessigWegenWiderspruch ∧
    aufrechnung kalender2026 false true false (tagNr 2027 1 4) (some (tagNr 2027 1 19)) (tagNr 2027 1 20) = .zulaessig ∧
    aufrechnung kalender2026 false false false (tagNr 2027 1 4) none (tagNr 2027 1 5) = .nichtDurchParagraph7Beschraenkt ∧
    aufrechnung kalender2026 false true true (tagNr 2027 1 4) none (tagNr 2027 1 5) = .nichtDurchParagraph7Beschraenkt ∧
    aufrechnung kalender2026 true true false (tagNr 2027 1 4) none (tagNr 2027 1 19) = .anspruchErloschen ∧
    widerspruchsende kalender2026 (tagNr 2027 1 2) = tagNr 2027 1 16 := by
  decide

end AustrianLawLean.DHG.Fristen

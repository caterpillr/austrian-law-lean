# Fristen im Alltag: Wie lange haben Sie Zeit?

Ein Strafzettel, ein Bescheid, ein Fehlkauf, ein Erbfall: Fast immer läuft eine Frist. Die Tabellen zeigen die wichtigsten, wann sie
beginnen, was an freien Tagen gilt und was passiert, wenn Sie zu spät sind. Sie nennen den Regelfall; im Einzelfall kann Ihr Bescheid, Ihr
Vertrag oder ein Sondergesetz etwas anderes vorsehen.

<div class="warnung">
<b>Inoffiziell, keine Rechtsauskunft.</b> Stand 25. Dezember 2026. Verbindlich ist nur der kundgemachte Text.
</div>

In der Spalte „Freie Tage“ heißt „nächster Werktag“: Endet die Frist an einem Samstag, Sonntag oder Feiertag, endet sie erst am nächsten
Werktag. Ob der 24. Dezember dazu zählt, ist verschieden. Mehr unter [Freie Tage und Post](#freie-tage-und-post).

## Behörde und Steuer

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Beschwerde gegen einen Bescheid an das Verwaltungsgericht | 4 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung | [§ 7 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235305/NOR40235305.html) · [Modell](AustrianLawLean/VwGVG/Beschwerde.lean) |
| Einspruch gegen eine Strafverfügung | 2 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Die Strafe wird vollstreckt; Wiedereinsetzung | [§ 49 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40205647/NOR40205647.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Anonymverfügung bezahlen | 4 Wochen | Datum der Ausfertigung | nächster Werktag, auch nach dem 24.12. | Sie wird gegenstandslos, die Behörde ermittelt weiter | [§ 49a VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280810/NOR40280810.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Organstrafverfügung mit Erlagschein bezahlen | 2 Wochen | Aushändigung | nächster Werktag, auch nach dem 24.12. | Gilt als verweigert, es folgt eine Anzeige | [§ 50 VStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280811/NOR40280811.html) · [Modell](AustrianLawLean/VStG/Strafverfahren.lean) |
| Vorstellung gegen einen Mandatsbescheid | 2 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung | [§ 57 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40280800/NOR40280800.html) · [Modell](AustrianLawLean/AVG/Erlassung.lean) |
| Vorlageantrag gegen eine Beschwerdevorentscheidung | 2 Wochen | Zustellung | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung | [§ 15 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235309/NOR40235309.html) · [Modell](AustrianLawLean/VwGVG/Vorverfahren.lean) |
| Beschwerde gegen einen Bescheid des Finanzamts | 1 Monat | Bekanntgabe | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung (§ 308 BAO) | [§ 245 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145084/NOR40145084.html) · [Modell](AustrianLawLean/BAO/Beschwerde.lean) |
| Vorlageantrag an das Bundesfinanzgericht | 1 Monat | Bekanntgabe | nächster Werktag, auch nach dem 24.12. | Wiedereinsetzung (§ 308 BAO) | [§ 264 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40189978/NOR40189978.html) · [Modell](AustrianLawLean/BAO/Beschwerde.lean) |
| Arbeitnehmerveranlagung beantragen | 5 Jahre | Ende des Veranlagungsjahres | nicht erfasst | Der Antrag ist verspätet | [§ 41 EStG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40274881/NOR40274881.html) · [Modell](AustrianLawLean/EStG/Veranlagung.lean) |

**Wiedereinsetzung** heißt: Sie bekommen noch eine Chance, wenn ein unvorhergesehenes oder unabwendbares Ereignis Sie gehindert hat und Sie
höchstens ein geringes Versehen trifft. Der Antrag ist befristet: zwei Wochen nach dem Ende des Hindernisses bei Behörden und
Verwaltungsgerichten ([§ 71 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254634/NOR40254634.html),
[§ 33 VwGVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40235311/NOR40235311.html)), drei Monate beim Finanzamt
([§ 308 BAO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40145137/NOR40145137.html)).

**Beispiel:** Eine Strafverfügung wird Ihnen am Donnerstag, 10. Dezember 2026, zugestellt. Die zwei Wochen enden rechnerisch am
24. Dezember; der Einspruch ist noch bis Montag, 28. Dezember 2026, rechtzeitig, am 29. Dezember nicht mehr.

## Gericht (Zivilprozess)

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Einspruch gegen einen Zahlungsbefehl | 4 Wochen | Zustellung | nächster Werktag, der 24.12. zählt | Der Zahlungsbefehl kann vollstreckt werden; Wiedereinsetzung | [§ 248 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030230/NOR40030230.html) · [Modell](AustrianLawLean/ZPO/Notfristen464.lean) |
| Klagebeantwortung | 4 Wochen | Zustellung | nächster Werktag, der 24.12. zählt | Versäumungsurteil auf Antrag der Gegenseite | [§ 230 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030213/NOR40030213.html) · [Modell](AustrianLawLean/ZPO/Klage226.lean) |
| Berufung gegen ein Urteil | 4 Wochen | Zustellung des Urteils | nächster Werktag; ruht im Sommer und über Weihnachten | Das Urteil wird rechtskräftig; Wiedereinsetzung | [§ 464 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039811/NOR12039811.html) · [Modell](AustrianLawLean/ZPO/Notfristen464.lean) |
| Rekurs gegen einen Beschluss (Regelfall) | 14 Tage | Zustellung | nächster Werktag; ruht im Sommer und über Weihnachten | Wiedereinsetzung | [§ 521 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105052/NOR40105052.html) · [Modell](AustrianLawLean/ZPO/Rekursverfahren521.lean) |
| Wiedereinsetzung beantragen | 14 Tage | Wegfall des Hindernisses | nächster Werktag, der 24.12. zählt | Es bleibt bei der Säumnis | [§ 148 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020281/NOR12020281.html) · [Modell](AustrianLawLean/ZPO/VersaeumungWiedereinsetzung.lean) |

* **Urteil in Ihrer Anwesenheit verkündet:** Waren beide Parteien dabei, muss die Berufung zuerst angemeldet werden: sofort oder binnen
  14 Tagen ab Zustellung der Protokollsabschrift ([§ 461 Abs 2 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124567/NOR40124567.html)).
* **Ruhen der Frist:** Von 15. Juli bis 17. August und von 24. Dezember bis 6. Jänner läuft die Frist für Berufung und Rekurs nicht
  ([§ 222 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40124564/NOR40124564.html); davon gibt es Ausnahmen).
* Manche Rekurse haben vier Wochen statt 14 Tage; das steht in [§ 521 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40105052/NOR40105052.html).
* Haben Sie die Klage nicht beantwortet und ein Versäumungsurteil bekommen, gibt es je nach Fall einen Widerspruch binnen 14 Tagen
  ([§ 397a ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40030256/NOR40030256.html)).

**Beispiel:** Ein Urteil wird Ihnen am Donnerstag, 26. November 2026, zugestellt. Die Berufungsfrist ruht vom 24. Dezember bis 6. Jänner und
endet erst am Donnerstag, 7. Jänner 2027.

## Kauf und Vertrag

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Rücktritt beim Online-Kauf und beim Vertrag außerhalb der Geschäftsräume | 14 Tage | Erhalt der Ware | nächster Werktag, der 24.12. zählt | Ohne Belehrung läuft die Frist länger | [§ 11 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162337/NOR40162337.html) · [Modell](AustrianLawLean/FAGG/Ruecktrittsfrist.lean) |
| Rücktritt von einem anderen Haustür- oder Werbefahrtgeschäft | 14 Tage | Urkunde mit Belehrung | nächster Werktag, der 24.12. zählt | Ohne Urkunde läuft die Frist länger | [§ 3 KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204682/NOR40204682.html) · [Modell](AustrianLawLean/KSchG/RuecktrittFristende.lean) |
| Rücktritt vom Verbraucherkredit | 14 Tage | Vertragsschluss, oder später die Unterlagen | nicht erfasst | Ohne Unterlagen läuft die Frist länger | [§ 25 VKrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40278371/NOR40278371.html) · [Modell](AustrianLawLean/VKrG/Verbraucherkredit.lean) |
| Gewährleistung bei einer Ware (Verbraucherkauf) | 2 Jahre + 3 Monate | Übergabe | nächster Werktag, der 24.12. zählt | Rechte verjähren | [§ 10 VGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279639/NOR40279639.html), [§ 28](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237889/NOR40237889.html) · [Modell](AustrianLawLean/VGG/Frist.lean) |
| Gewährleistung bei Haus oder Wohnung | 3 Jahre + 3 Monate | Übergabe | nächster Werktag, der 24.12. zählt | Rechte verjähren | [§ 933 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237220/NOR40237220.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungHemmung.lean) |

* **Gewährleistung:** Die erste Zahl ist die Zeit, in der sich der Mangel zeigen muss, die zweite die Zeit danach für die Klage. Zeigen Sie
  den Mangel rechtzeitig an, können Sie ihn gegen eine noch offene Rechnung später noch einwenden.
* **Rücktritt:** Es genügt, die Erklärung innerhalb der Frist abzusenden. Bei Dienstleistungen beginnt die Frist mit dem Vertragsschluss statt mit
  dem Erhalt einer Ware; beim Haustürgeschäft über eine Ware erst, wenn Sie die Ware haben.
* **Ohne Belehrung** beim Online-Kauf verlängert sich die Rücktrittsfrist um höchstens zwölf Monate
  ([§ 12 FAGG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40162338/NOR40162338.html)).
* **Garantie:** Eine Dauer schreibt das Gesetz nicht vor; es gilt, was in der Garantieerklärung steht
  ([§ 9a KSchG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40237226/NOR40237226.html)).
* **Versicherung:** Vom Vertrag können Sie binnen 14 Tagen zurücktreten, bei Lebensversicherungen binnen 30 Tagen
  ([§ 5c VersVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40279617/NOR40279617.html)).

**Beispiel:** Ihre Online-Bestellung kommt am Freitag, 12. März 2027, an. Die 14 Tage enden am Karfreitag, 26. März; ob das Ende deswegen
auf Dienstag, 30. März, rückt, ist nicht sicher. Senden Sie den Rücktritt bis 26. März ab.

## Wohnen

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Kündigung bei monatlicher Miete: spätestens so lange vor dem Kündigungstermin zustellen | 1 Monat | rückwärts vom Kündigungstermin | rückt nicht | Zu diesem Termin ist es zu spät | [§ 560 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12020706/NOR12020706.html) · [Modell](AustrianLawLean/ZPO/Aufkuendigung560.lean) |
| Einwendungen gegen eine gerichtliche Aufkündigung | 4 Wochen | Zustellung | nächster Werktag, der 24.12. zählt | Die Aufkündigung wird rechtskräftig; Wiedereinsetzung | [§ 562 ZPO](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12039902/NOR12039902.html) · [Modell](AustrianLawLean/ZPO/Aufkuendigung560.lean) |
| Zu hohen Mietzins überprüfen lassen | 3 Jahre | Mietzinsvereinbarung | nächster Werktag, der 24.12. zählt | Die Unwirksamkeit kann nicht mehr geltend gemacht werden | [§ 16 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273694/NOR40273694.html) · [Modell](AustrianLawLean/MRG/Mietzins.lean) |

* **Monatliche Miete:** Die Kündigung zum Monatsende muss einen Monat vorher da sein, wenn nichts anderes vereinbart ist. Ein Samstag oder
  Feiertag verschiebt diesen Tag nicht.
* **Befristete Verträge:** Bei befristeten Mietverhältnissen läuft die Frist für die Mietzinsprüfung frühestens sechs Monate nach Ende oder
  Umwandlung des Vertrags ab. Als Mieterin oder Mieter können Sie nach einem Jahr mit drei Monaten Frist zum Monatsletzten kündigen
  ([§ 29 MRG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273695/NOR40273695.html)); dort steht auch die Mindestdauer einer
  Befristung.
* Diese Regeln des Mietrechtsgesetzes gelten nicht für jede Wohnung.

**Beispiel:** Sie wollen zum 31. Jänner 2027 aufkündigen. Die Aufkündigung muss spätestens am Donnerstag, 31. Dezember 2026, zugestellt sein.

## Arbeit

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Kündigung anfechten | 2 Wochen | Zugang der Kündigung | nächster Werktag, auch nach dem 24.12. | Anfechtung nicht mehr möglich | [§ 105 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40245727/NOR40245727.html) · [Modell](AustrianLawLean/ArbVG/Kuendigungsverfahren.lean) |
| Urlaub verjährt | 2 Jahre | Ende des Urlaubsjahres | nächster Werktag, der 24.12. zählt | Der Urlaub ist verjährt | [§ 4 UrlG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40137145/NOR40137145.html) · [Modell](AustrianLawLean/UrlG/Verjaehrung.lean) |

* **Kündigung anfechten:** Die zwei Wochen gelten, wenn der Betriebsrat geschwiegen oder zugestimmt hat. Hat er widersprochen, gelten andere
  Fristen. In sehr kleinen Betrieben ohne Pflicht zu einem Betriebsrat gibt es diese Anfechtung nicht. Für die Entlassung gilt Ähnliches
  ([§ 106 ArbVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12097081/NOR12097081.html)).
* **Urlaub:** Der im EU-Recht gesicherte Teil verjährt nach der Rechtsprechung nicht, wenn der Arbeitgeber Sie nicht zum Verbrauch
  aufgefordert und auf die Folge hingewiesen hat. Die Verschiebung an freien Tagen ist eine Auslegung.
* **Probezeit:** höchstens ein Monat; in dieser Zeit kann jede Seite jederzeit auflösen
  ([§ 19 AngG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12092388/NOR12092388.html)).
* **Kündigungsfristen:** für Angestellte in [§ 20 AngG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40198599/NOR40198599.html), für
  Arbeiter in [§ 1159 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40273789/NOR40273789.html). Kollektivverträge können Abweichendes
  vorsehen.

**Beispiel:** Ihr Urlaubsjahr endete am 31. Dezember 2024. Am Donnerstag, 31. Dezember 2026, ist der Urlaub noch nicht verjährt, am
4. Jänner 2027 schon.

## Familie und Erbe

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Pflichtteil einklagen | 3 Jahre, höchstens 30 Jahre | Kenntnis | nächster Werktag, der 24.12. zählt | Der Anspruch ist verjährt | [§ 1487a ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173068/NOR40173068.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKurzeFristen.lean) |
| Scheidung wegen Verschuldens | 6 Monate, höchstens 10 Jahre | Kenntnis | nächster Werktag, der 24.12. zählt | Dieser Scheidungsgrund zählt nicht mehr | [§ 57 EheG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40013413/NOR40013413.html) · [Modell](AustrianLawLean/EheG/Scheidung.lean) |
| Vertrag wegen Irrtums anfechten | 3 Jahre | Gesetz nennt keinen Beginn | nächster Werktag, der 24.12. zählt | Das Recht ist verjährt | [§ 1487 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40173066/NOR40173066.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKlage.lean) |

* **Pflichtteil:** Die drei Jahre beginnen frühestens ein Jahr nach dem Tod. Die dreißig Jahre laufen ab dem Tod.
* **Scheidung:** Die sechs Monate laufen nicht, solange die häusliche Gemeinschaft aufgehoben ist. Die zehn Jahre zählen ab dem Eintritt des
  Scheidungsgrundes.
* **Irrtum:** Die drei Jahre gelten nur, wenn die andere Seite nicht arglistig getäuscht hat.
* **Erbantritt:** Eine gesetzliche Frist gibt es so nicht; das Gericht setzt eine Frist von mindestens vier Wochen
  ([§ 157 AußStrG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40204947/NOR40204947.html)).

**Beispiel:** Ein Angehöriger ist am 10. März 2026 gestorben, Sie haben die nötigen Tatsachen bald gewusst. Die drei Jahre für den Pflichtteil
beginnen am 10. März 2027 und enden am 10. März 2030.

## Schaden und Verjährung

| Anlass | Dauer | Ab wann | Freie Tage | Versäumt? | Paragraph und Modell |
|---|---|---|---|---|---|
| Schadenersatz | 3 Jahre, höchstens 30 Jahre | Kenntnis | nächster Werktag, der 24.12. zählt | Der Anspruch ist verjährt | [§ 1489 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019236/NOR12019236.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungSchadenersatz.lean) |
| Rechnungen für Waren und Leistungen eines Betriebs | 3 Jahre | möglicher Rechnungslegung | nächster Werktag, der 24.12. zählt | Der Anspruch ist verjährt | [§ 1486 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40108842/NOR40108842.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKlage.lean) |
| Sonstige Forderungen | 30 Jahre | erste Möglichkeit, das Recht auszuüben | nächster Werktag, der 24.12. zählt | Das Recht ist verjährt | [§ 1478 ABGB](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR12019224/NOR12019224.html) · [Modell](AustrianLawLean/ABGB/VerjaehrungKlage.lean) |

Verjährung heißt: Sie verlieren die Möglichkeit, den Anspruch gegen eine Einrede der anderen Seite durchzusetzen. Eine Klage vor dem
Fristende, die Sie ordentlich weiterbetreiben, wahrt die Frist. Ausnahmen, Hemmungen und Unterbrechungen sind hier nicht dargestellt.

**Beispiel:** Unfall am 3. Dezember 2026, Schaden und Schädiger sind gleich bekannt: Die Klage kann noch am 3. Dezember 2029 eingebracht werden,
am 4. Dezember 2029 nicht mehr.

## Freie Tage und Post

* Der Tag des Ereignisses (etwa die Zustellung) zählt nicht mit: Eine Frist von Wochen endet am selben Wochentag, eine von Monaten am selben
  Datum eines späteren Monats.
* Bei Verwaltungsbehörden zählt der Postweg nicht mit: Es genügt, das Schreiben innerhalb der Frist bei der Post aufzugeben
  ([§ 33 AVG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40254631/NOR40254631.html)). Erklärungen an Vertragspartner müssen dagegen
  innerhalb der Frist ankommen, außer das Gesetz lässt das Absenden genügen, wie beim Rücktritt.
* Liegt ein Schriftstück zur Abholung beim Postamt, gilt es mit dem ersten Tag der Abholfrist als zugestellt. Waren Sie abwesend und konnten
  nicht rechtzeitig davon erfahren, gilt es später als zugestellt
  ([§ 17 ZustG](https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40096031/NOR40096031.html)).
* Der 24. Dezember verschiebt eine Frist bei Behörden und Finanzamt (§ 33 Abs 2 AVG, § 108 Abs 3 BAO), im Zivilprozess und bei Fristen des
  bürgerlichen Rechts nicht. Welche Tage wo Feiertag sind, zeigt die Seite [Feiertage](feiertage.html).

Meldefristen (Wohnsitz, Gewerbe und so weiter) sind hier nicht erfasst.

Weitere durchgerechnete Fälle: [Fristen im Alltag](fragen/fristen-im-alltag.html),
[Verjährungsfristen](fragen/verjaehrungsfristen.html), [Verwaltungsverfahren](fragen/verwaltungsverfahren.html),
[Gewährleistung und Garantie](fragen/gewaehrleistung-und-garantie-beim-konsumentenkauf.html),
[Rücktritt an freien Tagen](fragen/ruecktritt-wenn-die-frist-an-einem-freien-tag-endet.html), [Feiertage](fragen/feiertage.html).

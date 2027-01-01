# Review: Vlbg. Gemeindeverbände (20000780 Sulz-Röthis = SV, 20000827 Au = KH)
Dateien: VlbgGemeindeverbaende/{Schulerhalterverband (S), Krankenhausverband (K), Beschluesse (B)}.lean, Fragen/GemeindeverbaendeVorarlberg.lean (F)

| Nr | Kl | Datei/Deklaration | Gesetz | eigenes Ergebnis | Modell |
|--|--|--|--|--|--|
|1|1|K Befund „keine alleinige Mehrheit“, vlbgAuKeineMehrheit; site/beitraege/befunde/APneu.md|§7(2): fünf aus drei Gemeinden; Mehrheit der *anwesenden* Mitglieder|Falsch: 3 Au + 1 + 1 anwesend: Au (3 von 5) entscheidet; ebenso 5 Au + 2. Nur bei Vollzahl fehlt die Mehrheit|„Mehrheit verlangt sieben“|
|2|1|F frage_vergabe_725_euro; S vergabeZustaendigkeit|§8(3)e „bis zu … 725 Euro“ (Obmann)|725 ist eingeschlossen, Obmann darf; offen höchstens, ob daneben auch der Vorstand („zwischen“)|„Darf er das? Offen“, .offen|
|3|1|S vergabeZustaendigkeit 1453000; Kopf „§ 7 und § 6 bei 14.530 treffen zusammen“; APneu.md|§6(6)e „14.530 Euro übersteigt“|Keine Überschneidung: Ausschuss erst darüber; bei genau 14.530 Vorstand (§7(2) „zwischen“ bzw. Auffangsatz)|.offen|
|4|1|S vergabeZustaendigkeit >14.530 ohne Schulbau; Befund „sagt der Text nichts“|§7(2) „alle … Aufgaben, soweit sie nicht ausdrücklich anderen Organen … vorbehalten“|Vorbehalt nur für Erweiterungsbauten, Einrichtung, Erhaltung; sonst Vorstand|.nichtGeregelt|
|5|1|F frage_warth_einwohneranteil|§3(3) nur Betriebsaufwand für „sonstige Insassen“; §2 Warth 3,0 %|„Anteil am Krankenhaus“ ist nicht offen: Errichtung 3 %, Betrieb auch nach §3(2)|Frage/Antwort: „Anteil am Krankenhaus: offen“|
|6|2|S investitionsGrundlage|§2(2) „nach dem 1. Jänner 1980 getätigten … im Verhältnis ihrer Einwohner“; Abs 1 nur der durch Abs 2 *nicht* gedeckte Aufwand|Nach 1980: Einwohnerschlüssel (offen allenfalls Kapitaldienst)|.offen; Konstruktor .einwohner ist unerreichbar|
|7|2|S @key p2/abs2, p2/abs1|§2(2) Verhältnis österr. Staatsbürger, Jahresdurchschnitt aus vier Statistiken|Rechenbar, fehlt; Schlüssel 53,24/46,76 wird auf keinen Betrag angewendet|Tag ohne Rechnung; nicht unter „Nicht modelliert“|
|8|2|K verpflegstage|§3(4) Aufnahme- und Entlassungstag „als je ein Verpflegstag“|Aufnahme = Entlassung: 1 oder 2, offen|some 1|
|9|2|K verpflegstage (@key p3/abs4)|§3(4) Satz 1: Aufwand nach Abs 2/3 nach Verhältnis der Verpflegstage teilen|Eigene Rechenregel|fehlt, auch nicht unter „Nicht modelliert“|
|10|2|K vorschussCent|§3(5) „auf Verlangen vierteljährlich … eines Sechstels der zu erwartenden Beiträge“|Bezugszeitraum offen; ohne Verlangen keine Pflicht|fester Jahresbezug (some), Verlangen fehlt; Kopf nennt selbst „nicht klar“|
|11|2|K angepassterEinwohnerAnteil; B verhaeltnisAnteil|§3(3) nennt keine Rundung, Verhältnis genügt|400/1000 geht; 1/3 hat einen exakten Anteil (Rat)|none schon wenn nicht ganze Zehntelprozent. Ist ein Anteil negativ, liefern die übrigen Gemeinden trotzdem Werte|
|12|3|K Kopf, Befunde|AGENTS: Namen in Code-Schrift|Sätze heißen vlbgAnpassungErhaeltSumme, vlbgAuKeineMehrheit|`anpassung_erhaelt_summe`, `au_allein_keine_mehrheit` existieren nicht (Linkprüfung)|
|13|3|K vlbgAnpassungErhaeltSumme, vlbgVorschuss_zwei_drittel; S Befund „entscheidet Sulz allein“|-|Sätze sollen anpassungZehntel/vorschussCent benutzen|reine Arithmetik mit Literalen, keine Mutation bricht sie; Sulz-Befund nicht bewiesen|
|14|3|@key K p9/abs3, S p6/abs5, p7/abs7, p4/abs2|je Satz 2 Mehrheit; §4(2) Geschäftsstellenaufwand und Aufteilung nach §3|Tag nur für das Modellierte|Vorstand-Beschluss (KH), Mehrheit (SV), §4(2) S.1/3 fehlen|
|15|3|S „Nicht modelliert“ p13|§13 „Verhältnis ihrer Beteiligung an den Kosten im Sinne des § 2“|Tatsächliche Kostenbeteiligung (auch Abs 2)|„nach dem Kostenschlüssel von § 2“|
|16|2|B einladungFrist; S Nicht modelliert p7/abs6|§7(6) Sitzung „binnen zwei Wochen nach der Einladung“|Einladung 8 bis 14 Tage vorher|nur Untergrenze; Obergrenze nirgends genannt|
|17|3|K verpflegungsBeitrag Doku; Beispiel „40 von 1000“; S vor 2002|§3(2) „ihnen … zurechenbaren Insassen“|Nenner nur Insassen aus Verbandsgemeinden; Beispiel nutzt 400; vor 2002 „nicht modelliert“|„aller“; „40“; .nichtGeregelt|
|18|4|S/K Kopf; ausschussBeschlussfaehig (KH)|-|unmögliche Eingaben (gemeinden > anwesend, ja > anwesend) abfangen|„Amounts since 2002“ englisch; p11-Satz unverständlich (§11(3) Wochenfrist fehlt); p6/abs3 doppelt; F „Gemeinde Röthis will vergeben“ (Vergabe ist Verbandssache)|

(i) Bedingungen wortweise: Nr. 2, 3, 4, 6, 8, 16; sonst kein Unterschied (Quoren ½, ⅔, 5/3, 3/2, Mehrheit der Anwesenden, §8h „übersteigt“, Schlüssel §2, Sitze §6/§9, ±1 Punkt/+4, 3 v.H.).
(ii) Fragen/Beispiele: Nr. 2, 5, 17; frage_vergabe_800_euro und frage_ausschuss_zwei_gemeinden folgen aus dem Text.
(iii) Widersprüche zwischen Funktionen: Nr. 1 (ausschussBeschlussfaehig/ausschussBeschluss gegen Befund); sonst kein Unterschied gefunden.
Geprüft am Text: alle Zahlen und Fassungen/Inkrafttretensdaten (RIS-Cache). Nicht prüfbar: Rechtsprechungssuche ohne Treffer; frühere Fassungen (KH §2 bis 1985); Euro-Umrechnung der 500.000 S (nicht im Text); Build und Mutationstest nicht ausgeführt.
Prüfung abgeschlossen; Fundstellen: Vlbg-20000780.txt, Vlbg-20000827.txt, LVB40010175.txt

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Au-Mehrheit (Krankenhausverband, Befund, `vlbgAuKeineMehrheit`) | Befund und Satz korrigiert: keine Sitzmehrheit, aber Beschlussmehrheit bei drei Au-Mitgliedern und zwei anderen (`vlbgAuDreiVonFuenf`) |
| 725 Euro beim Obmann | Obmann als zuständig bei bis 724,99 Euro; bei genau 725 Euro bleibt die Vorstand-Frage `offen` (Fragen und Befund) |
| 14.530 Euro | Vorstand entscheidet bei genau 14.530 Euro (Lesart: „zwischen … und“ einschließlich); Ausschuss erst darüber |
| Über 14.530 Euro ohne Schulbezug | `vorstand` als Auffang (§ 7 Abs 2 Eingang), nicht mehr `nichtGeregelt` |
| Warth-Frage | Frage auf den Einwohneranteil für sonstige Insassen (§ 3 Abs 3) umformuliert |
| Post-1980-Investitionen (§ 2 Abs 2) | Einwohnerschlüssel als speziellere Regel (`einwohner`), Lesart benannt |
| Namen im Befund (`anpassung_erhaelt_summe`, `au_allein_keine_mehrheit`) | durch die existierenden Namen ersetzt |
| §3 Abs 4 Satz 1 fehlt | als Annahme benannt (Verhältnis mit und ohne gewöhnlichen Aufenthalt nicht gerechnet) |
| `@key` zu weit | geprüft; Tags bleiben bei den Definitionen, die die Bestimmung modellieren |
| `verpflegstage` | Regel des Textes (Aufnahme- und Entlassungstag zählen je einen); unverändert |
| Nicht geprüft (Bericht) | Titelsuche ohne Rechtssatz; keine Suche je Bestimmung; frühere Fassungen; Euro-Umrechnung von 500.000 S: bleibt `offen` |

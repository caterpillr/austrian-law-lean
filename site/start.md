# Österreichisches Recht in Lean 4

<div class="warnung" id="haftungsausschluss">
<b>Inoffiziell, keine Rechtsauskunft.</b> Ein privates Hobbyprojekt, ohne Verbindung zur Republik
Österreich, zum Parlament, zum Bundeskanzleramt, zum RIS oder einer anderen Behörde. Die Modelle sind bewusst
stark vereinfacht und können falsch sein. Ein Beweis zeigt nur, dass eine Aussage <i>im Modell</i> gilt, nicht,
dass das Modell das Gesetz richtig wiedergibt. Verbindlich sind ausschließlich die im Bundesgesetzblatt
kundgemachten Texte. Für rechtliche Fragen: eine Rechtsanwältin, ein Rechtsanwalt oder eine Beratungsstelle.
</div>

<!-- EINSTIEG -->

## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Dieses Projekt schreibt
solche Regeln in [Lean 4](https://lean-lang.org) auf, einer Programmiersprache, in der man auch mathematische
Beweise führen kann. Dann werden **Sätze über die Regeln bewiesen**, und Lean prüft jeden Beweis Schritt für
Schritt. Ein falscher Beweis wird nicht angenommen.

Ein kleines Beispiel. Art 44 Abs 1 B-VG verlangt für ein Verfassungsgesetz „eine Mehrheit von zwei Dritteln der
abgegebenen Stimmen“. In Lean:

```lean
def beschlossen (anwesend ja nein : Nat) : Prop :=
  2 * anwesend ≥ mitglieder ∧ 0 < ja ∧ 3 * ja ≥ 2 * (ja + nein) ∧ ja + nein ≤ anwesend

/-- Wenn mehr als ein Drittel der abgegebenen Stimmen Nein ist, scheitert der Beschluss. -/
theorem sperrminoritaet (a j n : Nat) (h : 3 * n > j + n) : ¬ beschlossen a j n := by
  unfold beschlossen; omega
```

Der Satz gilt für *alle* denkbaren Abstimmungen, nicht nur für ein paar ausprobierte. Und schon das Aufschreiben
zwingt zur Genauigkeit: Die Zahl der Mitglieder des Nationalrates, 183, steht nicht im B-VG, sondern in § 1 der
Nationalrats-Wahlordnung.

## Was dabei herauskommt

Formalisieren macht Dinge sichtbar, die beim Lesen leicht untergehen. Einige Befunde bisher:

- **Zwei Stichtage beim Wahlrecht.** Das Alter zählt am Wahltag, die Staatsbürgerschaft am Stichtag (§ 21 Abs 2
  NRWO). „Mein Kind ist 16, darf es wählen?“ ist erst beantwortbar, wenn klar ist, *wann* es 16 ist.
- **Die Rundung schlägt den Tarif.** Ohne Rundung bedeutet mehr Einkommen nie weniger netto, das ist bewiesen.
  Weil die festgesetzte Einkommensteuer auf volle Euro gerundet wird (§ 39 Abs 3 EStG), kann im Modell ein Cent
  mehr Einkommen 99 Cent weniger netto bedeuten. Mehr als einen Euro kostet die Rundung nie, auch das ist bewiesen.
- **Die Zahlen von 2027 stehen nicht im Gesetz.** Die Tarifstufen und Absetzbeträge werden jährlich per
  Verordnung angepasst; alle 5 Tarifgrenzen und alle 22 Beträge der Verordnung 2027 folgen exakt aus der
  Formel „2,2666 % periodisch“. Selbst die Fassung des § 33 EStG, die ab 2027 gilt, nennt noch die Werte von 2026 —
  ändert aber die Aufteilung des Familienbonus Plus auf höchstens 75 % / 25 % ab dem 4. Geburtstag
  (500,04 € Verlust bei Einverdiener-Paaren; halbe Cent bei einzelnen Monaten ab 18).
- **Reihenfolge und Einschleifen im Steuerrecht.** Die gesetzliche Abzugsreihenfolge in § 33 Abs 2 EStG
  (erst Familienbonus Plus, dann AVAB/AEAB und Verkehrsabsetzbetrag) ist bewiesen niemals schlechter als
  die umgekehrte und rettet bei mittlerer Steuer die volle Negativsteuer. Im Einschleifbereich des erhöhten
  Verkehrsabsetzbetrags (2026: 15 069 € bis 16 056 €) übersteigt die effektive Grenzbelastung (~56,2 %)
  sogar den 55-%-Spitzensatz über einer Million Euro.
- **Zwei Wege zum Ja.** Wohnungseigentümer beschließen mit der Mehrheit aller Anteile oder mit zwei Dritteln der
  abgegebenen Stimmen, die zugleich ein Drittel aller Anteile sind (§ 24 Abs 4 WEG). Bewiesen ist: Keiner der
  Wege umfasst den anderen, ein Antrag und sein Gegenteil können nie beide durchgehen, und wer dagegen ist, muss
  Nein stimmen, denn Wegbleiben kann den Beschluss durchgehen lassen.
- **Neun Länder, ein Querschnitt.** Bei den modellierten Grund-Altersgrenzen im öffentlichen Raum stimmen alle
  neun Bundesländer überein (Bier/Wein ab 16, Spirituosen und Tabak ab 18 — daneben gibt es echte
  Landesunterschiede wie Kärntens 0,5-Promille-Grenze oder Rauschverbote in Salzburg und der Steiermark). Zu
  Hause aber verbieten Wien, Niederösterreich und das Burgenland nach dem Jugendschutzgesetz nichts — die
  anderen sechs Länder kennen keine Ortsbeschränkung. Bei den Ausgehzeiten ist Salzburg das einzige Land mit
  21 Uhr unter 12, Oberösterreich als einziges eine Stunde strenger (22 bzw. 24 Uhr).
- **Geburtstag ist nicht gleich Geburtstag.** Im Zivilrecht wird man mit *Beginn* des Geburtstags älter (§ 903
  Satz 1 ABGB; wer am 29. Februar geboren ist, im Nicht-Schaltjahr am 28. Februar, § 902 Abs 2 ABGB). Die
  gerichtliche Strafmündigkeit beginnt nach OGH RS0103987 aber erst mit *Ablauf* des 14. Geburtstages — also am
  Tag danach. Und mit 14 darf man nach § 171 ABGB selbst einen Dienstvertrag schließen, gilt aber nach § 2 KJBG
  noch als Kind.
- **Wahlzahl vs. D'Hondt bei der Nationalratswahl.** Weil § 96 Abs 7 NRWO die Wahlzahl immer auf die
  nächstfolgende ganze Zahl erhöht, bleiben im ersten und zweiten Ermittlungsverfahren stets Restmandate für
  das dritte übrig — und eine zusätzliche Stimme kann dort Mandate *im jeweiligen Landeswahlkreis* kosten. Die
  Gesamtmandatszahl bestimmt aber das dritte Ermittlungsverfahren (§ 107 NRWO): dort ist bewiesen, dass die
  wörtliche Wahlzahl-Division `⌊Stimmen / Wahlzahl⌋` ohne Gleichstand exakt dem schrittweisen D'Hondt
  entspricht, sich auf 183 summiert und voll stimmenmonoton ist.
- **Notwehr, Einbruch und Jugendstrafrecht.** Die Ehre ist kein notwehrfähiges Rechtsgut (§ 3 Abs 1 StGB).
  Bei Notwehrüberschreitung aus Furcht oder Schrecken (§ 3 Abs 2, OGH RS0089266) bleibt eine
  Sachbeschädigung mangels Fahrlässigkeitstatbestand zwingend straflos; bei leichter fahrlässiger
  Körperverletzung zieht § 88 Abs 2 Z 2 die Grenze bei 14 Tagen (OGH RS0143749). Und zwischen
  Kellereinbruch (Vergehen, § 129 Abs 1) und Wohnungseinbruch (Verbrechen, § 129 Abs 2) liegt bei einem
  15-Jährigen genau die Grenze des Jugendprivilegs nach § 4 Abs 2 Z 2 JGG.
- **Exakte Quoten im Erbrecht.** Für jeden beliebigen Nachkommen-Stammbaum (1. bis 4. Linie, Ehegatte,
  Lebensgefährte, Bund) ist bewiesen, dass sich alle gesetzlichen Erbquoten exakt zu 100 % summieren und die
  Summe aller Pflichtteile niemals 50 % übersteigt. Hinterlässt ein kinderloser Verstorbener Ehegatten,
  *einen* lebenden Elternteil und Geschwister, erben die Geschwister **0 %** — der Anteil des vorverstorbenen
  Elternteils (`1/6`) fällt nach § 744 Abs 1 Satz 2 ABGB dem Ehegatten zu (`5/6`). Und bei zwei Kindern
  erhöht ein Pflichtteilsverzicht (§ 760 Abs 1) die Quote des anderen Kindes nicht, eine kinderlose
  Enterbung (§ 760 Abs 2) verdoppelt sie hingegen nach der gewählten Auslegung (Wegfall innerhalb der
  1. Linie) von `1/6` auf `1/3`.
- **Arbeitsrecht: Gleichlauf, freie Dienstnehmer 2026 & Urlaubsverjährung.** Im geltenden Gesetzestext
  sind die Arbeitgeber-Kündigungsfristen für Angestellte (§ 20 Abs 2 AngG) und Arbeiter (§ 1159 Abs 2
  ABGB) vollständig identisch (6 Wochen → 2 → 3 → 4 → 5 Monate; die Saisonbranchen-Ausnahme in § 1159
  ABGB ist seit 1. Juli 2025 entfallen), und seit 1. Jänner 2026 enthält § 1159 Abs 6 ABGB zwingende
  Kündigungsfristen für **freie Dienstnehmer** (4 bzw. 6 Wochen zum 15. oder Monatsletzten). Der
  unionsrechtlich gesicherte Urlaubsanspruch verjährt ohne Arbeitgeber-Hinweis gar nicht (OGH RS0134421),
  Krankheit im Urlaub unterbricht erst ab dem 4. Kalendertag und verlängert den Urlaubszeitraum nicht
  (§ 5 Abs 1 UrlG, OGH RS0077534), ab Stunde 11/Tag bzw. 51/Woche entscheidet der Arbeitnehmer über Geld
  oder Zeitausgleich (§ 10 Abs 4 AZG), und im Dienstzettel darf das Grundgehalt niemals bloß per Verweis
  auf den Kollektivvertrag angegeben werden (§ 2 Abs 5 AVRAG; vorbehaltlich günstigerer oder gesetzlich
  ermächtigter Kollektivverträge).
- **Straßenverkehr: Promille, Raser, Vorrang und Pickerl.** Alle fünf Alkoholgrenzwerte (0,1 / 0,5 /
  0,8 / 1,2 / 1,6 ‰) entsprechen genau dem Doppelten des Atemluftwerts in mg/l. Mit 0,6 ‰ begeht der
  Autofahrer eine Übertretung nach § 14 Abs 8 FSG, der Radfahrer keine, denn diese Grenze gilt nur für
  Kraftfahrzeuge. 41 km/h zu schnell kosten im Ortsgebiet den Führerschein für einen Monat, auf der
  Autobahn nicht. Die Vorrangregeln des § 19 StVO geben nie beiden Fahrzeugen den Vorrang, aber vier
  Autos an einer Kreuzung ohne Zeichen blockieren sich nach der Rechtsregel gegenseitig. Und ab
  19. Mai 2027 muss ein neuer Pkw in den ersten zehn Jahren viermal statt siebenmal zum Pickerl, die
  Nachfrist von vier Monaten entfällt aber (§ 57a Abs 3 KFG, BGBl. I Nr. 79/2026).
- **Anteile, nicht Köpfe.** Bei Miteigentum (§§ 833–835 ABGB) zählen die Anteile: Zwei von drei Geschwistern mit zusammen genau der Hälfte der Anteile haben keine Mehrheit, es entscheiden Los, Schiedsmann oder Richter; und wer überstimmt wird, kann bei wichtigen Veränderungen Sicherstellung oder Austritt verlangen.
- **Ein Viertel ist eine Grenze.** Vier Gesellschafter-Geschäftsführerinnen mit je 25 % sind im Modell ASVG-Dienstnehmerinnen mit Lohnsteuer, Arbeitslosenversicherung und Abfertigung neu, zwei mit je 50 % nicht (sonstige selbständige Einkünfte, GSVG). Ab 25,01 % sind die Einkünfte steuerlich schon selbständig, ASVG-versichert bleibt man aber, solange der Vertrag für Weisungen keine Dreiviertelmehrheit verlangt.
- **Eigentum erst im Grundbuch.** Wer Kaufvertrag und Schlüssel hat, aber nicht einverleibt ist, hat nur einen Anspruch; ohne Aufsandungserklärung ist der Vertrag trotz Beglaubigung nicht einverleibungsfähig. Eine Wohnung um 300 000 Euro kostet an Steuer, Gebühren und Provision 28 200 Euro (9,4 %); vom Vater gekauft wären es bei der Grunderwerbsteuer 1 250 statt 10 500 Euro (Grundstückswert 250 000 Euro).
- **Wechsel nach drei Semestern kostet die Beihilfe.** Nach § 17 Abs 1 Z 2 StudFG (VwGH Ra 2022/16/0036) ist ein Studienwechsel nach dem dritten Semester schädlich: der Anspruch erlischt und lebt erst nach einer Wartezeit wieder auf, die so lang ist wie das verlassene Studium (anerkannte Prüfungen verkürzen sie; ihr Umfang wird insgesamt auf ganze Semester aufgerundet, schon eine Prüfung bringt ein Semester). Nach dem zweiten Semester ist der Wechsel unschädlich, wenn es höchstens der zweite Wechsel ist und das alte Studium einen günstigen Studienerfolg gebracht hat. Bei den Prüfungsantritten und der Mindeststudienleistung (16 ECTS in vier Semestern, Anerkennungen zählen nur bei Erbringung in den Semestern) gelten dagegen eigene Zählungen.
- **Zwei Fünfer sind zu viel, ein Fünfer ist meist Ermessen.** Mit zwei „Nicht genügend“ im Jahreszeugnis gibt es nie eine Berechtigung zum Aufsteigen, was die Klassenkonferenz auch feststellt; mit genau einem über § 25 Abs 2 SchUG, wenn es im Vorjahr im selben Fach keines gab und die Konferenz zustimmt, oder beim Wiederholen der Schulstufe ohne Konferenz, wenn das Fach vorher mindestens „Befriedigend“ war (§ 25 Abs 1 Satz 3). Wiederholungsprüfungen gibt es bei höchstens zwei, und wer schon vorher berechtigt war, behält die Berechtigung.
- **Gekündigt im Krankenstand, Gehalt bleibt.** Wer während des Krankenstands gekündigt oder ohne wichtigen Grund entlassen wird, behält die Entgeltfortzahlung für die volle Dauer (nach sechs Dienstjahren 8 Wochen voll und 4 Wochen halb), auch wenn das Dienstverhältnis früher endet. Bei einer Kündigung vor dem Krankenstand erlischt sie für Angestellte mit dem Ende (§ 9 Abs 3 AngG); das EFZG regelt den Fall nicht ausdrücklich, nach dem OGH (RS0109426) endet der Anspruch aber auch dort mit dem Arbeitsverhältnis. Die Abfertigung neu kann man bei Selbstkündigung nicht ausbezahlt bekommen, sie bleibt veranlagt.
- **GmbH oder Einzelunternehmen.** Im Modell (Tarif 2026, 23 % Körperschaftsteuer, 27,5 % Kapitalertragsteuer, ohne Sozialversicherung, Gewinnfreibetrag und Absetzbeträge) bleiben von 100 000 Euro Gewinn der GmbH bei voller Ausschüttung 55 825 Euro, dem Einzelunternehmer 66 182 Euro; bei 279 000 Euro Gewinn bleibt dem Einzelunternehmer noch mehr, bei 280 000 Euro schon der GmbH (`grenze_unter`, `grenze_ueber`; bewiesen sind diese beiden Punkte). Verlustjahr: Die GmbH zahlt trotzdem die Mindeststeuer von 500 Euro (`verlustjahr_zahlt_mindeststeuer`). Eine Rechnung ohne Leistungsdatum ist formal mangelhaft und gibt im Modell keinen Vorsteuerabzug (`kein_abzug_ohne_leistungsdatum`); der Dienstgeberbeitrag sinkt ab 2028 von 3,7 % auf 2,7 %.
- **Kleinunternehmer: 10 % Toleranz nur im selben Jahr.** Wer 2027 bei 58 000 Euro Umsatz landet (Vorjahr 40 000 Euro), bleibt dieses Jahr umsatzsteuerbefreit (bis 60 500 Euro); schon 2028 aber nicht mehr, weil dann der Umsatz im vorangegangenen Kalenderjahr über 55 000 Euro liegt (`toleranz_nicht_im_folgejahr`). Die Kleinunternehmerpauschalierung (45 % bzw. 20 % der Einnahmen) erreicht den Höchstbetrag genau an der Kleinunternehmergrenze (`deckel_genau_an_der_grenze`).
- **Karenz, Kinderbetreuungsgeld und Scheidung nach Fristen.** Im Modell endet die Karenz der Eltern erst bei Teilung im 24. Lebensmonat, allein im 22. (nur Alleinerziehende erreichen den 24. Lebensmonat auch ohne Teilung); das einkommensabhängige Kinderbetreuungsgeld zahlt nie weniger als 41,14 Euro täglich, lässt aber nur 8 600 Euro Einkünfte im Jahr zu (Konto: 18 000 Euro); und eine einvernehmliche Scheidung nach § 55a EheG braucht sechs Monate aufgehobene Lebensgemeinschaft und eine schriftliche Vereinbarung auch über Unterhalt und Vermögen (Beträge laut Gesetzestext am 4. 12. 2026; die jährliche Anpassung nach § 3 Abs 1a, § 24a Abs 2a und § 24d Abs 1 KBGG ist für 2026 bis 2028 durch § 51 Abs 1 KBGG ausgesetzt, die Beträge sind also die geltenden). Beim einkommensabhängigen Kinderbetreuungsgeld schließen Leistungen aus der Arbeitslosenversicherung während des Bezuges den Anspruch aus.
- **Das 13. und 14. Gehalt sind pfändbar, aber mit eigenem Freibetrag.** Im Modell (Richtsatz 2026, 1 308,39 Euro) sind bei 2 400 Euro netto und zwei Unterhaltspflichten 285 Euro im Monat für die Bank pfändbar; ein Kind, das seinen Unterhalt exekutiert, kann bis zu 973,95 Euro pfänden (§ 291b EO). Jede Sonderzahlung hat nach § 290b EO einen eigenen Freibetrag (bei 2 000 Euro sind 85 Euro pfändbar). Der dreijährige Tilgungsplan ist für Verbraucher mit Ablauf des 16. Juli 2026 außer Kraft getreten (§ 283 Abs 9 IO; er bleibt für Anträge vor dem 17. Juli 2026 und für Unternehmer): Im Fall 4.2 hat Jonas als Verbraucher mit Antrag am 4. Dezember 2026 nur den fünfjährigen Abschöpfungsplan, bei dem im Modell 16 450 Euro nach Kosten an die Gläubiger gehen (20,6 % von 80 000 Euro).
- **Wallbox: Schweigen genügt, aber nur bei ordnungsgemäßer Verständigung.** Für eine Vorrichtung zum Langsamladen gilt die Zustimmung eines Wohnungseigentümers nach § 16 Abs 5 WEG als erteilt, wenn er durch Übersendung klar und mit Hinweis auf die Rechtsfolgen verständigt wurde und nicht binnen zwei Monaten nach Zugang in Papier- oder dauerhaft speicherbarer Form widerspricht (`wallbox_fiktion`, `verstaendigung_mangel`). Für Schnellladen gibt es die Fiktion nicht (`schnellladen_keine_fiktion`), und niemand muss eine wesentliche und dauernde Beeinträchtigung dulden (`fiktion_wirkt_nicht_gegen_wesentliche`). Ohne Vereinbarung aller, Verbrauchsbeschluss und Altmieter folgen die Aufwendungen den Miteigentumsanteilen, nicht der Fläche (`betriebskosten_nach_anteilen`).
- **Befristung kostet ein Viertel des Höchstzinses, und die Überprüfungsfrist läuft länger.** Bei einem befristeten Hauptmietvertrag im Vollanwendungsbereich des MRG liegt der höchstzulässige Hauptmietzins um 25 vH niedriger (§ 16 Abs 7 MRG; `befristung_75_prozent`); die Frist, einen zu hohen Zins geltend zu machen, endet dann frühestens sechs Monate nach Vertragsende (`beispiel_frist`; im Modell ist sie nie kürzer als beim unbefristeten Vertrag: `ueberpruefung_befristet_nie_kuerzer`), die Verjährung der Rückforderung beträgt zehn statt drei Jahre. Wer nach dem 30. Juni 1953 ohne öffentliche Mittel gebaut hat, liegt nie im Vollanwendungsbereich (`neubau_nach_1953_nie_voll`); im Teilanwendungsbereich gilt die Richtwertgrenze nicht (`teil_gilt_kein_richtwert`). Bei der Wertsicherung wird die Indexveränderung 2025 mit einem und 2026 mit zwei Prozent gedeckelt (`deckel_2025_ein_prozent`), aber nur bei Mietzinsbeschränkung des MRG; sie wirkt nur auf den zulässigen Zins, nicht auf den überhöht vereinbarten.
- **Das Zahlungsverbot kommt vor der Antragspflicht.** Der Antrag auf Eröffnung des Insolvenzverfahrens ist spätestens 60 Tage nach Eintritt der Zahlungsunfähigkeit zu stellen (120 Tage bei einer Naturkatastrophe als Ursache), und auch das nur, wenn nicht schuldhaft verzögert (§ 69 IO). Das Zahlungsverbot für Geschäftsführer beginnt nach der Rechtsprechung (OGH RS0131905) aber schon mit dem Eintritt der Insolvenz: Im Modell ist eine Zahlung am 10. Tag ersatzpflichtig (§ 25 Abs 3 Z 2 GmbHG), außer sie ist zur Fortführung nötig (RS0131906), obwohl die Antragsfrist noch läuft.
- **Share Deal: seit 1. Juli 2025 schon ab 75 Prozent.** Wer 80 Prozent der Anteile an einer GmbH mit Zinshaus in einer Hand vereinigt, löst Grunderwerbsteuer aus (bis 30. Juni 2025 erst ab 95 Prozent, `schwelle_gesenkt`); Übergänge von Anteilen auf neue Gesellschafter zählen binnen sieben Jahren zusammen (`stueckweise_innerhalb_sieben_jahre`). Bei einer Immobiliengesellschaft sind es 3,5 Prozent vom gemeinen Wert, wenn nicht alle Gesellschafter vor und nach dem Vorgang dem begünstigten Personenkreis angehören; dann nur 0,5 Prozent vom Grundstückswert, bei den Beispielwerten 4 000 statt 35 000 Euro (`beispiel_zinshaus`, die Ausnahme setzt in `familienausnahme_nie_teurer` voraus, dass der gemeine Wert den Grundstückswert nicht unterschreitet).
- **Ein Quadratmeter entscheidet in Niederösterreich über die Baubewilligung.** Ein Gartenhaus mit 10 m² und 2,50 m braucht in keinem der neun Länder eine Baubewilligung (frei in Wien, NÖ, OÖ, Salzburg und Tirol; Mitteilung in Steiermark, Kärnten, Burgenland; Anzeige in Vorarlberg; im Modell mit Hausgarten im Bauland, einem einzigen freistehenden Häuschen und höchstens 4 m längster Seite, denn Salzburg verlangt das: 5 m mal 2 m ist dort bewilligungspflichtig). Mit 11 m² und 2,40 m ist es in Wien frei, in Niederösterreich bewilligungspflichtig. Liegt das Grundstück in einer einsehbaren Schutzzone und ist die Photovoltaikanlage nicht ohnehin elektrizitätsrechtlich pflichtig, ist sie in Wien bewilligungspflichtig, in Niederösterreich nur im vereinfachten Verfahren (`Bauordnung.lean`, Fall 3.4).
- **Der Bundesrat bremst, außer bei den Ländern.** Ein begründeter Einspruch gegen ein einfaches Gesetz hält es nur auf, bis der Nationalrat bei Anwesenheit von mindestens der Hälfte der Mitglieder (92 von 183) wiederholt (ohne Volksabstimmung); eine Verfassungsbestimmung, die Länderzuständigkeiten einschränkt, braucht dagegen die Zustimmung des Bundesrates mit Zweidrittelmehrheit, und die kann der Nationalrat nicht ersetzen. Eine bloße Störung allein trägt keine Versammlungsuntersagung, weil § 6 VersG nur einen strafgesetzwidrigen Zweck oder eine Gefährdung der öffentlichen Sicherheit oder des öffentlichen Wohls nennt (ob eine Störung schon das öffentliche Wohl gefährdet, bleibt Parameter); ob eine Untersagung wegen Gefährdung gerechtfertigt ist, hängt im Modell an der Verhältnismäßigkeit als Parameter.
- **Zehn Jahre, höchstens ein Fünftel im Ausland.** Für die Einbürgerung nach § 10 Abs 1 Z 1 StbG braucht man im Modell 120 Monate rechtmäßigen Aufenthalt, davon 60 niedergelassen, und wer im geforderten Zeitraum mehr als 20 v.H. im Ausland war, erfüllt die Voraussetzung nicht (`ausland_ueber_zwanzig_prozent`, `anwesenheit_mindestens_vier_fuenftel`); sechs Jahre genügen nur auf einem der Sonderwege nach § 11a, etwa bei Ehe mit einem Staatsbürger. Die Auskunft nach Art 15 DSGVO ist nach einem Monat fällig, nur bei erforderlicher und mitgeteilter Verlängerung nach höchstens drei Monaten (Art 12 Abs 3 DSGVO; `frist_hoechstens_drei_monate`), und ein bloßes Löschungsverlangen löst ohne Grund nach Art 17 Abs 1 keine Löschpflicht aus (`ohne_grund_keine_loeschpflicht`).
- **Kommanditistin: Haftsumme minus Einlage.** Nach der Eintragung haftet eine Kommanditistin den Gläubigern unmittelbar bis zur Haftsumme, soweit ihre Einlage nicht geleistet ist (`einlage_befreit`, `nach_eintragung_nie_mehr_als_vor`); zurückgezahlte Einlage lässt die Haftung wieder aufleben. Für Schulden aus der Zeit vor der Eintragung gilt im Modell die volle Haftsumme als Obergrenze (§ 176 Abs 1 UGB). Der Komplementär haftet immer unbeschränkt, die GmbH-Gesellschafter von Fall 5.2 den Gläubigern gar nicht persönlich.
- **Frist über den Jahreswechsel.** Wird eine Strafverfügung am Freitag, dem 18. Dezember 2026, hinterlegt, gilt sie mit diesem Tag als zugestellt; die zwei Wochen für den Einspruch enden rechnerisch am Freitag, dem 1. Jänner 2027 (Neujahr), und verschieben sich deshalb auf Montag, den 4. Jänner 2027 (§ 33 Abs 2 AVG: die Tage dazwischen zählen mit, nur das Fristende verschiebt sich; `mara_einspruchsfrist`). Gegen einen Bescheid beträgt die Beschwerdefrist vier Wochen (§ 7 Abs 4 VwGVG). Gegen eine Anonymverfügung gibt es dagegen keinen Rechtsbehelf, und sie ist keine Verfolgungshandlung (`rechtsbehelf_nach_verfahrensart`, `anonymverfuegung_unterbricht_nicht`).
- **Geringfügig heißt nur unfallversichert.** Im Modell (Grenze 2026: 551,10 Euro, nach § 810 Abs 3 ASVG für 2026 nicht zu vervielfachen, also unverändert gegenüber 2025) sind 500 Euro im Monat bei einem Dienstgeber nur unfallversichert; zwei Jobs zu je 300 Euro zählen zusammen und sind vollversichert. Wer pflegt und auf geringfügig reduziert, verliert Kranken-, Pensions- und Arbeitslosenversicherung, kann sich aber bei Pflegegeld ab Stufe 3 nach § 18b ASVG in der Pensionsversicherung selbstversichern.
- **Der Hundehalter muss sich entlasten.** Nach § 1320 Abs 1 Satz 2 ABGB haftet der Halter für den Schaden, den sein Tier anrichtet, wenn er nicht beweist, dass er für die erforderliche Verwahrung gesorgt hat (`halter_ohne_beweis_haftet`); der Wegehalter haftet dagegen nur bei grober Fahrlässigkeit (`wegehalter_leicht_haftet_nicht`). Im Modell, mit Verschuldensteilung und Schmerzengeld als Parametern, zahlt jemand bei einem Viertel Mitverschulden drei Viertel des Gesamtschadens, abgerundet auf ganze Cent (`leon_ersatz`; `mitverschulden_summe` belegt nur, dass Ersatz und Eigenanteil zusammen den Schaden ergeben).
- **Verbindliche Patientenverfügung schlägt den Vertreter, aber nur bis zu 96 Monaten.** Nach § 253 Abs 4 ABGB unterbleibt eine in einer verbindlichen Patientenverfügung abgelehnte Behandlung auch dann, wenn der Vorsorgebevollmächtigte zustimmen würde; nach acht Jahren (oder der kürzeren Frist des Patienten) ist die Verfügung nur noch beachtlich, es sei denn, der Patient kann mangels Entscheidungsfähigkeit nicht erneuern (§ 7 Abs 5 PatVG; offen ist, ob das auch gilt, wenn die Frist schon vor dem Verlust der Entscheidungsfähigkeit ablief, das Modell kennt diesen Zeitpunkt nicht). Im Modell gilt das für ganze Monate und ohne Hinweise auf Unwirksamkeit.
- **Diversion hat eine harte Grenze bei fünf Jahren.** Bei einem Höchstmaß über 60 Monate Freiheitsstrafe gibt es nie eine Diversion (`diversion_nie_bei_mehr_als_5_jahren`), bei schwerer Schuld ebenfalls nie; und unter den Voraussetzungen des § 173 Abs 3 Satz 1 StPO (Höchstmaß bis fünf Jahre, geordnete Verhältnisse, fester Wohnsitz im Inland, keine Fluchtvorbereitung) ist Fluchtgefahr nicht anzunehmen, es gibt also keinen Haftgrund der Fluchtgefahr (`geordnete_verhaeltnisse_keine_fluchtgefahr`). Schuld, Prävention und Gefahrenprognosen sind Parameter des Modells.
- **Das Waffenverbot überdauert das Betretungsverbot.** Mit einem Betretungs- und Annäherungsverbot nach § 38a SPG gilt zugleich ein vorläufiges Waffenverbot (§ 13 Abs 1 WaffG) für vier Wochen ab der Anordnung (§ 13 Abs 4 WaffG); das Betretungsverbot selbst endet ohne Antrag auf einstweilige Verfügung schon nach zwei Wochen und, wenn das Gericht rechtzeitig befasst wird und der Antrag nicht zurückgezogen wird, nie nach dem Waffenverbot. Das gilt im Modell nur, wenn nichts früher sichergestellt und das Waffenverbot nicht früher aufgehoben wird (`annahmen_der_befunde_noetig`); ob es auch bei vorzeitiger Aufhebung des Betretungsverbots vier Wochen läuft, ist offen (VwGH Ra 2023/01/0038 betrifft nur die Bekämpfbarkeit). Seine Fristen enden nach § 38a Abs 12 SPG ohne Verschiebung auf den nächsten Werktag, ein am Samstag angeordnetes Verbot also an einem Samstag. Alle Voraussetzungen (gefährlicher Angriff, Unzumutbarkeit) sind Parameter.
- **Kleine Websites müssen weniger offenlegen.** Eine Website ohne meinungsbildenden Informationsgehalt muss nach § 25 Abs 5 MedienG nur Name oder Firma, gegebenenfalls Unternehmensgegenstand und Wohnort oder Sitz angeben; bei meinungsbildendem Gehalt sind es im Modell sieben Angaben samt Blattlinie (`kleine_website_weniger_angaben`). Ob der Gehalt meinungsbildend ist, bleibt ein Parameter; Rundfunk und periodische Medienwerke haben die Erleichterung nie. Zudem endet der Schutz siebzig Jahre nach dem Tod zum Jahresende des 70. Jahres: ein 1955 Verstorbener ist bis Ende 2025 geschützt (`roman_2026`).
- **Die Berufungsfrist beginnt später, nicht länger.** Beantragt eine Partei Verfahrenshilfe samt Rechtsanwalt, beginnt die vierwöchige Berufungsfrist erst mit der Zustellung an den Anwalt (§ 464 Abs 3 ZPO); im Fall 7.4 endet sie am Tag 243 statt am Tag 228, also 15 Tage später. Samstag, Sonntag, Feiertag (§ 126 Abs 2 ZPO) und die Hemmung der Notfristen im Berufungsverfahren (§ 222 ZPO) sind nicht eingerechnet. Dazu gilt im Modell: Die Pauschalgebühr nach GGG Tarifpost 1 (Beträge ab 1. August 2026) wächst mit dem Streitwert nie rückwärts, und Zinsen als Nebenforderung zählen für die 15 000-Euro-Grenze des Bezirksgerichts nicht.
- **Zu kurze Frist, keine Folgen.** Eine Preiserhöhung bei der Pauschalreise, die dem Reisenden weniger als 20 Tage vor Beginn mitgeteilt wird, ist unzulässig (`zu_spaet_unzulaessig`), und eine Zahlungsfrist des Versicherers unter 14 Tagen ist unwirksam und macht ihn nicht leistungsfrei (`folge_unwirksame_frist_folgenlos`). Beides gilt im Modell unabhängig von allem Übrigen; Verschulden, Erheblichkeit und Angemessenheit sind Parameter.
- **Direktvergabe seit 1. März 2026 neu geregelt.** Nach dem geltenden BVergG 2018 sind Bauaufträge unter 200 000 Euro direkt vergebbar, Liefer- und Dienstleistungsaufträge nur unter dem Betrag des § 12 Abs 1 Z 1 (ab 1. Jänner 2026 laut Anmerkung 140 000 Euro); die Grenze steht seit der Neufassung im Gesetz selbst (die Schwellenwerteverordnung 2025 ist im RIS aufgehoben). Gegenüber der alten Fassung (Anmerkung: 143 000 Euro für alle Leistungsarten) werden Bauaufträge von 143 000 bis 199 999 Euro neu direkt vergebbar, Lieferungen von 140 000 bis 142 999 Euro nicht mehr (`neu_gegen_alt`); das Modell rechnet mit den Beträgen der zitierten Texte.
- **Das Nottestament verfällt, und mit ihm sein Widerruf.** Drei Monate nach Wegfall der Gefahr gilt ein Nottestament als nicht errichtet (§ 584 Abs 2 ABGB), und im Zweifel ist auch der durch es erfolgte Widerruf eines früheren Testaments aufgehoben: Im Modell gilt das frühere Testament nach fünf Monaten wieder, nach zwei nicht (`nottestament_verfall_haengt_widerruf_auf`). Ein fremdhändiges Testament scheitert schon an einem einzigen unfähigen Zeugen (etwa der Ehefrau des Erben, § 588 Abs 1) oder an Zeugenunterschriften auf einem losen Blatt (OGH RS0132171).
- **Pendlerpauschale: genau 20 km ist ein Randfall.** Nach dem Wortlaut von § 16 Abs 1 Z 6 lit c und d EStG bekommt bei genau 20 km, wem die Öffis zumutbar sind, das kleine Pendlerpauschale von 696 Euro, wem sie nicht zumutbar sind, das große von nur 372 Euro; schon ein Meter mehr gibt dem großen 1 476 Euro (`bei_genau_20km_klein_groesser`). Sonst ist das große nie kleiner (`gross_nie_weniger_als_klein`). Außerdem: Der Selbstbehalt der außergewöhnlichen Belastung springt bei 7 300 Euro Einkommen um 146 Euro (`selbstbehalt_sprung`, Lesart: ein Satz auf das ganze Einkommen).
- **Kurzer Vertrag, späte Karte plus.** Bei einem Arbeitsvertrag unter 21 Monaten (Fachkraft, Schlüsselkraft, Studienabsolvent) gilt die „Rot-Weiß-Rot – Karte“ nur Vertragsdauer plus drei Monate (18 Monate Vertrag: 21 Monate Karte), die „Rot-Weiß-Rot – Karte plus“ nach § 41a Abs 1 NAG verlangt aber zwei Jahre Vorbesitz; ohne Verlängerung der Karte ist sie also nicht zu haben (`kurzer_vertrag_plus_drei_monate`, `karte_plus_braucht_zwei_jahre`). Dazu: Für die Familie reicht Amiras Karte nach § 41 ohne Quotenplatz, aber der Unterhalt (Richtsatz 2026 für Ehepaar mit Kind 2 266 Euro nach Abzug der Aufwendungen) ist nachzuweisen (`karim_nachzug`).
- **Wohnbeihilfe oder Mindestsicherung, nie beides.** Wer in Wien Mindestsicherung bezieht, hat keinen Anspruch auf Wohnbeihilfe (§ 3 Abs 5 WWBG, `mindestsicherung_schliesst_aus`), wie es § 2 Abs 5 des Sozialhilfe-Grundsatzgesetzes verlangt. Dazu ist die Wiener Mindestsicherung ein Kontrollbeispiel: Die Beträge der WMG-VO 2026 entsprechen den Prozentsätzen des Gesetzes, auf den Cent gerundet (`vo2026_stimmt_mit_prozentsaetzen`), und der Vermögensfreibetrag ist genau das Sechsfache des Mindeststandards (`vermoegensfreibetrag_sechsfach`). Gilt im Modell für Wien und Oberösterreich; die übrigen sieben Länder sind nicht modelliert.
- **Listenhund: Leine allein genügt nicht.** In Niederösterreich muss ein Hund nach der Rassenliste des § 2 Abs 2 NÖ Hundehaltegesetz (etwa der Rottweiler) im Ortsbereich immer mit Maulkorb und an der Leine geführt werden; die bloße Leine verletzt § 8 Abs 4 (`listenhund_braucht_beides`). Wien und Niederösterreich fordern gleich viel Haftpflicht (725 000 Euro), aber verschiedene Strafrahmen (Leinenverstoß: bis 20 000 Euro in Wien, bis 7 000 Euro in Niederösterreich, `wien_leinenstrafe_hoeher`). Im Modell, unter der Annahme, dass der Hund in Wien in der Verordnung als hundeführscheinpflichtig geführt wird.
- **Leiharbeit: das höhere Mindestentgelt gewinnt.** Im Modell darf das Entgelt während der Überlassung nie unter das Grundentgelt der Zeitarbeitsfirma und nie unter das kollektivvertragliche Mindestentgelt des Einsatzbetriebs fallen; und bei einem Werkvertrag im fremden Betrieb genügt schon eines der vier Merkmale des § 4 Abs 2 AÜG für Arbeitskräfteüberlassung. Die Kollektivvertragslöhne sind Parameter.
- **Die Firma haftet auch ohne schuldhaften Täter.** Nach § 3 Abs 3 VbVG ist ein Verband für die Tat eines Mitarbeiters verantwortlich, wenn die Tat zu seinen Gunsten oder unter Verletzung von Verbandspflichten begangen wurde, der Mitarbeiter rechtswidrig (bei Fahrlässigkeitsdelikten sorgfaltswidrig) gehandelt hat und Entscheidungsträger die Tat durch Sorgfaltsverstöße ermöglicht haben; die Schuld des Mitarbeiters ist nicht verlangt (`mitarbeiter_schuld_unerheblich`). Die Verbandsgeldbuße beträgt nach dem Modell nie mehr als 180 Tagessätze zu höchstens 30 000 Euro (`hoechstbusse_nie_ueber_5_4_mio`), eine gänzlich bedingte Nachsicht gibt es nur bis 70 Tagessätze (`ueber_70_nie_ganz_nachgesehen`), und für die Diversion nach § 19 VbVG zählt die schwere Schuld nicht (`schwere_schuld_sperrt_nur_natuerliche`).
- **Keine Abschaltung vor dem Feiertag.** Nach dem neuen Elektrizitätswirtschaftsgesetz (ElWG) darf der Netzbetreiber bei Haushalten nie am letzten Arbeitstag vor einem Wochenende oder Feiertag abschalten, und nur nach zwei Mahnungen mit je zwei Wochen Nachfrist (`kein_abschalten_vor_wochenende`, `abschaltung_braucht_mahnverfahren`); bei Haushalten ist eine Preiserhöhung vor Ablauf von sechs Monaten seit Lieferbeginn immer mangelhaft, außer bei geänderten Steuern und Abgaben (`erhoehung_zu_frueh`).
- **Bedingte Nachsicht, junge Jäger.** Eine bedingt nachgesehene Freiheitsstrafe von drei Monaten wegen einer Gewalttat löst die Unverlässlichkeitsvermutung des § 8 Abs 3 WaffG nicht aus (§ 8 Abs 4), eine unbedingte oder eine bedingte von sieben Monaten schon (`bedingte_nachsicht_bis_sechs_monate`); und ein verlässlicher EWR-Bürger mit Jagdkarte, Jagdnachweis und Rechtfertigung hat schon mit 21 Anspruch auf die Waffenbesitzkarte, ohne Jagdkarte erst mit 25 (`jagdkarte_senkt_mindestalter`), jeweils im Modell mit der Prognose nach § 8 Abs 1 als Parameter.
- **Fischerei: Brittelmaß gleich, Alter verschieden.** In Niederösterreich und Oberösterreich darf sich ein Fischer ein Tier genau dann aneignen, wenn es nicht in der Schonzeit gefangen wurde und das Brittelmaß erreicht (oder eine Ausnahme besteht; `untermassig_gleich`). Beim Alter gehen die Länder auseinander: In Oberösterreich gibt es die Jahres- und Gastkarte ab 12, in Niederösterreich fischen Unmündige (unter 14) nur mit Lizenz und volljähriger Aufsicht (`mindestalter_vergleich`, `aufsicht_bis_vergleich`); der Wortlaut der Schonzeiten und Brittelmaße steht in Verordnungen und ist Parameter.
- **Austritt ohne wichtigen Grund.** Nach § 10 Abs 2 UrlG (seit 1. 11. 2022) gibt es auch beim unberechtigten vorzeitigen Austritt eine Urlaubsersatzleistung für die ersten vier Wochen; nach der früheren Fassung gab es nichts (`austritt_neu_nie_weniger_als_alt`, im Beispiel 12 statt 0 Werktage). Und: Ein Feiertag auf einen Sonntag gibt kein Feiertagsentgelt für die Arbeit (OGH RS0133338, `feiertagsentgelt_sonntag`).
- **Der Wiener Gerichtsstand gegen die Grazer Verbraucherin.** Im Modell nimmt § 14 Abs 1 KSchG einem vereinbarten Erfüllungsort oder Gerichtsstand die Wirkung, sobald er nicht im Sprengel von Wohnsitz, Aufenthalt oder Beschäftigungsort liegt (`nur_heimatorte`); nach der Jurisdiktionsnorm allein wäre das Wiener Gericht möglich (`wien_klausel_gegen_graz`). Ohne Urkunde mit Belehrung läuft die Rücktrittsfrist nach § 3 KSchG aber nie länger als zwölf Monate und 14 Tage (`fristende_hoechstens_379`, Monate vereinfacht als 365 Tage).
- **ORF-Beitrag: einmal je Adresse, Befreiung mit Wohnaufwand.** Im Modell zahlt eine Adresse den ORF-Beitrag von 15,30 Euro höchstens einmal, egal wie viele Erwachsene dort ihren Hauptwohnsitz haben (`einmal_je_adresse`). Ein Haushalt mit Studienbeihilfe und 1 700 Euro Haushaltsnettoeinkommen ist bis 31. 12. 2027 mit der Wohnaufwand-Pauschale von 500 Euro befreit, ab 1. 1. 2028 ohne Mietverhältnis (Pauschale 140 Euro) nicht mehr (Fall 7.6). Im Burgenland kommt der Kulturförderungsbeitrag von 4,60 Euro dazu.
- **Eigengebrauch von Cannabis: Rücktritt von Gesetzes wegen.** Im Modell der §§ 27 und 35 SMG hat die Staatsanwaltschaft bei Besitz zum ausschließlich persönlichen Gebrauch ohne Vorteil (höchstens sechs Monate Strafdrohung) vorläufig zurückzutreten, ohne Prüfung von Schuld und Prävention (`abs1_zwingend_ohne_schuld_und_praevention`). Bei Cannabis ohne Ermittlungsverfahren in den letzten fünf Jahren entfällt sogar die ärztliche Stellungnahme. Besitz über der Grenzmenge ist ohne Vorsatz des Inverkehrsetzens noch kein § 28 (`besitz_ueber_grenzmenge_ohne_vorsatz_bleibt_27`); die Grenzmenge selbst ist ein Parameter.
- **Der Stichtag 1. März 2021 entscheidet.** Kryptowährungen, die vor dem 1. März 2021 angeschafft wurden, sind nach einem Jahr Haltedauer steuerfrei (`altbestand_nach_einem_jahr_steuerfrei`, im Modell als Anwendung von § 31 EStG gelesen); bei späteren Käufen ist der Gewinn immer mit 27,5 % steuerpflichtig, gleich wie lange man hält (`neubestand_haltedauer_egal`). Krypto gegen Krypto zu tauschen ist nie ein Steuerfall (`krypto_tausch_keine_realisierung`).
- **Mehrheit ändert den Heizkostenschlüssel nicht.** Im Modell gilt für Heizung und Warmwasser ohne einstimmige, schriftliche Vereinbarung mit dem Abgeber (für eine nachfolgende Abrechnungsperiode) immer der Standard von 70 vH nach Verbrauch und 30 vH nach Nutzfläche (§ 13 HeizKG); auch 67 von 100 Anteilen für einen Verbrauchsbeschluss nach § 32 Abs 3 WEG ändern daran nichts (`wegbeschluss_aendert_heizkg_nicht`, eine Anwendung von § 4 Abs 1 HeizKG). Und was immer vereinbart wird: der Verbrauchsanteil bleibt zwischen 55 und 85 vH (`verbrauchsprozent_im_rahmen`).
- **Handyvertrag: Bindung bis 24 Monate, aber ein Angebot mit 12.** Nach § 135 TKG 2021 darf die Mindestvertragsdauer mit einem Verbraucher 24 Monate nicht überschreiten (`ueber_24_unzulaessig`), der Stromkunde ist nach § 24 ElWG bei gleicher Bindung schon nach zwölf Monaten frei (`bindung_laenger_als_elwg`). Nach dem Wortlaut des § 135 Abs 13 steigt der Abschlag für ein behaltenes Handy bei 24 Monaten Bindung nach dem sechsten Monat zunächst (360 auf 510 Euro bei 800 Euro Verkaufspreis; `abschlag_sprung_nach_monat_sechs`), sinkt dann aber monatlich (`abschlag_sinkt_nach_monat_sechs`); zum Zahlungsverzug genügt eine Mahnung mit zwei Wochen Nachfrist, im Strom braucht es zwei (`tkg_eine_mahnung_elwg_zwei`).
- **Das Elektroauto zahlt trotzdem.** Rein elektrische Pkw sind von der NoVA befreit (CO2-Wert 0 g/km), nicht aber von der motorbezogenen Versicherungssteuer: Nach § 6 Abs 1 Z 2 lit a VersStG zahlen sie mindestens 5,50 Euro im Monat (`elektro_pkw_zahlt_immer`), ein Elektro-Pkw mit 100 kW und 1 800 kg 35,25 Euro. Eine Ausnahme wegen des Elektroantriebs gibt es nur für elektrische Krafträder bis 4 kW.
- **Zweimal 63 Stunden: für das AZG zu viel, nach dem HBeG erlaubt.** Wer als Betreuungskraft nach § 1 Abs 2 HBeG arbeitet, darf in zwei aufeinander folgenden Wochen 128 Stunden einschließlich Arbeitsbereitschaft leisten (`woche_hbeg_ok_azg_verstoss`: zwei Wochen zu je 63 Stunden); die Wochenhöchstgrenze von 60 Stunden nach § 9 AZG wäre überschritten. Im Heim kann der Träger wegen Zahlungsverzugs nur mit ordnungsgemäßer Ermahnung und mindestens zwei Monaten Rückstand kündigen (`z4_braucht_ermahnung_und_zwei_monate`).
- **Waffenverbot sperrt die Jagdkarte, die Länder bleiben verschieden.** In Niederösterreich und Oberösterreich bekommt man die Jagdkarte erst mit 16, und ein bestehendes Waffenverbot verhindert sie in beiden Ländern, gleich wie die übrigen Angaben lauten (`waffenverbot_sperrt_beide`). Sonst gehen die Länder auseinander: Die längste Gastkarte gilt in NÖ 14, in OÖ 28 Tage, und bei Schäden durch ganzjährig geschontes Wild ersetzt der Jäger in OÖ nichts, im Wortlaut des NÖ § 101 ist dafür keine Ausnahme vorgesehen (andere Bestimmungen nicht geprüft).
- **Das Alter bei der Antragstellung entscheidet.** Wer am Antragstag 15 ist und bei der Aushändigung schon 16, zahlt für den Personalausweis nach Tarifpost 9 Abs 2 Z 1a GebG noch 39 statt 91 Euro (`personalausweis_stichtag_antrag`); und bei gemeinsamer Obsorge macht schon der Widerspruch eines Elternteils die Genehmigung des Pflegschaftsgerichts nötig, bei alleiniger Obsorge der Mutter ist der Widerspruch des Vaters ohne Wirkung (`widerspruch_ohne_obsorge_keine_genehmigung`, im Modell: Obsorge als Pflege und Erziehung gelesen).
- **Ein Monat ist nie kürzer als vier Wochen.** Die Beschwerdefrist gegen einen Steuerbescheid beträgt nach § 245 BAO einen Monat, vor dem Verwaltungsgericht (VwGVG) vier Wochen; bei Zustellung am 3. Dezember 2026 endet sie nach der BAO am 4. Jänner 2027, nach dem VwGVG schon am 31. Dezember 2026 (`bao_frist_nie_kuerzer_als_vwgvg`, Voraussetzung für alle Beginntage 2026 bis 2028 geprüft). Die Antragsfrist der Arbeitnehmerveranlagung (fünf Jahre) deckt sich mit der Verjährung des Rechts auf Festsetzung (`antragsfrist_gleich_verjaehrung`, ohne Amtshandlung und ohne Hinterziehung).
- **Selbstanzeige: der Aufschlag hat Stufen, wächst aber nie mit sinkendem Betrag.** Bei einer Selbstanzeige vor einer angemeldeten Prüfung kostet die Abgabenerhöhung nach § 29 Abs 6 FinStrG 5, 15, 20 oder 30 % der Summe der Mehrbeträge: genau 33 000 Euro sind 1 650 Euro, ein Cent mehr rund 4 950 Euro, aber eine größere Summe kostet nie weniger (`erhoehung_monoton`, `sprung_bei_33000`). Dazu: Das Gericht ist erst bei mehr als 150 000 Euro strafbestimmendem Wertbetrag zuständig, mehrere vorsätzliche Taten derselben Finanzstrafbehörde werden aber zusammengerechnet (`zusammenrechnung_beispiel`).
- **Konkurrenzklausel erst über 4 620 Euro.** Arbeiter (§ 2c AVRAG) und Angestellte (§ 36 AngG) werden nach derselben Regel geprüft: Ein Kfz-Mechaniker mit 4 300 Euro im letzten Monat ist nicht gebunden, wer mehr als das Zwanzigfache der täglichen Höchstbeitragsgrundlage (2026: 20 mal 231 Euro) verdient, nur bei Volljährigkeit, höchstens einem Jahr und fehlender unbilliger Erschwerung (`wirksam_nur_wenn_alle_huerden`). Lesart: § 45 Abs 1 ASVG nennt die Höchstbeitragsgrundlage je Kalendertag.
- **Behinderung ohne 50 Prozent schützt auch.** Die Begünstigung (Beschäftigungspflicht, Zustimmung des Behindertenausschusses zur Kündigung) beginnt erst bei einem Grad der Behinderung von 50 vH und (bei der Kündigung) nach vier Jahren im Betrieb, das Diskriminierungsverbot der §§ 7b ff gilt dagegen ohne festgestellten Grad; wer es nutzen will, muss binnen 14 Tagen nach der Kündigung die Schlichtung beim Sozialministeriumservice einleiten, sonst ist die Anfechtung verfristet (`evi_diskriminierung`, `spaete_einleitung_verfristet`).
- **Weiterbildungszeit: Beihilfe nur nach Ermessen.** Die Bildungsteilzeit nach § 11a AVRAG ist weiter vereinbar, wird aber erst mit dem Tag nach der Zuerkennung der Weiterbildungsbeihilfe wirksam (§ 11 Abs 1 Satz 6). Das alte Bildungsteilzeitgeld (§ 26a AlVG) ist seit 1. April 2025 außer Kraft (`rechtslage_nach_aufhebung`); an seine Stelle trat die Weiterbildungsbeihilfe nach § 37e AMSG, eine Kann-Leistung ohne Rechtsanspruch, die im Modell schon an einem Lehrgang unter 20 Wochenstunden scheitert (`kurs_zu_klein_nie_moeglich`, Fall 2.13).
- **Vorschuss höchstens 481,23 Euro, Haftvorschuss nur eine Stufe.** Im Modell (Höchstbetrag 2026 laut Anmerkung zu § 293 ASVG) übersteigt kein Unterhaltsvorschuss den Höchstbetrag: Ein Titel von 520 Euro bringt 481,23 Euro; beim Haftvorschuss (§ 4 Z 3 UVG) gibt es nur die Altersstaffel 169, 241 und 313 Euro, auch bei höherem Titel. Das Kind zahlt Titelvorschüsse nur zurück, soweit der Schuldner zahlt.
- **Zwei Namen, höchstens zwei Teile.** Im Modell hat ein gemeinsamer Doppelname aus den Namen beider Ehegatten genau zwei Teile (§ 93 Abs 2 ABGB), und der nach § 93 Abs 3 angehängte Doppelname nie mehr als zwei; bei einer Namensänderung auf Antrag nach dem NÄG steht das Kindeswohl (§ 3 Abs 1 Z 6) jedem Grund entgegen, ohne Ausnahme.
- **Ermessen wird sichtbar.** Unbestimmte Begriffe und Ermessen (etwa ob ein Gericht jemanden vom Wahlrecht
  ausschließt) lassen sich nicht ausrechnen. Sie werden als Parameter modelliert, und man sieht genau, an welcher
  Stelle eine menschliche Wertung entscheidet.

## Fragen an das Gesetz

Mit den erfassten Regeln kann man Fragen stellen, etwa: „Meine Tochter ist am Wahltag 16. Darf sie wählen?“ Die
Frage wird zu einer Aussage, die Antwort zu einem Beweis, den Lean prüft. Wie das geht und was dabei zu beachten
ist, steht auf der Seite [Fragen](fragen.html).

## Fälle

Ein Sachverhalt wie in einer Prüfung im Jusstudium, gelöst über mehrere Gesetze: Im ersten Fall leiht eine
Großmutter ihrem 15-jährigen Enkel ein E-Bike, der verkauft es nachts als seines, die Käuferin verschenkt es
weiter. Im zweiten Fall will ein 16-Jähriger an seinem Geburtstag eine Lehre beginnen und sich vom eigenen
Einkommen ein Moped kaufen — quer durch acht Bundesrechtsmodule. Im dritten Fall bricht ein 15-Jähriger ein
und wird von der überraschten Bewohnerin im Schrecken mit einem Besen abgewehrt — zwischen StGB (Notwehr,
Rücktritt, Körperverletzung, Sachbeschädigung, Einbruch) und § 4 JGG. Im vierten Fall wird das künstliche Bein
(Prothese) einer Person zerstört — ein Entscheidungsbaum durch StGB (§§ 5–7, 15, 28, 83–88, 125–126), ABGB
(§§ 1295, 1323, 1325) und OGH-Rechtsprechung (RS0092466: Implantat vs. abnehmbare Sache, RS0115363: relativ
untauglicher Versuch, RS0031108: vermehrte Bedürfnisse). Im fünften Fall wird ein Patchwork-Nachlass von
360 000 € über gesetzliche Erbfolge, Pflichtteilsminderung (§ 776 ABGB, OGH RS0133874, RS0142811, RS0134105),
Testierfähigkeit einer 16-Jährigen (§ 569 ABGB), die 5/6-Falle des § 744 Abs 1 Satz 2 ABGB und das
außerordentliche Erbrecht des Lebensgefährten (§ 748 ABGB) exakt in Brüchen und Cent durchgerechnet.
Im sechsten Fall prallen **„grober Undank“ (§§ 948, 949 ABGB)**, **Erbunwürdigkeit (§§ 539–542)**,
**Enterbung (§§ 770–773)** und **Familiendiebstahl (§ 166 StGB, OGH RS0134679)** aufeinander — samt
Eintrittsrecht der Enkel (§ 542), Rücktritt vom Versuch (OGH RS0133137) und Asymmetrie der Verzeihung
(§ 773 Abs 1 vs. Abs 2). Im siebten Fall geht es um eine **100 000-€-Schenkung an einen von zwei Söhnen**
`N` Jahre vor dem Tod und um einen **unentgeltlichen Fruchtgenuss** (§§ 509, 752–755, 758 Abs 3,
781–791 ABGB): unbefristete Hinzurechnung bei Kindern (§ 783), VPI-Aufwertung (§ 788), 2-Jahres-Frist
bei Dritten samt Fruchtgenuss-Wende (OGH RS0133711), Pflichtteilsschutz auch bei gesetzlicher Erbfolge
(§ 758 Abs 3 iVm Sachhaftung § 789 Abs 3, §§ 790–791) sowie Mieteinnahmen zu Lebzeiten vs.
fortbestehender Fruchtgenuss (OGH RS0143694, RS0133516). Im achten Fall gerät eine
Probeführerscheinbesitzerin nach der Weihnachtsfeier in eine **Verkehrskontrolle**: 0,6 ‰, 23 km/h zu
schnell im Ortsgebiet, ein zweites Vormerkdelikt und ein überfälliges Pickerl — Geldstrafen nach § 37a FSG
und § 99 StVO, eine Nachschulung, die die besondere Maßnahme des Vormerksystems verdrängt (§ 30b Abs 2
FSG), und die Nachfrist des § 57a KFG, die es ab 19. Mai 2027 nicht mehr gibt. Bewiesen wird nicht nur die Lösung,
sondern auch, wie sie von offenen Umständen abhängt, und Aussagen über alle Varianten des Falls. Mehr auf
der Seite [Fälle](faelle.html).

## Dokumentenprüfungen

Neben einzelnen Fragen und Prüfungsfällen lassen sich auch konkrete Dokumente als Datenstruktur erfassen und
zweistufig prüfen — zuerst auf Vollständigkeit der gesetzlichen Pflichtinhalte, dann auf Rechtskonformität gegen
zwingendes Recht und OGH-Rechtsprechung. Umgesetzt sind bisher Vereinsstatuten (VerG 2002 samt vier
OGH-Rechtssätzen), Wohnungsmietverträge (MRG, ABGB, KSchG inkl. der 5-Jahres-Mindestbefristung für Unternehmer
seit 1. Jänner 2026 samt sieben OGH-Rechtssätzen), Online-Shop-AGB (FAGG, VGG inkl. „Recht auf Reparatur“
2026 mit 36 Monaten Gewährleistung bei Verbesserung, KSchG samt sechs OGH-Rechtssätzen) und Arbeitsverträge /
Dienstzettel (AngG, ABGB § 1159 inkl. freie Dienstnehmer 2026, UrlG, AZG, AVRAG § 2 i. d. F. 2024 samt acht
OGH-Rechtssätzen). Mehr auf der Seite
[Prüfungen](pruefungen.html).

## Was bisher erfasst ist

Aktuell umfasst das Projekt <!-- KENNZAHLEN --> (Rechtsstand <!-- STAND -->). Die vollständige, laufend
wachsende Tabelle aller formalisierten Gesetze, Paragraphen und wichtigsten Sätze steht auf der eigenen
Übersichtsseite [Was bisher erfasst ist](inhalt.html).

Jede Datei beginnt mit dem zitierten Wortlaut aus dem [RIS](https://www.ris.bka.gv.at) und einer Liste dessen, was
**nicht** modelliert ist. Ziele und nächste Schritte stehen im [Plan](plan.html).

## Wie geprüft wird

- Lean prüft jeden Beweis mit seinem Kernel. Es gibt kein `sorry` (unbewiesene Lücke), kein zusätzliches Axiom und
  kein `native_decide` (Rechnen am Kernel vorbei). Das prüft die CI bei jeder Änderung.
- Jeder zitierte Gesetzestext kommt aus dem RIS, nicht aus dem Gedächtnis.
- **Aktualität:** Die Datei [`stand.json`](stand.json) hält fest, welche Fassung jeder Bestimmung zitiert wird.
  Ein Abgleich mit dem RIS meldet neue und schon angekündigte Fassungen sowie neue Rechtsprechung.
  Rechtsstand: <!-- STAND -->.

## Quellen und Lizenz

Code: Apache License 2.0. Gesetzestexte und Rechtsprechung: Rechtsinformationssystem des Bundes (RIS),
<https://www.ris.bka.gv.at>, Lizenz CC BY 4.0; die OGD-Daten des RIS sind nicht die authentische Fassung.
Hinweise auf Fehler im Modell sind sehr willkommen, gerne als
[Issue auf GitHub](https://github.com/haraldschilly/austrian-law-lean/issues).

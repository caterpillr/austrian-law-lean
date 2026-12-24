import AustrianLawLean.WEG.Frist
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Änderungen durch einen Wohnungseigentümer, Zustimmungsfiktion, Ladestationen (§ 16 WEG 2002)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, § 16 WEG 2002 (`NOR40263403`, in Kraft seit
1. September 2024), CC BY 4.0.

Zitate:
* **§ 16 Abs 2 Satz 1 und 2 WEG 2002:** „Der Wohnungseigentümer ist zu Änderungen (einschließlich
  Widmungsänderungen) an seinem Wohnungseigentumsobjekt auf seine Kosten berechtigt. Die Änderungen
  bedürfen der Zustimmung aller anderen Wohnungseigentümer, sofern die Beeinträchtigung schutzwürdiger
  Interessen anderer Wohnungseigentümer möglich ist.“
* **§ 16 Abs 2 Satz 3 Z 1 und 2 WEG 2002:** „Unter den folgenden Voraussetzungen darf eine Zustimmung
  nicht verweigert und kann eine nicht erteilte Zustimmung gerichtlich ersetzt werden: 1. Die
  Änderung darf weder eine Schädigung des Hauses noch eine Beeinträchtigung schutzwürdiger Interessen der
  anderen Wohnungseigentümer, besonders auch keine Beeinträchtigung der äußeren Erscheinung des Hauses,
  noch eine Gefahr für die Sicherheit von Personen, des Hauses oder von anderen Sachen zur Folge haben. 2.
  Werden für eine solche Änderung auch allgemeine Teile der Liegenschaft in Anspruch genommen, so muss die
  Änderung überdies entweder der Übung des Verkehrs entsprechen oder einem wichtigen Interesse des
  Wohnungseigentümers dienen.“
* **§ 16 Abs 2 Z 2 zweiter Satz WEG 2002:** „Für die Einbeziehung oder den Einbau
  einer Wasserentnahmestelle oder eines Klosetts in das Innere des Wohnungseigentumsobjekts, für die
  Errichtung von Strom-, Gas-, Wasser- oder Fernsprechleitungen, Beheizungsanlagen und ähnlichen
  Einrichtungen sowie für die barrierefreie Ausgestaltung eines Wohnungseigentumsobjekts oder von
  allgemeinen Teilen der Liegenschaft darf aus diesem Grund die Zustimmung jedenfalls nicht verweigert
  werden; das Gleiche gilt für die Anbringung einer Vorrichtung zum Langsamladen eines elektrisch
  betriebenen Fahrzeugs, einer Photovoltaikanlage am Balkon oder an der Terrasse zur Versorgung des
  Wohnungseigentumsobjekts sowie von nach dem Stand der Technik notwendigen Einrichtungen für den
  Rundfunkempfang und den Empfang digitaler Dienstleistungen, sofern der Anschluss an eine bestehende
  Einrichtung nicht möglich oder nicht zumutbar ist.“
* **§ 16 Abs 2 Z 3 WEG 2002:** „Werden für eine solche Änderung auch Wohnungseigentums- oder
  Zubehörobjekte anderer Wohnungseigentümer in Anspruch genommen, so muss überdies der betroffene
  Wohnungseigentümer der Änderung nur zustimmen, wenn sie keine wesentliche und dauernde Beeinträchtigung
  seines Wohnungseigentums zur Folge hat und sie ihm bei billiger Abwägung aller Interessen zumutbar ist.
  Der Wohnungseigentümer, der die Änderung durchführt, hat den beeinträchtigten Wohnungseigentümer
  angemessen zu entschädigen.“
* **§ 16 Abs 5 WEG 2002:** „In den Fällen der barrierefreien Ausgestaltung eines Wohnungseigentumsobjekts
  oder von allgemeinen Teilen der Liegenschaft, der Anbringung einer Vorrichtung zum Langsamladen eines
  elektrisch betriebenen Fahrzeugs, der Anbringung einer Solaranlage an einem als Reihenhaus oder
  Einzelgebäude errichteten Wohnungseigentumsobjekt, der Anbringung einer steckerfertigen
  Photovoltaik-Kleinsterzeugungsanlage am Balkon oder an der Terrasse, der Anbringung von sich in das
  Erscheinungsbild des Hauses harmonisch einfügenden Vorrichtungen zur Beschattung eines
  Wohnungseigentumsobjekts sowie des Einbaus von einbruchsicheren Türen gilt die Zustimmung eines
  Wohnungseigentümers als erteilt, wenn er von der geplanten Änderung durch Übersendung auf die in § 24
  Abs. 5 bestimmte Weise verständigt worden ist und der Änderung nicht innerhalb von zwei Monaten nach
  Zugang der Verständigung widerspricht. In der Verständigung muss die geplante Änderung klar und
  verständlich beschrieben und müssen die Rechtsfolgen des Unterbleibens eines Widerspruchs genannt
  werden. Ein Widerspruch muss dem die Änderung anstrebenden Wohnungseigentümer auf Papier oder in
  dauerhaft speicherbarer elektronischer Form übermittelt werden. Eine wesentliche und dauernde
  Beeinträchtigung seines Wohnungseigentums- oder Zubehörobjekts muss ein Wohnungseigentümer allerdings
  auch dann nicht dulden, wenn er einen Widerspruch unterlassen hat.“
* **§ 16 Abs 6 WEG 2002:** „Hat eine Änderung, für die auch allgemeine Teile der Liegenschaft in Anspruch
  genommen wurden (Abs. 2 Z 2), im Weiteren höhere Kosten für die Erhaltung dieser allgemeinen Teile zur
  Folge, so hat der Wohnungseigentümer die durch seine Änderung verursachten Mehrkosten zu tragen.“
* **§ 16 Abs 8 WEG 2002:** „Ein Wohnungseigentümer, der in seiner Garage oder an seinem Abstellplatz für
  ein Kraftfahrzeug eine einzelne Vorrichtung zum Laden eines elektrisch betriebenen Fahrzeugs angebracht
  hat, muss deren Nutzung nach Inbetriebnahme einer gemeinsamen Elektro-Ladeanlage unterlassen, wenn die
  Eigentümergemeinschaft dies auf Grundlage eines darüber gefassten Beschlusses von ihm verlangt und die
  elektrische Versorgung der Liegenschaft durch eine Beteiligung an der gemeinsamen Anlage besser genützt
  werden kann als durch die weitere Nutzung der Einzelladestation; diese Unterlassungspflicht tritt aber
  frühestens fünf Jahre nach Errichtung der Einzelladestation ein.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WEG §16"` (Justiz) und am 23. Dezember 2026 die Volltextsuche der Justiz im RIS nach
‚Langsamladen‘ (3 Treffer), ‚Ladestation‘ (17), ‚Wallbox‘ (6) und ‚Photovoltaikanlage‘ (67; gesichtet nach Wohnungseigentumsrecht,
nicht alle gelesen). Zur Zustimmungsfiktion fand sich kein Rechtssatz. Zum Anschlussvorbehalt:
* **OGH 5 Ob 158/23f, 9. 11. 2023 (Zurückweisungsbeschluss), Rn 8, zur Wallbox:** Der Wortlaut der ‚Gegenausnahme einer (zumutbaren)
  Anschlussmöglichkeit‘ ist eindeutig. ECLI:AT:OGH0002:2023:0050OB00158.23F.1109.000: »Eine bisher nur von der Mehrheit der Mit- und Wohnungseigentümer beschlossene Errichtung einer Gemeinschaftsanlage ist keine „bestehende Einrichtung“, an die ein Anschluss erfolgen könnte.«
  Ob die beschlossene Anlage nach Z 1 schutzwürdige Interessen der anderen beeinträchtigen kann, hat der OGH nicht geprüft (Rn 10).
  Das Modell führt die Aussage zum Anschluss in `anschlussNichtMoeglich`.
* **OGH 5 Ob 152/23y, 19. 10. 2023 (ECLI:AT:OGH0002:2023:0050OB00152.23Y.1019.000), Rn 11:** Eine einphasige Wallbox mit
  3,68 kW ist ‚Langsamladen‘ im Sinn der Privilegierung (im Revisionsrekurs nicht bestritten; Zurückweisungsbeschluss). Eine Obergrenze sagt die Entscheidung damit nicht; `langsam` bleibt Eingabe.
* **RS0132948 (OGH 5 Ob 173/19f, 18. 12. 2019, zur früheren Fassung ohne eigene Regel für das Langsamladen):**
  ECLI:AT:OGH0002:2019:RS0132948: »Maßnahmen wie die Verlegung einer Elektroleitung samt Errichtung einer Wallbox in einer technisch einer Steckdose vergleichbaren Ausführung (hier: zur Ermöglichung einphasigen Ladens mit maximal 3,7 kW) sind als privilegierte Verlegung einer Stromleitung samt ähnlicher Einrichtung iSd § 16 Abs 2 Z 2 zweiter Satz WEG 2002 anzusehen«
  Was die Wahl der Art ausmacht, zeigt `ladestation_als_leitung`.
* **RS0083236** (ECLI:AT:OGH0002:1984:RS0083236, zuletzt 2026, zu WEG 1975 § 13 Abs 2 Z 1 und WEG 2002 § 16 Abs 2): »Nicht jede Beeinträchtigung von Interessen der Miteigentümer steht der Änderung entgegen,
  sondern nur eine wesentliche Beeinträchtigung, die die Interessen der anderen Miteigentümer am
  Unterbleiben der Änderung so schutzwürdig erscheinen lässt, dass das Verfügungsrecht des
  Wohnungseigentümers über Änderung der im Wohnungseigentum stehenden Räumlichkeit hat zurückzustehen.«
  Das Modell macht daraus den Parameter `keineSchaedigung` (keine Schädigung und keine schutzwürdige
  Beeinträchtigung); wann sie vorliegt, bleibt Wertung.

## Materialien

Die Regierungsvorlage und die Begründung des Abänderungsantrags nennen die Bedingung im Schlussteil des zweiten Satzes (im Folgenden ‚Schlusssatz‘; „sofern der Anschluss …“,
Zitat oben) für die Ladevorrichtung und für die Photovoltaikanlage (Issue #871). Materialien sind Auslegungsbehelf, keine Rechtsprechung. Für die
Wallbox sagt es auch der OGH (Abschnitt „Rechtsprechung“).

* **WEG-Novelle 2022 (BGBl. I Nr. 222/2021), ErläutRV 1174 BlgNR XXVII. GP, Erläuterungen ‚Zu § 16 Abs. 2 Z 2‘:** ‚In diese
  Privilegierung soll nun die Anbringung einer Vorrichtung zum Langsamladen eines elektrisch betriebenen Fahrzeugs aufgenommen
  werden, sofern der Anschluss an eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist.‘ Und unter Punkt 4 nennt sie als
  ‚erforderlichen Anforderungen (Langsamladen, Anschluss an eine bestehende Einrichtung nicht möglich oder nicht zumutbar)‘; Punkt 5: Andere
  Ladestationen können die allgemeinen Voraussetzungen der Z 2 erfüllen, das ist dann im Einzelfall zu prüfen. Sie erwähnt auch,
  dass OGH 5 Ob 173/19f (zur früheren Fassung) eine Wallbox mit höchstens 3,7 kW als Verlegung einer Stromleitung eingeordnet hat (dass dafür
  keine Anschlussbedingung gilt, ist unser Schluss aus dem Wortlaut), und nennt das einen ‚Ansatzpunkt‘ für das ‚Langsamladen‘. Eine Grenze sind die 3,7 kW nicht (Punkt 2): ‚Doch ist der Begriff des
  „Langsamladens“ keineswegs auf einphasiges Laden beschränkt‘; 5,5 kW fallen danach eindeutig darunter, 22 kW nicht und ‚wohl auch nicht‘ 11 kW. **Lesart:** Seit der Novelle gilt
  für Ladevorrichtungen die eigene Regel mit Bedingung; ob daneben eine solche Wallbox noch unter die Stromleitungen
  (`Art.leitungenOderHeizung`) fällt, entscheidet das Modell nicht: Der Aufrufer wählt die Art.
* **BGBl. I Nr. 92/2024 (Abänderungsantrag zum Ausschussbericht 2623 BlgNR XXVII. GP, Stenographisches Protokoll der 274. Sitzung des
  Nationalrates, S. 250 ff, Begründung ‚Zu Z 1 (§ 16 Abs. 2)‘):** ‚Die Privilegierung besteht im Übrigen nur, „sofern der Anschluss an
  eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist“.‘ Sie nennt als Beispiel eine bestehende Gemeinschaftsanlage;
  außerdem darf die Photovoltaikanlage nicht größer sein, als es die Versorgung des Wohnungseigentumsobjekts erfordert.

## Geltungsbeginn

Das Modell rechnet mit der geltenden Fassung. § 16 Abs 2 bis 8 in der Fassung der WEG-Novelle 2022 gilt seit 1. Jänner 2022 (§ 58g Abs 1),
die Photovoltaik am Balkon und die steckerfertige Anlage (§ 16 Abs 2 und 5 in der Fassung BGBl. I Nr. 92/2024) seit 1. September 2024
(§ 58h). Abs 8 (Unterlassung der Einzelladestation) gilt nur für Stationen, die nach dem 31. Dezember 2021 errichtet werden
(§ 58g Abs 3; `WEG.UebergangNovelle2022.ladestation58g`, `muss_unterlassen` allein prüft das nicht). Für frühere Sachverhalte ist das Modell nicht gemacht.

## Befunde

* **Wallbox ohne Widerspruch gilt als zugestimmt (`wallbox_fiktion`):** Wer eine Vorrichtung zum
  Langsamladen anbringen will, schickt jedem anderen Wohnungseigentümer eine Verständigung mit klarer
  Beschreibung und dem Hinweis auf die Rechtsfolge. Widerspricht jemand nicht binnen zwei Monaten nach
  Zugang, gilt seine Zustimmung als erteilt. Fehlt der Hinweis oder die Übersendung, beginnt die Frist
  nicht (`verstaendigung_mangel`). Endet die Frist an einem Samstag, Sonntag oder Feiertag, läuft sie bis zum nächsten Werktag
  (§ 903 ABGB, Art 5 EuFrÜb, **Anwendung**; `widerspruchsfrist_ueber_freie_tage`); hängt das am Karfreitag, ist es offen.
* **Der Widerspruch muss rechtzeitig und in Form kommen (`widerspruch_zu_spaet`):** Ein Widerspruch nach
  zwei Monaten oder ein mündlicher Widerspruch hindert die Fiktion nicht.
* **Auch ohne Widerspruch nicht jede Beeinträchtigung (`fiktion_wirkt_nicht_gegen_wesentliche`):** Eine
  wesentliche und dauernde Beeinträchtigung des eigenen Wohnungseigentums- oder Zubehörobjekts muss
  niemand dulden. Das Modell gibt die Fiktion deshalb nur als „Zustimmung gilt“ wieder, aber nicht als
  „darf bauen“ (`ausgang`).
* **Eine nur beschlossene Gemeinschaftsanlage steht der ‚jedenfalls‘-Regel nicht entgegen (OGH 5 Ob 158/23f):** Sie ist keine
  bestehende Einrichtung. Ob sie nach Z 1 gegen die Wallbox spricht, ließ der OGH offen (Rn 10).
* **Kein Vorrang beim Gericht, wenn ein Anschluss möglich und zumutbar ist (`anschluss_vorhanden_kein_jedenfalls`,
  `wallbox_anschluss_moeglich`):** Die Ladevorrichtung zum Langsamladen und die Photovoltaikanlage am Balkon sind nur dann „jedenfalls“
  privilegiert, wenn der Anschluss an eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist. Sonst braucht die
  Ersetzung der Zustimmung die Übung des Verkehrs oder ein wichtiges Interesse. Die Zustimmungsfiktion des Abs 5 nennt diese
  Bedingung nicht: Bei der Ladevorrichtung zum Langsamladen (und der steckerfertigen Kleinsterzeugungsanlage, nicht bei jeder
  Photovoltaikanlage) gilt auch dann als zustimmend, wer ordnungsgemäß verständigt wurde und nicht binnen zwei Monaten widerspricht
  (`wallbox_anschluss_moeglich`, `vorbehalt_grenzen`).
* **Nur Langsamladen, nicht Schnellladen (`schnellladen_keine_fiktion`):** Die Fiktion und die
  Vorzugsregel des Abs 2 Z 2 betreffen „Langsamladen“; eine Vorrichtung zum Schnellladen hat sie nicht.
  Was „Langsamladen“ ist, sagt der Wortlaut nicht; das Modell nimmt es als Parameter `langsam`.
* **Ohne Fiktion bleibt das Gericht (`wallbox_ersetzbar`):** Widerspricht jemand, braucht die Änderung
  die Zustimmung; das Gericht kann sie ersetzen, wenn die Änderung weder schädigt noch Interessen
  beeinträchtigt, sie der Übung des Verkehrs entspricht, einem wichtigen Interesse dient oder (hier) zum
  Langsamladen „jedenfalls“ nicht verweigert werden darf, weil kein Anschluss an eine bestehende Einrichtung möglich und zumutbar ist.
* **Mehrkosten trägt der Änderer, nur bei allgemeinen Teilen (`mehrkosten_nur_bei_allgemeinen_teilen`).**
* **Fünf Jahre Schutz für die Einzelladestation (`einzelladestation_fuenf_jahre`):** Vor Ablauf von fünf
  Jahren nach Errichtung muss niemand seine Einzelladestation zugunsten einer gemeinsamen Ladeanlage
  aufgeben, auch wenn ein Beschluss gefasst ist und die gemeinsame Anlage läuft.

## Wertungen (AP 177)

Die Wertungen ‚Beeinträchtigung schutzwürdiger Interessen möglich‘ (`beeintraechtigungMoeglich`, Abs 2 Satz 2), ‚keine Schädigung
und keine Beeinträchtigung schutzwürdiger Interessen‘ (`keineSchaedigung`, Abs 2 Satz 3 Z 1), „wesentliche und dauernde
Beeinträchtigung“ (`wesentlichUndDauernd`, Abs 2 Z 3), „zumutbar“ (`zumutbar`, Abs 2 Z 3: dem Betroffenen bei billiger Abwägung
aller Interessen zumutbar) und „klar und verständlich beschrieben“ (`beschreibungKlar`, Abs 5 Satz 2) sind vom Typ
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`), früher `Bool := true` beziehungsweise `Bool := false`. Die Voreinstellung ist
jeweils `offen`, nie `ja` oder `nein`: Wer sie nicht angibt, hat sie nicht entschieden. `ersetzbarW` rechnet die Ersetzbarkeit nach
Kleene (`ja`, `nein`, `offen`); eine Bool-Funktion „ersetzbar“ gibt es nicht mehr, weil `false` bei offener Wertung wie „nicht
ersetzbar“ gelesen würde. Ebenso rechnet `zustimmungGiltW` die Zustimmung eines Miteigentümers nach Kleene (vor Ablauf der
Zweimonatsfrist ergibt `verstaendigungOffen` bereits `nein`, weil die Fiktion dann bei keiner Entscheidung von `beschreibungKlar`
greift; erst nach Fristablauf `offen`). `zustimmung` hat die Offen-Ausgänge `Zustimmung.erforderlichkeitOffen` (bei offenem
`beeintraechtigungMoeglich`) und `erforderlichErsetzungOffen` (bei `beeintraechtigungMoeglich = ja` und offenem `keineSchaedigung`,
`wesentlichUndDauernd` oder `zumutbar`); `fiktion` hat `verstaendigungOffen` (bei offenem `beschreibungKlar`) und `widerspruchsfristOffen` (Karfreitag); `ausgang` hat
`Ausgang.erforderlichkeitOffen`, `fiktionOffen` (nach Ablauf der Frist oder am Karfreitag-Ende) und `ersetzungOffen`. Steht schon bei offenen Wertungen ein
bestimmtes Ergebnis fest, bleibt es bei jeder Verfeinerung der offenen Wertungen gleich (`ersetzbarW_bestimmt_bleibt`,
`ersetzbarW_bleibt`, `zustimmung_bestimmt_bleibt`, `fiktion_bestimmt_bleibt`, `ausgang_bestimmt_bleibt`).
Auch das wichtige Interesse (`wichtigesInteresse`, Abs 2 Z 2) ist seit AP 209c eine `Wertung` mit Voreinstellung `offen`
(früher `Bool := false`); `z2Wertung` verknüpft es nach Kleene („oder“) mit den übrigen Wegen der Z 2 (keine allgemeinen Teile,
Übung des Verkehrs, „jedenfalls“-Regel): Steht einer fest, ist Z 2 erfüllt, auch bei offenem wichtigem
Interesse (`wichtiges_interesse_offen`).
Seit AP 209c Gruppe 7 sind auch ‚entspricht der Übung des Verkehrs‘ (`uebungDesVerkehrs`, Abs 2 Z 2, unbestimmter
Rechtsbegriff) und ‚Anschluss an eine bestehende Einrichtung nicht zumutbar‘ (`anschlussUnzumutbar`, Schlusssatz der Z 2)
Wertungen mit Voreinstellung `offen`. Die Bedingung des Schlusssatzes („nicht möglich oder nicht zumutbar“) gilt nach den
Materialien für die Ladevorrichtung und die Photovoltaikanlage am Balkon ebenso wie für den Rundfunkempfang (Issue #871,
Abschnitt „Materialien“). Die Tatsache „technisch nicht möglich“ ist beim Rundfunkempfang Pflichtangabe der Art
(`Art.rundfunkEmpfang (anschlussUnmoeglich : Bool)`, Issue #853); für Ladestation und Photovoltaik steht sie im Feld
`Aenderung.ladePvAnschlussUnmoeglich`, das ohne Angabe `offen` ist (nie still „möglich“ oder „unmöglich“). `z2Wertung` ist ein
Kleene-„oder“ aus der Tatsachenseite (keine allgemeinen Teile), den Wertungen `uebungDesVerkehrs` und `wichtigesInteresse` und dem
„jedenfalls“-Zweig (`Aenderung.jedenfallsW`); jede Wertung kommt höchstens einmal vor.
Damit ist `ersetzbarW` ein read-once-Ausdruck seiner Wertungen und exakt (`ersetzbarW_monoton_exakt`, Issue #807): Die
Ersetzbarkeit ist genau dann offen, wenn zwei Verfeinerungen der Wertungen verschieden ausgehen (`Verfeinerbar`-Instanz auf
`Aenderung`). Auch `Zustimmung` trägt eine (zweistufige) `Verfeinerbar`-Instanz, und `zustimmung` ist monoton, exakt und
vollständig (`zustimmung_monoton_exakt`, `zustimmung_offen_gdw`, `zustimmung_vollstaendig`, Issue #856). Bei entschiedenen
Wertungen ist `z2Wertung` entschieden (`z2Wertung_entschieden`). Die übrigen
Felder von `Aenderung` bleiben `Bool` mit Voreinstellung `false` (`allgemeineTeile` und `fremdeObjekte` als Tatsachen;
beide wirken ohne Angabe **zugunsten** der Ersetzbarkeit: Z 2 und Z 3 sind dann nicht zu prüfen. Wer allgemeine Teile oder fremde
Objekte in Anspruch nimmt, muss es angeben; Folgekandidaten). Bei `Verstaendigung` bleiben die Verfahrenstatsachen
`uebersandt` und `rechtsfolgenGenannt` `Bool := true` (ohne gegenteilige Angabe in Richtung `zustimmungFingiert`), bei `Widerspruch`
bleibt `formgerecht` `Bool := true` (konservativ gegen `zustimmungFingiert`).

## Nicht modelliert

* Beim Rundfunkempfang „nach dem Stand der Technik notwendig“; bei der Photovoltaikanlage am Balkon die Bemessung nach dem
  Versorgungsbedarf (die Arten `pvAnlageBalkon` und `pvSteckerfertig` setzen eine passend bemessene Anlage voraus).
* Alle anderen Änderungen im Einzelnen: die Frage, ob eine Beeinträchtigung „möglich“, „schutzwürdig“,
  „wesentlich und dauernd“ oder „zumutbar“ ist, die Übung des Verkehrs und das wichtige Interesse
  (Parameter), die angemessene Entschädigung (Abs 2 Z 3 Satz 2), die behördliche Mitwirkung (Abs 3),
  Änderungen im Bestand aneinandergrenzender Objekte und Zubehörobjekte (Abs 4), Wartung und Betreten
  (Abs 7) und die Rechtsfolgen bei eigenmächtiger Änderung.
* Das Verfahren der Ersetzung der Zustimmung (außerstreitig, § 52 Abs 1 Z 2) und ob die Zustimmung
  nach Abs 2 Satz 3 vor dem Bau eingeholt oder ersetzt sein muss.
* Die Vorrangregel der gemeinsamen Ladeanlage (Abs 8) im Einzelnen (Inbetriebnahme, „besser genützt“ als
  Parameter), die Kostenverteilung der gemeinsamen Anlage (§ 32), die Förderungen.
* Ob die Übermittlung des Widerspruchs oder der Zugang beim Änderer entscheidet (das Modell nimmt den Tag der Übermittlung; der
  Wortlaut sagt nur, der Widerspruch müsse in bestimmter Form „übermittelt“ werden).
* Die Hemmung von Fristen im Frühjahr 2020; ein Zugang vor dem Jahr 2000 gibt `offen`.
* Die Zugangsregeln der Verständigung (§ 24 Abs 5: Anschrift, Zustellanschrift; `uebersandt` ist ein
  Parameter) und die steckerfertigen Anlagen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 WEG 2002, OGH RS0083236 | `anschluss_vorhanden_kein_jedenfalls`, `wallbox_anschluss_moeglich`, `vorbehalt_grenzen`, `wallbox_fiktion`, `widerspruch_zu_spaet`, `schnellladen_keine_fiktion`, `widerspruch_verhindert_fiktion`, `fiktion_nie_vor_fristablauf`, `einzelladestation_fuenf_jahre`, `ersetzbarW_bestimmt_bleibt`, `zustimmung_bestimmt_bleibt`, `fiktion_bestimmt_bleibt`, `ausgang_bestimmt_bleibt`, `ersetzbarW_exakt`, `widerspruchsfrist_ueber_freie_tage`, `wallbox_ausgang_karfreitag`

namespace AustrianLawLean.WEG.Aenderung

open Frist
open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender Ende argKalender)

/-! ## Arten der Änderung -/

/-- Die Arten von Änderungen, an die § 16 Abs 2 Z 2 und Abs 5 besondere Rechtsfolgen knüpft. -/
inductive Art where
  /-- Barrierefreie Ausgestaltung eines Wohnungseigentumsobjekts oder allgemeiner Teile
      (Abs 2 Z 2, Abs 5). -/
  | barrierefrei
  /-- Strom-, Gas-, Wasser-, Fernsprechleitungen, Beheizungsanlagen und ähnliche Einrichtungen,
      Wasserentnahmestelle oder Klosett (Abs 2 Z 2). Ohne Anschlussbedingung: Eine Wallbox ist mit `ladestation` einzugeben,
      sonst entfällt die Bedingung (`ladestation_als_leitung`; RS0132948 betraf die frühere Fassung). -/
  | leitungenOderHeizung
  /-- Ladestation für ein Elektrofahrzeug. `langsam`: Es ist eine Vorrichtung zum Langsamladen
      (Abs 2 Z 2, Abs 5); ob das auf eine Wallbox zutrifft, sagt der Wortlaut nicht. -/
  | ladestation (langsam : Bool)
  /-- Photovoltaikanlage am Balkon oder an der Terrasse zur Versorgung des Wohnungseigentumsobjekts
      (Abs 2 Z 2). -/
  | pvAnlageBalkon
  /-- Einrichtungen für Rundfunkempfang und digitale Dienstleistungen (Abs 2 Z 2). `anschlussUnmoeglich`: Der Anschluss an
      eine bestehende Einrichtung ist technisch nicht möglich (Tatsache; seit AP 209c Gruppe 8, Issue #853, **Pflichtangabe**
      der Art). -/
  | rundfunkEmpfang (anschlussUnmoeglich : Bool)
  /-- Solaranlage an einem Reihenhaus oder Einzelgebäude (Abs 5). -/
  | solaranlageReihenhaus
  /-- Steckerfertige Photovoltaik-Kleinsterzeugungsanlage am Balkon oder an der Terrasse (Abs 5). -/
  | pvSteckerfertig
  /-- Sich harmonisch einfügende Vorrichtungen zur Beschattung (Abs 5). -/
  | beschattung
  /-- Einbruchsichere Türen (Abs 5). -/
  | einbruchsichereTuer
  /-- Jede andere Änderung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 16 Abs 5: Für diese Änderungen gilt die Zustimmungsfiktion. Das Schnellladen ist nicht
    dabei. -/
def fiktionsfaehig : Art → Bool
  | .barrierefrei => true
  | .ladestation langsam => langsam
  | .solaranlageReihenhaus => true
  | .pvSteckerfertig => true
  | .beschattung => true
  | .einbruchsichereTuer => true
  | _ => false

/-- § 16 Abs 2 Z 2: Die Art ist eine der Änderungen, für die der zweite Satz eine „jedenfalls“-Regel enthält (beim
    Laden nur das Langsamladen). Ob der Vorbehalt des Schlusssatzes erfüllt ist, sagt diese Funktion nicht (`Aenderung.jedenfallsW`).
    Die steckerfertige Kleinsterzeugungsanlage am Balkon ist eine Photovoltaikanlage am Balkon im Sinn des Satzes; das ist
    Anwendung (Lehre), der Wortlaut nennt sie in Abs 2 nicht eigens. -/
def Art.privilegiert : Art → Bool
  | .barrierefrei => true
  | .leitungenOderHeizung => true
  | .ladestation langsam => langsam
  | .pvAnlageBalkon => true
  | .pvSteckerfertig => true
  | .rundfunkEmpfang _ => true
  | _ => false

/-- § 16 Abs 2 Z 2, Schlussteil des zweiten Satzes („sofern der Anschluss an eine bestehende Einrichtung nicht möglich oder nicht zumutbar ist“):
    Für diese Arten steht die „jedenfalls“-Regel unter dem Vorbehalt. Für Rundfunkempfang folgt das aus dem Wortlaut, für
    Ladevorrichtung und Photovoltaikanlage aus den Materialien (Abschnitt „Materialien“); die ersten Arten des zweiten Satzes
    (Leitungen, Barrierefreiheit) stehen nicht darunter. -/
def Art.anschlussVorbehalt : Art → Bool
  | .ladestation _ => true
  | .pvAnlageBalkon => true
  | .pvSteckerfertig => true
  | .rundfunkEmpfang _ => true
  | _ => false

/-! ## Zustimmung (Abs 2) -/

/-- Eine geplante Änderung. Die Wertungen sind Parameter. `beeintraechtigungMoeglich`, `keineSchaedigung`,
    `uebungDesVerkehrs`, `wichtigesInteresse`, `anschlussUnzumutbar`, `wesentlichUndDauernd` und `zumutbar` sind vom Typ
    `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen` (nicht entschieden; früher `Bool := true` beziehungsweise
    `Bool := false`). -/
structure Aenderung where
  art : Art
  /-- Abs 2 Satz 2: Eine Beeinträchtigung schutzwürdiger Interessen anderer Wohnungseigentümer ist
      möglich (Wertung; Voreinstellung `offen`, nicht entschieden). -/
  beeintraechtigungMoeglich : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 2 Satz 3 Z 1: Keine Schädigung des Hauses, keine Beeinträchtigung schutzwürdiger Interessen
      (auch der äußeren Erscheinung), keine Gefahr für Personen oder Sachen (Wertung; Voreinstellung
      `offen`, nicht entschieden). -/
  keineSchaedigung : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 2 Satz 3 Z 2: Allgemeine Teile der Liegenschaft werden in Anspruch genommen. -/
  allgemeineTeile : Bool := false
  /-- Z 2: Die Änderung entspricht der Übung des Verkehrs (unbestimmter Rechtsbegriff, Wertung; Voreinstellung `offen`, nicht
      entschieden; seit AP 209c Gruppe 7 `Wertung`, früher `Bool := false`; zählt nur bei allgemeinen Teilen). -/
  uebungDesVerkehrs : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2: Die Änderung dient einem wichtigen Interesse des Wohnungseigentümers (unbestimmter Rechtsbegriff, Wertung;
      Voreinstellung `offen`, nicht entschieden; seit AP 209c `Wertung`, früher `Bool := false`; zählt nur bei
      allgemeinen Teilen). -/
  wichtigesInteresse : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2 Schlusssatz: Der Anschluss an eine bestehende Einrichtung ist nicht zumutbar (unbestimmter Rechtsbegriff, Wertung;
      Voreinstellung `offen`, nicht entschieden; zählt nur bei den Arten mit `Art.anschlussVorbehalt`; neu seit AP 209c Gruppe 7,
      früher mit dem Feld `anschlussUnmoeglich` vermengt). -/
  anschlussUnzumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3: Wohnungseigentums- oder Zubehörobjekte anderer Wohnungseigentümer werden in Anspruch
      genommen. -/
  fremdeObjekte : Bool := false
  /-- Z 3: Die Änderung beeinträchtigt das Wohnungseigentum des Betroffenen wesentlich und dauernd
      (Wertung; Voreinstellung `offen`, nicht entschieden; zählt nur bei fremden Objekten). -/
  wesentlichUndDauernd : Grundlagen.Wertung.Wertung := .offen
  /-- Z 3: Die Änderung ist dem Betroffenen bei billiger Abwägung aller Interessen zumutbar (Wertung; Voreinstellung `offen`,
      nicht entschieden; zählt nur bei fremden Objekten). -/
  zumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Z 2 Schlusssatz (Ladestation, Photovoltaik am Balkon): Der Anschluss an eine bestehende Einrichtung ist nicht möglich
      (Tatsache; `offen`, wenn nicht angegeben). Beim Rundfunkempfang steht die Tatsache in der Art, das Feld zählt dort nicht. -/
  ladePvAnschlussUnmoeglich : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Verfeinerung einer `Aenderung`: alle Tatsachenfelder stimmen überein, und jede der acht Wertungen
    (`beeintraechtigungMoeglich`, `keineSchaedigung`, `uebungDesVerkehrs`, `wichtigesInteresse`, `wesentlichUndDauernd`,
    `zumutbar`, `anschlussUnzumutbar`, `ladePvAnschlussUnmoeglich`) wird im Sinn von
    `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert. -/
def Aenderung.Verfeinert (a a' : Aenderung) : Prop :=
  a.art = a'.art ∧
  a.allgemeineTeile = a'.allgemeineTeile ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.uebungDesVerkehrs a'.uebungDesVerkehrs ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.wichtigesInteresse a'.wichtigesInteresse ∧
  a.fremdeObjekte = a'.fremdeObjekte ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.beeintraechtigungMoeglich a'.beeintraechtigungMoeglich ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.keineSchaedigung a'.keineSchaedigung ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.wesentlichUndDauernd a'.wesentlichUndDauernd ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.zumutbar a'.zumutbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.anschlussUnzumutbar a'.anschlussUnzumutbar ∧
  Grundlagen.Wertung.Wertung.Verfeinert a.ladePvAnschlussUnmoeglich a'.ladePvAnschlussUnmoeglich

/-- § 16 Abs 2 Z 2 Schlusssatz als Wertung: „Anschluss an eine bestehende Einrichtung nicht möglich oder nicht zumutbar“,
    Kleene-„oder“ aus der Tatsache (beim Rundfunk in der Art, sonst `ladePvAnschlussUnmoeglich`) und `anschlussUnzumutbar`. -/
def Aenderung.anschlussW (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (match a.art with
      | .rundfunkEmpfang unmoeglich => Grundlagen.Wertung.Wertung.ofBool unmoeglich
      | _ => a.ladePvAnschlussUnmoeglich)
    a.anschlussUnzumutbar

/-- § 16 Abs 2 Z 2 zweiter Satz: Gilt die „jedenfalls“-Regel? `nein` für Arten ohne sie (auch Schnellladen), `ja`
    für die unbedingt privilegierten, sonst die Antwort auf den Vorbehalt (`anschlussW`). -/
def Aenderung.jedenfallsW (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  if a.art.privilegiert then (if a.art.anschlussVorbehalt then a.anschlussW else .ja) else .nein

/-- Z 2 als Wertung: Kleene-„oder“ aus der Tatsachenseite (keine allgemeinen Teile: `ja`), den Wertungen `uebungDesVerkehrs`
    und `wichtigesInteresse` und der „jedenfalls“-Regel (`jedenfallsW`). Ein bestimmtes `ja` schlägt die offenen Wertungen
    („feststehend schlägt offen“); sonst ist Z 2 `nein`, wenn alle `nein` sind, und sonst `offen`. -/
def z2Wertung (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.oder
    (Grundlagen.Wertung.Wertung.ofBool (!a.allgemeineTeile))
    (Grundlagen.Wertung.Wertung.oder a.uebungDesVerkehrs
      (Grundlagen.Wertung.Wertung.oder a.wichtigesInteresse a.jedenfallsW))

/-- Hilfssatz: Die „jedenfalls“-Regel ist monoton in den offenen Wertungen. -/
private theorem jedenfallsW_mono {a a' : Aenderung} (hart : a.art = a'.art)
    (hunz : Grundlagen.Wertung.Wertung.Verfeinert a.anschlussUnzumutbar a'.anschlussUnzumutbar)
    (hum : Grundlagen.Wertung.Wertung.Verfeinert a.ladePvAnschlussUnmoeglich a'.ladePvAnschlussUnmoeglich) :
    Grundlagen.Wertung.Wertung.Verfeinert a.jedenfallsW a'.jedenfallsW := by
  have h : Grundlagen.Wertung.Wertung.Verfeinert a.anschlussW a'.anschlussW := by
    unfold Aenderung.anschlussW
    rw [← hart]
    refine Grundlagen.Wertung.Wertung.oder_mono ?_ hunz
    split <;> first | exact hum | exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  unfold Aenderung.jedenfallsW
  rw [← hart]
  split
  · split
    · exact h
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (entschiedene Eingaben):** Sind Übung des Verkehrs, wichtiges Interesse, Zumutbarkeit und die
    Unmöglichkeit des Anschlusses entschieden, ist `z2Wertung` entschieden. -/
theorem z2Wertung_entschieden (a : Aenderung) (h : a.wichtigesInteresse ≠ .offen) (hu : a.uebungDesVerkehrs ≠ .offen)
    (hz : a.anschlussUnzumutbar ≠ .offen) (hm : a.ladePvAnschlussUnmoeglich ≠ .offen) : z2Wertung a ≠ .offen := by
  have hj : a.jedenfallsW ≠ .offen := by
    have han : a.anschlussW ≠ .offen := by
      unfold Aenderung.anschlussW
      cases hz' : a.anschlussUnzumutbar <;> cases hm' : a.ladePvAnschlussUnmoeglich <;> split <;>
        (try rename_i b _; try cases b) <;> simp_all [Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]
    unfold Aenderung.jedenfallsW
    split
    · split
      · exact han
      · decide
    · decide
  unfold z2Wertung
  revert h hu hj
  generalize a.jedenfallsW = j
  cases a.uebungDesVerkehrs <;> cases a.wichtigesInteresse <;> cases j <;> cases a.allgemeineTeile <;>
    simp [Grundlagen.Wertung.Wertung.oder, Grundlagen.Wertung.Wertung.ofBool]

/-- Z 3 als Wertung: ohne fremde Objekte `ja`; sonst Kleene-„und“ aus `nicht wesentlichUndDauernd` und
    `zumutbar` (§ 16 Abs 2 Z 3: keine wesentliche und dauernde Beeinträchtigung und bei billiger Abwägung
    aller Interessen zumutbar). -/
def z3Wertung (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  if a.fremdeObjekte then
    Grundlagen.Wertung.Wertung.und (Grundlagen.Wertung.Wertung.nicht a.wesentlichUndDauernd) a.zumutbar
  else .ja

/-- § 16 Abs 2 Satz 3: Die Zustimmung darf nicht verweigert werden und kann gerichtlich ersetzt werden,
    wenn Z 1 (keine Schädigung), Z 2 (bei allgemeinen Teilen: Übung des Verkehrs, wichtiges Interesse
    oder eine der „jedenfalls“-Änderungen) und Z 3 (bei fremden Objekten: nicht wesentlich und dauernd
    beeinträchtigend und zumutbar) erfüllt sind.

    **Ehrlicher Ergebnistyp (AP 177):** Die Ersetzbarkeit der Zustimmung als `Wertung`: Kleene-„und“ aus
    Z 1 (`keineSchaedigung`), Z 2 (`z2Wertung`) und Z 3 (`z3Wertung` mit `wesentlichUndDauernd` und
    `zumutbar`). `offen` heißt: keine Voraussetzung ist verneint, aber mindestens eine der Wertungen
    `keineSchaedigung`, `wesentlichUndDauernd` oder `zumutbar` (letztere beide bei fremden Objekten) ist
    nicht entschieden. -/
def ersetzbarW (a : Aenderung) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und a.keineSchaedigung
    (Grundlagen.Wertung.Wertung.und (z2Wertung a) (z3Wertung a))

/-- **Satz (Monotonie von `ersetzbarW`):** Verfeinert `a'` die offenen Wertungen von `a`, so verfeinert
    `ersetzbarW a'` das Ergebnis `ersetzbarW a`. -/
theorem ersetzbarW_mono {a a' : Aenderung} (hv : a.Verfeinert a') :
    Grundlagen.Wertung.Wertung.Verfeinert (ersetzbarW a) (ersetzbarW a') := by
  rcases hv with ⟨hart, hallg, hueb, hwich, hfremd, _, hks, hwes, hzum, hunz, hum⟩
  unfold ersetzbarW
  apply Grundlagen.Wertung.Wertung.und_mono hks
  apply Grundlagen.Wertung.Wertung.und_mono
  · unfold z2Wertung
    simp only [hallg]
    exact Grundlagen.Wertung.Wertung.oder_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
      (Grundlagen.Wertung.Wertung.oder_mono hueb
        (Grundlagen.Wertung.Wertung.oder_mono hwich (jedenfallsW_mono hart hunz hum)))
  · unfold z3Wertung
    simp only [hfremd]
    split
    · exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.nicht_mono hwes) hzum
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _

/-- **Satz (bestimmt bleibt bestimmt):** Steht `ersetzbarW a` schon bei offenen Wertungen fest (`ja` oder
    `nein`), so bleibt das Ergebnis bei jeder Verfeinerung `a'` gleich. -/
theorem ersetzbarW_bestimmt_bleibt {a a' : Aenderung} (hv : a.Verfeinert a') (hb : ersetzbarW a ≠ .offen) :
    ersetzbarW a' = ersetzbarW a :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (ersetzbarW_mono hv) hb).symm

/-- **Satz (bestimmt bleibt bestimmt, `zumutbar`):** Steht die Ersetzbarkeit schon bei offener Wertung `zumutbar` fest (`ja` oder `nein`), so
    bleibt es bei jeder Entscheidung der Wertung dabei. Die Wertung muss dann nicht entschieden werden. -/
theorem ersetzbarW_bleibt (a : Aenderung) (w : Grundlagen.Wertung.Wertung) (h : a.zumutbar = .offen)
    (hb : ersetzbarW a ≠ .offen) : ersetzbarW { a with zumutbar := w } = ersetzbarW a :=
  ersetzbarW_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      by rw [h]; exact Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ hb

/-- Brauchen die anderen Wohnungseigentümer zuzustimmen? -/
inductive Zustimmung where
  /-- Abs 2 Satz 2: Eine Beeinträchtigung schutzwürdiger Interessen ist nicht möglich; die Änderung
      bedarf keiner Zustimmung. -/
  | nichtErforderlich
  /-- Die Zustimmung aller anderen ist nötig, darf aber nicht verweigert werden und kann gerichtlich
      ersetzt werden (Abs 2 Satz 3). -/
  | erforderlichErsetzbar
  /-- Die Zustimmung aller anderen ist nötig, und eine Verweigerung ist nicht ausgeschlossen. -/
  | erforderlichVerweigerbar
  /-- Die Zustimmung aller anderen ist nötig (`beeintraechtigungMoeglich = ja`), keine Voraussetzung der
      Z 1 bis Z 3 ist verneint, aber mindestens eine Wertung (`keineSchaedigung`, `wesentlichUndDauernd`
      oder `zumutbar` bei fremden Objekten) ist `offen` (AP 177). -/
  | erforderlichErsetzungOffen
  /-- Ob eine Beeinträchtigung schutzwürdiger Interessen möglich ist (`beeintraechtigungMoeglich`, Abs 2
      Satz 2), ist nicht entschieden (`offen`); damit steht nicht fest, ob eine Zustimmung überhaupt nötig
      ist (AP 177). -/
  | erforderlichkeitOffen
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 2 und 3. Bei `beeintraechtigungMoeglich = offen` liefert die Prüfung
    `Zustimmung.erforderlichkeitOffen`; bei `ja` und offenem `ersetzbarW` liefert sie
    `erforderlichErsetzungOffen`. -/
def zustimmung (a : Aenderung) : Zustimmung :=
  match a.beeintraechtigungMoeglich with
  | .nein => .nichtErforderlich
  | .offen => .erforderlichkeitOffen
  | .ja => match ersetzbarW a with
    | .ja => .erforderlichErsetzbar
    | .nein => .erforderlichVerweigerbar
    | .offen => .erforderlichErsetzungOffen

/-- **Satz (bestimmt bleibt bestimmt, `zustimmung`):** Ist `zustimmung a` weder
    `Zustimmung.erforderlichkeitOffen` noch `erforderlichErsetzungOffen`, so bleibt der Ausgang bei jeder
    Verfeinerung `a'` gleich. -/
theorem zustimmung_bestimmt_bleibt {a a' : Aenderung} (hv : a.Verfeinert a')
    (h1 : zustimmung a ≠ .erforderlichkeitOffen) (h2 : zustimmung a ≠ .erforderlichErsetzungOffen) :
    zustimmung a' = zustimmung a := by
  have hm := ersetzbarW_mono hv
  rcases hv with ⟨_, _, _, _, _, hbm, _, _, _, _, _⟩
  cases hbm0 : a.beeintraechtigungMoeglich with
  | offen =>
    exfalso; apply h1; simp [zustimmung, hbm0]
  | nein =>
    have hbm' : a'.beeintraechtigungMoeglich = .nein :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    simp [zustimmung, hbm0, hbm']
  | ja =>
    have hbm' : a'.beeintraechtigungMoeglich = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    cases he : ersetzbarW a with
    | offen =>
      exfalso; apply h2; simp [zustimmung, hbm0, he]
    | ja =>
      have he' : ersetzbarW a' = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he] using hm) (by decide)).symm
      simp [zustimmung, hbm0, hbm', he, he']
    | nein =>
      have he' : ersetzbarW a' = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he] using hm) (by decide)).symm
      simp [zustimmung, hbm0, hbm', he, he']

/-- Eine Ladestation für ein Elektrofahrzeug an einem Abstellplatz, die allgemeine Teile (Leitung durch
    die Garage) in Anspruch nimmt, schädigt nichts (`keineSchaedigung := ja`), eine Beeinträchtigung
    schutzwürdiger Interessen ist möglich (`beeintraechtigungMoeglich := ja`): Wenn sie zum Langsamladen
    ist und kein Anschluss an eine bestehende Einrichtung möglich ist, ist die Zustimmung ersetzbar. Ist sie zum Schnellladen und weder üblich noch wichtig, nicht (auch
    bei offener Schädigungswertung). Ist keine Beeinträchtigung möglich (`beeintraechtigungMoeglich := nein`),
    bedarf die Änderung keiner Zustimmung. -/
theorem wallbox_ersetzbar :
    zustimmung { art := .ladestation true, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .ja,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichVerweigerbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja } = .erforderlichVerweigerbar ∧
    zustimmung { art := .ladestation false, allgemeineTeile := true, wichtigesInteresse := .ja,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzbar ∧
    zustimmung { art := .sonstige, beeintraechtigungMoeglich := .nein } = .nichtErforderlich := by decide

/-- **Beispiel (offene Wertungen, AP 177):** Ohne Angabe der Wertungen (`{ art := .sonstige }`) bleibt
    `zustimmung` bei `Zustimmung.erforderlichkeitOffen` und `ersetzbarW` bei `offen`. Bei entschiedener
    Erforderlichkeit (`beeintraechtigungMoeglich := ja`) und offener Schädigungswertung (`keineSchaedigung := offen`)
    ist das Ergebnis `erforderlichErsetzungOffen`. Bei fremden Objekten ohne wesentliche und dauernde
    Beeinträchtigung (`wesentlichUndDauernd := nein`) und ohne Schädigung (`keineSchaedigung := ja`)
    entscheidet `zumutbar`; bleibt `wesentlichUndDauernd` offen, ergibt `zumutbar := ja` noch
    `erforderlichErsetzungOffen`, `zumutbar := nein` dagegen schon `erforderlichVerweigerbar`. -/
theorem zumutbar_offen_beispiel :
    let a0 : Aenderung := { art := .sonstige }
    let a1 : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja }
    let a2 : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja,
                            keineSchaedigung := .ja, fremdeObjekte := true,
                            wesentlichUndDauernd := .nein }
    zustimmung a0 = .erforderlichkeitOffen ∧ ersetzbarW a0 = .offen ∧
    zustimmung a1 = .erforderlichErsetzungOffen ∧ ersetzbarW a1 = .offen ∧
    zustimmung { a2 with zumutbar := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a2 with zumutbar := .nein } = .erforderlichVerweigerbar ∧
    zustimmung a2 = .erforderlichErsetzungOffen ∧ ersetzbarW a2 = .offen ∧
    zustimmung { a2 with wesentlichUndDauernd := .offen, zumutbar := .ja } = .erforderlichErsetzungOffen ∧
    zustimmung { a2 with wesentlichUndDauernd := .offen, zumutbar := .nein } = .erforderlichVerweigerbar := by decide

/-- **Beispiel (was bei offenen Wertungen feststeht, `nein`-Zweig, AP 177):** Beeinträchtigt die Änderung das
    Wohnungseigentum des Betroffenen wesentlich und dauernd (Z 3: `wesentlichUndDauernd := ja`) oder
    schädigt sie (Z 1: `keineSchaedigung := nein`) oder fehlt bei allgemeinen Teilen Z 2, ist die
    Zustimmung nicht ersetzbar (`nein`), gleich wie die übrigen offenen Wertungen (`keineSchaedigung`,
    `wesentlichUndDauernd` beziehungsweise `zumutbar`) ausfallen (`ersetzbarW_bestimmt_bleibt`). -/
theorem zumutbar_offen_bleibt_nein :
    let a : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja,
                           fremdeObjekte := true, wesentlichUndDauernd := .ja }
    ersetzbarW a = .nein ∧
    ersetzbarW { a with keineSchaedigung := .ja, zumutbar := .ja } = .nein ∧
    ersetzbarW { a with keineSchaedigung := .nein, zumutbar := .nein } = .nein ∧
    zustimmung a = .erforderlichVerweigerbar ∧
    ersetzbarW { art := .sonstige, keineSchaedigung := .nein } = .nein ∧
    ersetzbarW { art := .sonstige, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein } = .nein := by decide

/-- **Beispiel (was bei offener Wertung feststeht, `ja`-Zweig, AP 177):** Betrifft die Änderung keine fremden
    Objekte und schädigt sie nicht (`keineSchaedigung := ja`), ist die Zustimmung ersetzbar, gleich wie die
    Wertungen `wesentlichUndDauernd` und `zumutbar` ausfallen; sie zählen nur bei fremden Objekten (Z 3).
    Bei offener Wertung `zumutbar` steht das Ergebnis `ja` schon fest und bleibt bei jeder Entscheidung
    (`ersetzbarW_bleibt`). -/
theorem zumutbar_offen_bleibt_ja :
    let a : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ersetzbarW a = .ja ∧ ersetzbarW { a with zumutbar := .ja } = .ja ∧ ersetzbarW { a with zumutbar := .nein } = .ja ∧
    ersetzbarW { a with wesentlichUndDauernd := .ja } = .ja ∧
    zustimmung a = .erforderlichErsetzbar := by decide

/-- **Beispiel (wichtiges Interesse, AP 209c):** Bei einer Schnellladestation an allgemeinen Teilen (weder „jedenfalls“ noch
    üblich) hängt die Ersetzbarkeit am wichtigen Interesse: offen ergibt `erforderlichErsetzungOffen`, `ja`
    `erforderlichErsetzbar`, `nein` `erforderlichVerweigerbar`. Was schon feststeht, schlägt das offene wichtige Interesse:
    eine „jedenfalls“-Änderung (Langsamladen ohne möglichen Anschluss) und eine Änderung ohne allgemeine Teile sind auch bei offenem wichtigem
    Interesse ersetzbar, eine Schädigung (Z 1) macht die Zustimmung auch dann unersetzbar. -/
theorem wichtiges_interesse_offen :
    let a : Aenderung := { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    a.wichtigesInteresse = .offen ∧ z2Wertung a = .offen ∧ ersetzbarW a = .offen ∧
    zustimmung a = .erforderlichErsetzungOffen ∧
    zustimmung { a with wichtigesInteresse := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with wichtigesInteresse := .nein } = .erforderlichVerweigerbar ∧
    zustimmung { a with art := .ladestation true, ladePvAnschlussUnmoeglich := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with allgemeineTeile := false } = .erforderlichErsetzbar ∧
    zustimmung { a with uebungDesVerkehrs := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with keineSchaedigung := .nein } = .erforderlichVerweigerbar := by decide

/-- Die Änderung als Eingabe (Schnittstelle `Grundlagen.WertungSchnittstelle`, AP 209c Gruppe 7, Issue #807): `a'` verfeinert `a`
    im Sinn von `Aenderung.Verfeinert`; entschieden heißt: keine der acht Wertungen (`beeintraechtigungMoeglich`,
    `keineSchaedigung`, `uebungDesVerkehrs`, `wichtigesInteresse`, `wesentlichUndDauernd`, `zumutbar`, `anschlussUnzumutbar`,
    `ladePvAnschlussUnmoeglich`) ist `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Aenderung :=
  ⟨Aenderung.Verfeinert,
   fun a => a.beeintraechtigungMoeglich ≠ .offen ∧ a.keineSchaedigung ≠ .offen ∧ a.uebungDesVerkehrs ≠ .offen ∧
     a.wichtigesInteresse ≠ .offen ∧ a.wesentlichUndDauernd ≠ .offen ∧ a.zumutbar ≠ .offen ∧
     a.anschlussUnzumutbar ≠ .offen ∧ a.ladePvAnschlussUnmoeglich ≠ .offen⟩

/-- **Satz (Monotonie, `ersetzbarW`, Schnittstelle):** Entscheidet man offene Wertungen, verfeinert sich die Ersetzbarkeit. -/
theorem ersetzbarW_monoton : Grundlagen.WertungSchnittstelle.Monoton ersetzbarW := fun _ _ h => ersetzbarW_mono h

/-- Hilfssatz: `entscheideWertung` verteilt sich über eine Fallunterscheidung. -/
private theorem entscheideWertung_ite (c : Prop) [Decidable c] (x y w : Grundlagen.Wertung.Wertung) :
    Grundlagen.WertungSchnittstelle.entscheideWertung (if c then x else y) w =
      if c then Grundlagen.WertungSchnittstelle.entscheideWertung x w
      else Grundlagen.WertungSchnittstelle.entscheideWertung y w := by
  split <;> rfl

open Grundlagen.WertungSchnittstelle in
/-- **Satz (Exaktheit, `ersetzbarW`, AP 209c Gruppe 7, Issue #807):** Ist die Ersetzbarkeit offen, gibt es zwei Verfeinerungen der
    Wertungen, die sie zu `ja` und zu `nein` entscheiden: `keineSchaedigung`, `uebungDesVerkehrs`, `wichtigesInteresse`,
    `anschlussUnzumutbar`, `ladePvAnschlussUnmoeglich` und `zumutbar` werden in dieselbe Richtung entschieden, `wesentlichUndDauernd` (unter „nicht“) in die
    Gegenrichtung. Jede dieser Wertungen kommt in `ersetzbarW` genau einmal vor (read-once: `Exakt.entscheide`). -/
theorem ersetzbarW_exakt : Exakt ersetzbarW := by
  refine Exakt.entscheide
    (fun pos a => { a with
      keineSchaedigung := entscheideWertung a.keineSchaedigung (Grundlagen.Wertung.Wertung.ofBool pos)
      uebungDesVerkehrs := entscheideWertung a.uebungDesVerkehrs (Grundlagen.Wertung.Wertung.ofBool pos)
      wichtigesInteresse := entscheideWertung a.wichtigesInteresse (Grundlagen.Wertung.Wertung.ofBool pos)
      anschlussUnzumutbar := entscheideWertung a.anschlussUnzumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
      ladePvAnschlussUnmoeglich := entscheideWertung a.ladePvAnschlussUnmoeglich (Grundlagen.Wertung.Wertung.ofBool pos)
      zumutbar := entscheideWertung a.zumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
      wesentlichUndDauernd := entscheideWertung a.wesentlichUndDauernd (Grundlagen.Wertung.Wertung.ofBool (!pos)) })
    ?_ ?_
  · intro pos a
    exact ⟨rfl, rfl, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _, entscheideWertung_verfeinert _ _,
      entscheideWertung_verfeinert _ _⟩
  · intro pos a
    have hj : Aenderung.jedenfallsW
        { a with
          keineSchaedigung := entscheideWertung a.keineSchaedigung (Grundlagen.Wertung.Wertung.ofBool pos)
          uebungDesVerkehrs := entscheideWertung a.uebungDesVerkehrs (Grundlagen.Wertung.Wertung.ofBool pos)
          wichtigesInteresse := entscheideWertung a.wichtigesInteresse (Grundlagen.Wertung.Wertung.ofBool pos)
          anschlussUnzumutbar := entscheideWertung a.anschlussUnzumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
          ladePvAnschlussUnmoeglich := entscheideWertung a.ladePvAnschlussUnmoeglich (Grundlagen.Wertung.Wertung.ofBool pos)
          zumutbar := entscheideWertung a.zumutbar (Grundlagen.Wertung.Wertung.ofBool pos)
          wesentlichUndDauernd := entscheideWertung a.wesentlichUndDauernd (Grundlagen.Wertung.Wertung.ofBool (!pos)) }
        = entscheideWertung a.jedenfallsW (Grundlagen.Wertung.Wertung.ofBool pos) := by
      unfold Aenderung.jedenfallsW Aenderung.anschlussW
      cases a.art <;> simp [Art.privilegiert, Art.anschlussVorbehalt, entscheideWertung_oder, entscheideWertung_ofBool,
        entscheideWertung_ite, show ∀ w, entscheideWertung Grundlagen.Wertung.Wertung.ja w = .ja from fun _ => rfl,
        show ∀ w, entscheideWertung Grundlagen.Wertung.Wertung.nein w = .nein from fun _ => rfl]
    unfold ersetzbarW z2Wertung z3Wertung
    rw [hj]
    dsimp only
    rw [entscheideWertung_und, entscheideWertung_und, entscheideWertung_oder, entscheideWertung_ofBool,
      entscheideWertung_oder, entscheideWertung_oder, entscheideWertung_ite,
      entscheideWertung_und, entscheideWertung_nicht]
    rfl

/-- **Satz (Monotonie und Exaktheit, `ersetzbarW`, Schnittstelle):** Die Ersetzbarkeit der Zustimmung ist offen genau dann, wenn
    zwei Verfeinerungen der Wertungen verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem ersetzbarW_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ersetzbarW ∧ Grundlagen.WertungSchnittstelle.Exakt ersetzbarW :=
  ⟨ersetzbarW_monoton, ersetzbarW_exakt⟩

/-- **Satz (Vollständigkeit, `ersetzbarW`):** Sind alle Wertungen der Änderung entschieden, ist die Ersetzbarkeit entschieden. -/
theorem ersetzbarW_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig ersetzbarW := by
  rintro a ⟨_, hks, hue, hwi, hwes, hzu, hun, hum⟩
  show ersetzbarW a ≠ .offen
  have h2 : z2Wertung a ≠ .offen := z2Wertung_entschieden a hwi hue hun hum
  unfold ersetzbarW z3Wertung
  revert hks hwes hzu h2
  generalize z2Wertung a = z
  cases a.keineSchaedigung <;> cases z <;> cases a.fremdeObjekte <;> cases a.wesentlichUndDauernd <;> cases a.zumutbar <;>
    simp [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.nicht]

/-- Informationsordnung auf `Zustimmung` (Schnittstelle `Grundlagen.WertungSchnittstelle`, Issue #856):
    `Zustimmung.erforderlichkeitOffen` ist ganz offen und wird durch jeden Ausgang verfeinert;
    `erforderlichErsetzungOffen` legt die Erforderlichkeit fest und wird nur durch sich selbst,
    `erforderlichErsetzbar` oder `erforderlichVerweigerbar` verfeinert (nie durch `nichtErforderlich`);
    die drei entschiedenen Ausgänge verfeinern nur sich selbst. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Zustimmung :=
  ⟨fun a b => a = .erforderlichkeitOffen ∨ a = b ∨
      (a = .erforderlichErsetzungOffen ∧ (b = .erforderlichErsetzbar ∨ b = .erforderlichVerweigerbar)),
   fun a => a ≠ .erforderlichkeitOffen ∧ a ≠ .erforderlichErsetzungOffen⟩

/-- **Satz (Ordnung von `Zustimmung`):** Die Informationsordnung auf `Zustimmung` ist reflexiv, und die drei
    entschiedenen Ausgänge (`nichtErforderlich`, `erforderlichErsetzbar`, `erforderlichVerweigerbar`) sind
    maximal (Voraussetzung für `Grundlagen.WertungSchnittstelle.Monoton.bestimmt_bleibt` und `offen_gdw`). -/
theorem zustimmung_maximal : Grundlagen.WertungSchnittstelle.EntschiedenMaximal Zustimmung := by
  refine ⟨fun x => Or.inr (Or.inl rfl), fun x y hx hxy => ?_⟩
  rcases hxy with h | h | ⟨h, _⟩
  · exact absurd h hx.1
  · exact h.symm
  · exact absurd h hx.2

/-- Beispiele zur Informationsordnung auf `Zustimmung`: `erforderlichkeitOffen` verfeinert zu jedem Ausgang;
    `erforderlichErsetzungOffen` verfeinert zu `erforderlichErsetzbar` und `erforderlichVerweigerbar`, aber
    weder zu `nichtErforderlich` noch zu `erforderlichkeitOffen`; entschiedene Ausgänge verfeinern nur sich
    selbst. -/
theorem zustimmung_ordnung_beispiele :
    open Grundlagen.WertungSchnittstelle in
    Verfeinerbar.Verfeinert Zustimmung.erforderlichkeitOffen .nichtErforderlich ∧
    Verfeinerbar.Verfeinert Zustimmung.erforderlichkeitOffen .erforderlichErsetzungOffen ∧
    Verfeinerbar.Verfeinert Zustimmung.erforderlichErsetzungOffen .erforderlichErsetzbar ∧
    Verfeinerbar.Verfeinert Zustimmung.erforderlichErsetzungOffen .erforderlichVerweigerbar ∧
    ¬ Verfeinerbar.Verfeinert Zustimmung.erforderlichErsetzungOffen .nichtErforderlich ∧
    ¬ Verfeinerbar.Verfeinert Zustimmung.erforderlichErsetzungOffen .erforderlichkeitOffen ∧
    ¬ Verfeinerbar.Verfeinert Zustimmung.nichtErforderlich .erforderlichErsetzbar := by
  refine ⟨Or.inl rfl, Or.inl rfl, Or.inr (Or.inr ⟨rfl, Or.inl rfl⟩), Or.inr (Or.inr ⟨rfl, Or.inr rfl⟩),
    ?_, ?_, ?_⟩ <;>
    simp [Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert]

/-- **Satz (Monotonie, `zustimmung`, Schnittstelle, Issue #856):** Verfeinert man offene Wertungen der
    Änderung, verfeinert sich der Ausgang von `zustimmung` in der zweistufigen Informationsordnung
    (insbesondere springt `erforderlichErsetzungOffen` nie auf `nichtErforderlich`). -/
theorem zustimmung_monoton : Grundlagen.WertungSchnittstelle.Monoton zustimmung := by
  intro a a' hv
  have hm := ersetzbarW_mono hv
  rcases hv with ⟨_, _, _, _, _, hbm, _, _, _, _, _⟩
  cases hbm0 : a.beeintraechtigungMoeglich with
  | offen =>
    simp only [zustimmung, hbm0]
    exact Or.inl rfl
  | nein =>
    have hbm' : a'.beeintraechtigungMoeglich = .nein :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    simp only [zustimmung, hbm0, hbm']
    exact Or.inr (Or.inl rfl)
  | ja =>
    have hbm' : a'.beeintraechtigungMoeglich = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    cases he0 : ersetzbarW a with
    | ja =>
      have he' : ersetzbarW a' = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he0] using hm) (by decide)).symm
      simp only [zustimmung, hbm0, hbm', he0, he']
      exact Or.inr (Or.inl rfl)
    | nein =>
      have he' : ersetzbarW a' = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he0] using hm) (by decide)).symm
      simp only [zustimmung, hbm0, hbm', he0, he']
      exact Or.inr (Or.inl rfl)
    | offen =>
      simp only [zustimmung, hbm0, hbm', he0]
      cases ersetzbarW a' with
      | offen => exact Or.inr (Or.inl rfl)
      | ja => exact Or.inr (Or.inr ⟨rfl, Or.inl rfl⟩)
      | nein => exact Or.inr (Or.inr ⟨rfl, Or.inr rfl⟩)

/-- **Satz (Exaktheit, `zustimmung`, Schnittstelle, Issue #856):** Ist `zustimmung a` offen
    (`Zustimmung.erforderlichkeitOffen` oder `erforderlichErsetzungOffen`), gibt es zwei Verfeinerungen der
    Änderung mit entschiedenen, unvergleichbaren (also verschiedenen) Ausgängen. Bei
    `erforderlichkeitOffen` entscheidet eine Verfeinerung auf `nichtErforderlich` und eine auf
    `erforderlichErsetzbar` oder `erforderlichVerweigerbar`; bei `erforderlichErsetzungOffen` greift
    `ersetzbarW_exakt`. -/
theorem zustimmung_exakt : Grundlagen.WertungSchnittstelle.Exakt zustimmung := by
  intro a ho
  cases hbm0 : a.beeintraechtigungMoeglich with
  | nein =>
    exfalso
    exact ho (by simp [zustimmung, hbm0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden])
  | offen =>
    let a1 : Aenderung := { a with beeintraechtigungMoeglich := .nein }
    have hv1 : a.Verfeinert a1 :=
      ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
        rfl, by simp [a1, hbm0, Grundlagen.Wertung.Wertung.Verfeinert],
        Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
        Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    have hz1 : zustimmung a1 = .nichtErforderlich := by simp [zustimmung, a1]
    cases he0 : ersetzbarW a with
    | ja =>
      let a2 : Aenderung := { a with beeintraechtigungMoeglich := .ja }
      have hv2 : a.Verfeinert a2 :=
        ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
          rfl, by simp [a2, hbm0, Grundlagen.Wertung.Wertung.Verfeinert],
          Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
          Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
      have hz2 : zustimmung a2 = .erforderlichErsetzbar := by
        have h : ersetzbarW a2 = .ja := he0
        simp [zustimmung, a2, h]
      refine ⟨a1, a2, hv1, hv2, ?_, ?_, ?_⟩
      · simp [hz1, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
      · simp [hz2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
      · rw [hz1, hz2]
        intro h; rcases h with h | h | ⟨h, _⟩ <;> cases h
    | nein =>
      let a2 : Aenderung := { a with beeintraechtigungMoeglich := .ja }
      have hv2 : a.Verfeinert a2 :=
        ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
          rfl, by simp [a2, hbm0, Grundlagen.Wertung.Wertung.Verfeinert],
          Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
          Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
      have hz2 : zustimmung a2 = .erforderlichVerweigerbar := by
        have h : ersetzbarW a2 = .nein := he0
        simp [zustimmung, a2, h]
      refine ⟨a1, a2, hv1, hv2, ?_, ?_, ?_⟩
      · simp [hz1, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
      · simp [hz2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
      · rw [hz1, hz2]
        intro h; rcases h with h | h | ⟨h, _⟩ <;> cases h
    | offen =>
      obtain ⟨b, _, hvb, _, hbe, _, _⟩ :=
        ersetzbarW_exakt a (by simp [he0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden])
      let a2 : Aenderung := { b with beeintraechtigungMoeglich := .ja }
      have hv2 : a.Verfeinert a2 := by
        rcases hvb with ⟨h1, h2, h3, h4, h5, _, h7, h8, h9, h10⟩
        exact ⟨h1, h2, h3, h4, h5, by simp [a2, hbm0, Grundlagen.Wertung.Wertung.Verfeinert], h7, h8, h9, h10⟩
      have hbe2 : ersetzbarW a2 = ersetzbarW b := rfl
      cases hbw : ersetzbarW b with
      | offen =>
        exfalso
        exact hbe (by simp [hbw])
      | ja =>
        have hz2 : zustimmung a2 = .erforderlichErsetzbar := by simp [zustimmung, a2, hbe2, hbw]
        refine ⟨a1, a2, hv1, hv2, ?_, ?_, ?_⟩
        · simp [hz1, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
        · simp [hz2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
        · rw [hz1, hz2]
          intro h; rcases h with h | h | ⟨h, _⟩ <;> cases h
      | nein =>
        have hz2 : zustimmung a2 = .erforderlichVerweigerbar := by simp [zustimmung, a2, hbe2, hbw]
        refine ⟨a1, a2, hv1, hv2, ?_, ?_, ?_⟩
        · simp [hz1, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
        · simp [hz2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
        · rw [hz1, hz2]
          intro h; rcases h with h | h | ⟨h, _⟩ <;> cases h
  | ja =>
    cases he0 : ersetzbarW a with
    | ja =>
      exfalso
      exact ho (by simp [zustimmung, hbm0, he0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden])
    | nein =>
      exfalso
      exact ho (by simp [zustimmung, hbm0, he0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden])
    | offen =>
      obtain ⟨a1, a2, hv1, hv2, he1, he2, hnv⟩ :=
        ersetzbarW_exakt a (by simp [he0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden])
      have hbm1 : a1.beeintraechtigungMoeglich = .ja := by
        rcases hv1 with ⟨_, _, _, _, _, hbm, _, _, _, _, _⟩
        exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
      have hbm2 : a2.beeintraechtigungMoeglich = .ja := by
        rcases hv2 with ⟨_, _, _, _, _, hbm, _, _, _, _, _⟩
        exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
      refine ⟨a1, a2, hv1, hv2, ?_, ?_, ?_⟩
      · cases h1 : ersetzbarW a1 with
        | offen => exact absurd h1 he1
        | ja => simp [zustimmung, hbm1, h1, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
        | nein => simp [zustimmung, hbm1, h1, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
      · cases h2 : ersetzbarW a2 with
        | offen => exact absurd h2 he2
        | ja => simp [zustimmung, hbm2, h2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
        | nein => simp [zustimmung, hbm2, h2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
      · cases h1 : ersetzbarW a1 <;> cases h2 : ersetzbarW a2
        all_goals
          first
          | exact absurd h1 he1
          | exact absurd h2 he2
          | (simp [h1, h2, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert,
              Grundlagen.Wertung.Wertung.Verfeinert] at hnv; done)
          | (simp only [zustimmung, hbm1, hbm2, h1, h2]
             intro h; rcases h with h' | h' | ⟨h', _⟩ <;> cases h')

/-- **Satz (Monotonie und Exaktheit, `zustimmung`, Schnittstelle, Issue #856):** `zustimmung` ist monoton und
    exakt in der zweistufigen Informationsordnung auf `Zustimmung`. -/
theorem zustimmung_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton zustimmung ∧ Grundlagen.WertungSchnittstelle.Exakt zustimmung :=
  ⟨zustimmung_monoton, zustimmung_exakt⟩

/-- **Satz (offen genau bei zwei verschiedenen Verfeinerungen, `zustimmung`, Issue #856):** `zustimmung a` ist
    genau dann nicht entschieden (`erforderlichkeitOffen` oder `erforderlichErsetzungOffen`), wenn es zwei
    Verfeinerungen von `a` mit entschiedenen, verschiedenen Ausgängen gibt. -/
theorem zustimmung_offen_gdw (a : Aenderung) :
    open Grundlagen.WertungSchnittstelle in
    ¬ Verfeinerbar.Entschieden (zustimmung a) ↔
      ∃ a1 a2 : Aenderung, Verfeinerbar.Verfeinert a a1 ∧ Verfeinerbar.Verfeinert a a2 ∧
        Verfeinerbar.Entschieden (zustimmung a1) ∧ Verfeinerbar.Entschieden (zustimmung a2) ∧
        zustimmung a1 ≠ zustimmung a2 :=
  Grundlagen.WertungSchnittstelle.offen_gdw zustimmung_maximal zustimmung_monoton zustimmung_exakt a

/-- **Satz (Vollständigkeit, `zustimmung`, Schnittstelle, Issue #856):** Sind alle sieben Wertungen der
    Änderung entschieden, ist auch der Ausgang von `zustimmung` entschieden. -/
theorem zustimmung_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig zustimmung := by
  intro a ha
  have he := ersetzbarW_vollstaendig a ha
  rcases ha with ⟨hbm, _, _, _, _, _, _⟩
  cases hbm0 : a.beeintraechtigungMoeglich with
  | offen => exact absurd hbm0 hbm
  | nein => simp [zustimmung, hbm0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
  | ja =>
    cases he0 : ersetzbarW a with
    | offen => exact absurd he0 he
    | ja => simp [zustimmung, hbm0, he0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]
    | nein => simp [zustimmung, hbm0, he0, Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden]

/-- Nicht-Leerheit von `zustimmung_monoton`, `zustimmung_exakt` und `zustimmung_vollstaendig`: Konkrete
    Anwendung auf offene und vollständig entschiedene Änderungen (einschließlich des Beispiels aus
    `uebung_anschluss_offen_beispiele`). -/
example :
    open Grundlagen.WertungSchnittstelle in
    Verfeinerbar.Verfeinert
      (zustimmung { art := .ladestation false, allgemeineTeile := true, beeintraechtigungMoeglich := .ja,
                    keineSchaedigung := .ja })
      (zustimmung { art := .ladestation false, allgemeineTeile := true, beeintraechtigungMoeglich := .ja,
                    keineSchaedigung := .ja, uebungDesVerkehrs := .ja }) :=
  zustimmung_monoton _ _
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩

example :
    open Grundlagen.WertungSchnittstelle in
    Verfeinerbar.Entschieden
      (zustimmung { art := .sonstige, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja,
                    uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                    wesentlichUndDauernd := .nein, zumutbar := .ja, anschlussUnzumutbar := .nein,
                    ladePvAnschlussUnmoeglich := .nein }) :=
  zustimmung_vollstaendig _ ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

/-- **Beispiel (offene Übung des Verkehrs und offene Zumutbarkeit des Anschlusses, AP 209c Gruppe 7):** Bei einer Schnellladestation
    an allgemeinen Teilen hängt die Ersetzbarkeit an Übung des Verkehrs und wichtigem Interesse: Sind beide offen, ist sie offen;
    ist eine `ja`, ist sie `ja`; sind beide `nein`, ist sie `nein`; die Tatsachenseite („jedenfalls“, keine allgemeinen Teile)
    schlägt beide offenen Wertungen. Beim Rundfunkempfang kommt es auf die Zumutbarkeit des Anschlusses an: Ist der Anschluss
    technisch nicht möglich (`.rundfunkEmpfang true`), ist die Zustimmung ersetzbar, gleich wie die Zumutbarkeit
    ausfällt; sonst hängt es an `anschlussUnzumutbar`. -/
theorem uebung_anschluss_offen_beispiele :
    let a : Aenderung := { art := .ladestation false, allgemeineTeile := true, beeintraechtigungMoeglich := .ja,
                           keineSchaedigung := .ja }
    let r : Aenderung := { art := .rundfunkEmpfang false, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           wichtigesInteresse := .nein, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ersetzbarW a = .offen ∧ ersetzbarW { a with uebungDesVerkehrs := .ja } = .ja ∧
    ersetzbarW { a with wichtigesInteresse := .ja } = .ja ∧
    ersetzbarW { a with uebungDesVerkehrs := .nein } = .offen ∧
    ersetzbarW { a with wichtigesInteresse := .nein } = .offen ∧
    ersetzbarW { a with uebungDesVerkehrs := .nein, wichtigesInteresse := .nein } = .nein ∧
    ersetzbarW { a with art := .ladestation true, ladePvAnschlussUnmoeglich := .ja } = .ja ∧
    ersetzbarW { a with art := .ladestation true } = .offen ∧
    ersetzbarW { a with allgemeineTeile := false } = .ja ∧
    ersetzbarW r = .offen ∧ ersetzbarW { r with anschlussUnzumutbar := .ja } = .ja ∧
    ersetzbarW { r with anschlussUnzumutbar := .nein } = .nein ∧
    ersetzbarW { r with art := .rundfunkEmpfang true } = .ja ∧
    ersetzbarW { r with art := .rundfunkEmpfang true, anschlussUnzumutbar := .nein } = .ja ∧
    ersetzbarW { r with art := .rundfunkEmpfang true, allgemeineTeile := false, anschlussUnzumutbar := .nein } = .ja ∧
    ersetzbarW { r with art := .rundfunkEmpfang false, anschlussUnzumutbar := .nein } = .nein ∧
    ersetzbarW { r with art := .sonstige } = .nein ∧
    zustimmung { a with beeintraechtigungMoeglich := .ja } = .erforderlichErsetzungOffen := by
  decide

/-- **Satz (Anschluss unbekannt, sonst alles entschieden):** Fehlen Übung des Verkehrs und wichtiges Interesse, hängt die
    Ersetzung bei Langsamladen und Photovoltaikanlage am Balkon allein am Anschluss. Ist nur die Möglichkeit oder nur die
    Zumutbarkeit offen (und das andere `nein`), bleibt das Ergebnis offen; steht beides fest, ist es entschieden. -/
theorem anschluss_unbekannt_offen :
    let a : Aenderung := { art := .ladestation true, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           wichtigesInteresse := .nein, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja,
                           ladePvAnschlussUnmoeglich := .offen, anschlussUnzumutbar := .nein }
    let b : Aenderung := { a with ladePvAnschlussUnmoeglich := .nein, anschlussUnzumutbar := .offen }
    zustimmung a = .erforderlichErsetzungOffen ∧ zustimmung b = .erforderlichErsetzungOffen ∧
    zustimmung { a with art := .pvAnlageBalkon } = .erforderlichErsetzungOffen ∧
    zustimmung { b with art := .pvAnlageBalkon } = .erforderlichErsetzungOffen ∧
    zustimmung { a with ladePvAnschlussUnmoeglich := .nein } = .erforderlichVerweigerbar ∧
    ersetzbarW { a with ladePvAnschlussUnmoeglich := .ja } = .ja ∧
    ersetzbarW { b with anschlussUnzumutbar := .ja } = .ja := by
  decide

/-- **Satz (Wahl der Art):** Dieselbe Wallbox bei möglichem und zumutbarem Anschluss: als Vorrichtung zum Langsamladen ist die
    Zustimmung nicht ersetzbar (ohne Übung und wichtiges Interesse), als Stromleitung (RS0132948, frühere Fassung) wäre sie es.
    Welche Art seit der WEG-Novelle 2022 für eine Wallbox bis 3,7 kW gilt, entscheidet das Modell nicht. -/
theorem ladestation_als_leitung :
    let a : Aenderung := { art := .ladestation true, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           wichtigesInteresse := .nein, beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja,
                           ladePvAnschlussUnmoeglich := .nein, anschlussUnzumutbar := .nein }
    ersetzbarW a = .nein ∧ ersetzbarW { a with art := .leitungenOderHeizung } = .ja := by
  decide

/-- `ersetzbarW_bleibt`, `ersetzbarW_bestimmt_bleibt` und `zustimmung_bestimmt_bleibt` auf konkrete
    Beispiele angewendet (Nicht-Leerheit der Annahmen: offene Wertung wird echt verfeinert, Ergebnis steht
    schon fest). -/
example : ersetzbarW { art := .sonstige, keineSchaedigung := .ja, zumutbar := .nein } =
    ersetzbarW { art := .sonstige, keineSchaedigung := .ja } :=
  ersetzbarW_bleibt { art := .sonstige, keineSchaedigung := .ja } .nein rfl (by decide)

example : ersetzbarW { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := .ja,
                       keineSchaedigung := .ja, zumutbar := .ja } =
    ersetzbarW { art := .sonstige, fremdeObjekte := true, wesentlichUndDauernd := .ja } :=
  ersetzbarW_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide)

example : zustimmung { art := .sonstige, beeintraechtigungMoeglich := .nein, keineSchaedigung := .nein } =
    zustimmung { art := .sonstige, beeintraechtigungMoeglich := .nein } :=
  zustimmung_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide) (by decide)

example : zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                       beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } =
    zustimmung { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja } :=
  zustimmung_bestimmt_bleibt
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.offen_verfeinert _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (by decide) (by decide)

/-- Die steckerfertige Balkon-PV nimmt allgemeine Teile in Anspruch (Balkon, Außenwand): Bei angenommener
    Beeinträchtigungsmöglichkeit (`beeintraechtigungMoeglich := ja`) und keiner Schädigung
    (`keineSchaedigung := ja`) ist die Zustimmung trotzdem ersetzbar, weil sie eine Photovoltaikanlage am
    Balkon ist (Abs 2 Z 2), wenn kein Anschluss an eine bestehende Einrichtung möglich und zumutbar ist (etwa keine
    Gemeinschaftsanlage besteht); sonst hängt es an Übung des Verkehrs und wichtigem Interesse. -/
theorem pv_steckerfertig_ersetzbar :
    zustimmung { art := .pvSteckerfertig, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .ja,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzbar ∧
    zustimmung { art := .pvSteckerfertig, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .nein,
                 anschlussUnzumutbar := .nein, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichVerweigerbar ∧
    zustimmung { art := .pvSteckerfertig, allgemeineTeile := true,
                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja } = .erforderlichErsetzungOffen := by decide

/-- Die „jedenfalls“-Änderungen bringen nur den Vorteil bei Z 2: Eine Schädigung (Z 1) hebt die
    Ersetzbarkeit trotzdem auf. -/
theorem schaedigung_blockiert_immer (a : Aenderung) (h : a.keineSchaedigung = .nein) :
    ersetzbarW a = .nein := by
  simp [ersetzbarW, h, Grundlagen.Wertung.Wertung.und]

/-- § 16 Abs 2 Z 2: Ladestation zum Langsamladen ohne möglichen oder zumutbaren Anschluss an eine bestehende Einrichtung
    ist, wenn nichts schädigt (`keineSchaedigung = ja`) und keine fremden Objekte betroffen sind, immer ersetzbar: Übung oder
    wichtiges Interesse brauchen sie dann nicht. -/
theorem langsamladen_ohne_anschluss_ersetzbar (a : Aenderung) (hart : a.art = .ladestation true)
    (han : a.anschlussW = .ja) (hs : a.keineSchaedigung = .ja) (hf : a.fremdeObjekte = false) : ersetzbarW a = .ja := by
  have hj : a.jedenfallsW = .ja := by simp [Aenderung.jedenfallsW, hart, Art.privilegiert, Art.anschlussVorbehalt, han]
  unfold ersetzbarW z2Wertung z3Wertung
  rw [hj, hs, hf]
  cases a.uebungDesVerkehrs <;> cases a.wichtigesInteresse <;> cases a.allgemeineTeile <;> rfl

/-- § 16 Abs 2 Z 2 Schlusssatz: Ist der Anschluss an eine bestehende Einrichtung möglich und zumutbar (`anschlussW = nein`),
    gibt die „jedenfalls“-Regel nichts: Bei allgemeinen Teilen ohne Übung des Verkehrs und ohne wichtiges Interesse ist
    die Zustimmung nicht ersetzbar. Gilt für jede Art mit Vorbehalt (Ladestation, Photovoltaik am Balkon, Rundfunk). -/
theorem anschluss_vorhanden_kein_jedenfalls (a : Aenderung) (hv : a.art.anschlussVorbehalt = true) (han : a.anschlussW = .nein)
    (hallg : a.allgemeineTeile = true) (hu : a.uebungDesVerkehrs = .nein) (hw : a.wichtigesInteresse = .nein) :
    ersetzbarW a = .nein := by
  have hj : a.jedenfallsW = .nein := by
    simp [Aenderung.jedenfallsW, hv, han]
  unfold ersetzbarW z2Wertung
  rw [hj, hallg, hu, hw]
  cases a.keineSchaedigung <;> cases z3Wertung a <;> decide

/-- Mehrkosten für die Erhaltung allgemeiner Teile trägt der Änderer nur, wenn die Änderung allgemeine
    Teile in Anspruch nimmt (Abs 6); die Mehrkosten sind Cent. -/
def mehrkostenDesAenderers (allgemeineTeileInAnspruch : Bool) (mehrkosten : Nat) : Nat :=
  if allgemeineTeileInAnspruch then mehrkosten else 0

/-- Ohne Inanspruchnahme allgemeiner Teile trägt der Änderer keine Mehrkosten, mit Inanspruchnahme
    alle, die durch die Änderung entstehen. -/
theorem mehrkosten_nur_bei_allgemeinen_teilen (m : Nat) :
    mehrkostenDesAenderers false m = 0 ∧ mehrkostenDesAenderers true m = m := by
  simp [mehrkostenDesAenderers]

/-! ## Zustimmungsfiktion (Abs 5) -/

/-- Die Verständigung eines anderen Wohnungseigentümers. Die Wertung `beschreibungKlar` („klar und
    verständlich beschrieben“, Abs 5 Satz 2) ist seit AP 177 eine `Wertung` mit Voreinstellung `offen`
    (früher `Bool := true`). Die Verfahrenstatsachen `uebersandt` und `rechtsfolgenGenannt` haben
    Voreinstellung `true` (ohne gegenteilige Angabe in Richtung `zustimmungFingiert`). -/
structure Verstaendigung where
  /-- Durch Übersendung auf die in § 24 Abs 5 bestimmte Weise (an die Anschrift seines Objekts oder die
      bekannt gegebene Zustellanschrift; Voreinstellung `true`, wirkt in Richtung `zustimmungFingiert`). -/
  uebersandt : Bool := true
  /-- Die geplante Änderung ist klar und verständlich beschrieben (Wertung; Voreinstellung `offen`, nicht
      entschieden). -/
  beschreibungKlar : Grundlagen.Wertung.Wertung := .offen
  /-- Die Rechtsfolgen des Unterbleibens eines Widerspruchs sind genannt (Voreinstellung `true`, wirkt in
      Richtung `zustimmungFingiert`). -/
  rechtsfolgenGenannt : Bool := true
  /-- Tag des Zugangs. -/
  zugang : Tag
  deriving DecidableEq, Repr

/-- Verfeinerung einer `Verstaendigung`: Übersendung, Rechtsfolgenhinweis und Zugang stimmen überein, und
    `beschreibungKlar` wird im Sinn von `Grundlagen.Wertung.Wertung.Verfeinert` verfeinert. -/
def Verstaendigung.Verfeinert (v v' : Verstaendigung) : Prop :=
  v.uebersandt = v'.uebersandt ∧
  v.rechtsfolgenGenannt = v'.rechtsfolgenGenannt ∧
  v.zugang = v'.zugang ∧
  Grundlagen.Wertung.Wertung.Verfeinert v.beschreibungKlar v'.beschreibungKlar

/-- Ein Widerspruch. -/
structure Widerspruch where
  /-- Tag der Übermittlung an den Änderungswilligen. -/
  tag : Tag
  /-- Auf Papier oder in dauerhaft speicherbarer elektronischer Form übermittelt (konservative
      Voreinstellung `true` gegen `zustimmungFingiert`). -/
  formgerecht : Bool := true
  deriving DecidableEq, Repr

/-- Stand der Zustimmung eines Wohnungseigentümers nach Abs 5. -/
inductive Fiktion where
  /-- Die Änderung gehört nicht zu den Fällen des Abs 5. -/
  | nichtAnwendbar
  /-- Die Verständigung genügt nicht (nicht übersandt, nicht klar beschrieben oder ohne Hinweis auf
      die Rechtsfolgen): die Frist beginnt nicht. -/
  | verstaendigungMangelhaft
  /-- Die Änderung ist fiktionsfähig, die Verständigung wurde übersandt und nennt die Rechtsfolgen, aber
      ob die Beschreibung „klar und verständlich“ ist (`beschreibungKlar`), ist `offen` (AP 177): weder
      Mangel noch Fiktion steht fest. Die Prüfreihenfolge von `fiktion` meldet diesen Ausgang auch bei einem
      rechtzeitigen, formgerechten Widerspruch (dann steht „keine Fiktion“ in beiden Verfeinerungen fest);
      auf `zustimmungGiltW` und `ausgang` hat das keine Wirkung (dort `nein`). -/
  | verstaendigungOffen
  /-- Ein rechtzeitiger, formgerechter Widerspruch liegt vor. -/
  | widersprochen
  /-- Die Frist von zwei Monaten läuft noch. -/
  | fristLaeuft
  /-- Ob der Widerspruch rechtzeitig kam oder die Frist schon abgelaufen ist, ist offen: Das Ende hängt am Karfreitag (oder der
      Zugang liegt vor dem Jahr 2000). -/
  | widerspruchsfristOffen
  /-- Die Zustimmung gilt als erteilt. -/
  | zustimmungFingiert
  deriving DecidableEq, Repr

/-- Liegt der Tag `tag` in der Frist von zwei Monaten ab dem Zugang (§ 16 Abs 5)? Der Widerspruch ist eine Erklärung im Sinn des
    § 903 Satz 3 ABGB: Fällt das rechnerische Ende auf einen Samstag, Sonntag oder Feiertag, endet die Frist am nächsten Werktag
    (`WEG.Frist.monatsfristEnde`, Art 5 EuFrÜb). Das ist eine **Anwendung**: OGH 1 Ob 55/13i (zur Verjährung nach § 1489 ABGB) sagt
    es für materiellrechtliche Fristen des Privatrechts; eine Entscheidung zu § 16 Abs 5 WEG wurde nicht gesucht. `offen`, wenn es am
    Karfreitag hängt, und für einen Zugang vor dem Jahr 2000 (Beginn der Tageszählung). -/
def inWiderspruchsfrist (k : Fristkalender) (zugang tag : Tag) : Wertung :=
  if zugang.jahr < 2000 then .offen else (monatsfristEnde k zugang 2).rechtzeitig (Datum.toTag tag)

/-- Ist der Widerspruch formgerecht, nicht vor dem Zugang und in der Frist übermittelt? -/
def widerspruchRechtzeitig (k : Fristkalender) (zugang : Tag) (w : Widerspruch) : Wertung :=
  if !w.formgerecht || !zugang.hoechstens w.tag then .nein else inWiderspruchsfrist k zugang w.tag

/-- § 16 Abs 5 Satz 1 bis 3: `heute` ist der Tag der Beurteilung (für `heute` vor `v.zugang` meldet das Modell
    `.fristLaeuft`). Ein verspäteter oder formloser Widerspruch zählt nicht. Sichere Mängel (`!uebersandt`,
    `!rechtsfolgenGenannt`, `beschreibungKlar = nein`) greifen vor dem Offen-Ausgang `verstaendigungOffen`. -/
def fiktion (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag)
    (k : Fristkalender := argKalender) : Fiktion :=
  if !fiktionsfaehig art then .nichtAnwendbar
  else if !(v.uebersandt && v.rechtsfolgenGenannt) || v.beschreibungKlar = .nein then .verstaendigungMangelhaft
  else if v.beschreibungKlar = .offen then .verstaendigungOffen
  else
    match (match w with
      | some w => widerspruchRechtzeitig k v.zugang w
      | none => .nein) with
    | .ja => .widersprochen
    | .offen => .widerspruchsfristOffen
    | .nein =>
      match inWiderspruchsfrist k v.zugang heute with
      | .ja => .fristLaeuft
      | .offen => .widerspruchsfristOffen
      | .nein => .zustimmungFingiert

/-- **Satz (bestimmt bleibt bestimmt, `fiktion`):** Steht bei offener Wertung `beschreibungKlar` schon ein
    bestimmtes Ergebnis fest (nicht `verstaendigungOffen`, also `nichtAnwendbar` oder
    `verstaendigungMangelhaft`), so bleibt es bei jeder Entscheidung der Wertung dabei. -/
theorem fiktion_bestimmt_bleibt (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag)
    (k : Fristkalender) (b : Grundlagen.Wertung.Wertung) (h : v.beschreibungKlar = .offen)
    (hb : fiktion art v w heute k ≠ .verstaendigungOffen) :
    fiktion art { v with beschreibungKlar := b } w heute k = fiktion art v w heute k := by
  unfold fiktion at hb ⊢
  by_cases hf : fiktionsfaehig art = true
  · by_cases hu : (v.uebersandt && v.rechtsfolgenGenannt) = true
    · exfalso; apply hb; simp [hf, hu, h]
    · simp [hf, hu]
  · simp [hf]

/-- Die Verständigung kam am 10. Jänner 2027 an. Übersendung (`uebersandt := true`) und Rechtsfolgenhinweis
    (`rechtsfolgenGenannt := true`) folgen den Voreinstellungen (wirken in Richtung `zustimmungFingiert`);
    angenommen (Wertung): die Änderung ist klar und verständlich beschrieben (`beschreibungKlar := ja`). -/
def zugangJaenner : Verstaendigung := { zugang := ⟨2027, 1, 10⟩, beschreibungKlar := .ja }

/-- Wallbox (Langsamladen) und Verständigung am 10. Jänner 2027 (klar beschrieben, `beschreibungKlar := ja`):
    Ohne Widerspruch läuft die Frist bis zum 10. März 2027; danach gilt die Zustimmung als erteilt. Ein
    Widerspruch am 9. März ist rechtzeitig (der verspätete am 11. März steht in `widerspruch_zu_spaet`).
    Bleibt `beschreibungKlar` offen, liefert `fiktion` `verstaendigungOffen`, nie `zustimmungFingiert`. -/
theorem wallbox_fiktion :
    fiktion (.ladestation true) zugangJaenner none ⟨2027, 3, 10⟩ = .fristLaeuft ∧
    fiktion (.ladestation true) zugangJaenner none ⟨2027, 3, 11⟩ = .zustimmungFingiert ∧
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 3, 9⟩ }) ⟨2027, 3, 11⟩
      = .widersprochen ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩ } none ⟨2027, 3, 11⟩
      = .verstaendigungOffen := by decide +kernel

/-- **Ende an einem freien Tag:** Zugang am 14. Jänner 2027, das rechnerische Ende 14. März ist ein Sonntag. Ein Widerspruch am
    Montag, 15. März ist rechtzeitig, am 16. März nicht; ohne Widerspruch läuft die Frist am 15. März noch. Zugang am 26. Jänner:
    Das Ende ist der Karfreitag, 26. März; für den Dienstag nach Ostern, 30. März, ist es offen, am 31. März abgelaufen. -/
theorem widerspruchsfrist_ueber_freie_tage :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 14⟩, beschreibungKlar := .ja } (some { tag := ⟨2027, 3, 15⟩ }) ⟨2027, 4, 1⟩
      = .widersprochen ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 14⟩, beschreibungKlar := .ja } (some { tag := ⟨2027, 3, 16⟩ }) ⟨2027, 4, 1⟩
      = .zustimmungFingiert ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 14⟩, beschreibungKlar := .ja } none ⟨2027, 3, 15⟩ = .fristLaeuft ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 14⟩, beschreibungKlar := .ja } none ⟨2027, 3, 16⟩ = .zustimmungFingiert ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 26⟩, beschreibungKlar := .ja } (some { tag := ⟨2027, 3, 30⟩ }) ⟨2027, 4, 1⟩
      = .widerspruchsfristOffen ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 26⟩, beschreibungKlar := .ja } none ⟨2027, 3, 30⟩ = .widerspruchsfristOffen ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 26⟩, beschreibungKlar := .ja } none ⟨2027, 3, 31⟩ = .zustimmungFingiert := by
  decide +kernel

/-- Grenze der Tageszählung: Zugang vor dem Jahr 2000 ist offen. -/
example : fiktion (.ladestation true) { zugang := ⟨1999, 12, 31⟩, beschreibungKlar := .ja } none ⟨2027, 1, 1⟩
    = .widerspruchsfristOffen := by decide +kernel

/-- Ein Widerspruch nach Ablauf der zwei Monate oder ohne Papier oder dauerhaft speicherbare Form
    hindert die Fiktion nicht. -/
theorem widerspruch_zu_spaet :
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 3, 11⟩ }) ⟨2027, 3, 12⟩
      = .zustimmungFingiert ∧
    fiktion (.ladestation true) zugangJaenner (some { tag := ⟨2027, 2, 1⟩, formgerecht := false })
      ⟨2027, 3, 12⟩ = .zustimmungFingiert := by decide +kernel

/-- Ohne ordnungsgemäße Verständigung läuft keine Frist: Fehlt der Hinweis auf die Rechtsfolgen oder
    die Übersendung (auch bei offener Klarheit der Beschreibung) oder ist die Beschreibung nicht klar
    (`beschreibungKlar := nein`), gilt auch nach Jahren nichts. -/
theorem verstaendigung_mangel :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, rechtsfolgenGenannt := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft ∧
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft ∧
    fiktion (.ladestation true) { zugangJaenner with beschreibungKlar := .nein } none ⟨2030, 1, 1⟩
      = .verstaendigungMangelhaft := by decide +kernel

/-- Nicht-Leerheit von `fiktion_bestimmt_bleibt`: Fehlt die Übersendung, bleibt es auch bei `beschreibungKlar := ja`
    bei `verstaendigungMangelhaft`; beim Schnellladen bleibt `nichtAnwendbar`. -/
example :
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false, beschreibungKlar := .ja }
      none ⟨2030, 1, 1⟩ =
    fiktion (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false } none ⟨2030, 1, 1⟩ :=
  fiktion_bestimmt_bleibt (.ladestation true) { zugang := ⟨2027, 1, 10⟩, uebersandt := false }
    none ⟨2030, 1, 1⟩ argKalender .ja rfl (by decide +kernel)

example :
    fiktion (.ladestation false) { zugang := ⟨2027, 1, 10⟩, beschreibungKlar := .ja } none ⟨2030, 1, 1⟩ =
    fiktion (.ladestation false) { zugang := ⟨2027, 1, 10⟩ } none ⟨2030, 1, 1⟩ :=
  fiktion_bestimmt_bleibt (.ladestation false) { zugang := ⟨2027, 1, 10⟩ }
    none ⟨2030, 1, 1⟩ argKalender .ja rfl (by decide +kernel)

/-- Schnellladen und alle anderen Änderungen haben keine Fiktion (auch bei offener Beschreibungsklarheit). -/
theorem schnellladen_keine_fiktion :
    fiktion (.ladestation false) zugangJaenner none ⟨2030, 1, 1⟩ = .nichtAnwendbar ∧
    fiktion (.ladestation false) { zugang := ⟨2027, 1, 10⟩ } none ⟨2030, 1, 1⟩ = .nichtAnwendbar ∧
    fiktion .sonstige zugangJaenner none ⟨2030, 1, 1⟩ = .nichtAnwendbar := by decide +kernel

/-- Wer formgerecht, nicht vor dem Zugang und spätestens am rechnerischen Ende widerspricht, dessen Zustimmung gilt in keinem
    Kalender als erteilt, wann auch immer man fragt (Zugang ab 2000). -/
theorem widerspruch_verhindert_fiktion (art : Art) (v : Verstaendigung) (w : Widerspruch) (heute : Tag) (k : Fristkalender)
    (hw : w.formgerecht = true) (hv : v.zugang.hoechstens w.tag = true) (h2000 : 2000 ≤ v.zugang.jahr)
    (hz : Datum.toTag w.tag ≤ Datum.toTag (v.zugang.fristende 2)) :
    fiktion art v (some w) heute k ≠ .zustimmungFingiert := by
  have hr : widerspruchRechtzeitig k v.zugang w = .ja := by
    have hj : ¬ v.zugang.jahr < 2000 := Nat.not_lt.mpr h2000
    simp only [widerspruchRechtzeitig, hw, hv, Bool.not_true, Bool.or_self, Bool.false_eq_true, ite_false,
      inWiderspruchsfrist, hj]
    exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
      (Nat.le_trans hz (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _))
  unfold fiktion
  simp only [hr]
  split <;> try simp
  split <;> try simp
  split <;> simp

/-- Eine Fiktion tritt nie ein, solange die Frist läuft: Wer in der Frist fragt, bekommt nie „Zustimmung gilt“. -/
theorem fiktion_nie_vor_fristablauf (art : Art) (v : Verstaendigung) (w : Option Widerspruch) (heute : Tag)
    (k : Fristkalender) (h : inWiderspruchsfrist k v.zugang heute = .ja) :
    fiktion art v w heute k ≠ .zustimmungFingiert := by
  unfold fiktion
  simp only [h]
  split <;> try simp
  split <;> try simp
  split <;> try simp
  split <;> simp

/-- Was ein einzelner Wohnungseigentümer gesagt hat. -/
inductive Reaktion where
  /-- Er hat ausdrücklich zugestimmt. -/
  | zugestimmt
  /-- Er hat nichts gesagt, die Fiktion entscheidet. -/
  | still
  /-- Er hat rechtzeitig und formgerecht widersprochen. -/
  | widerspruch
  deriving DecidableEq, Repr

/-- Die Zustimmung eines Wohnungseigentümers als `Wertung`: ausdrücklich (`ja`), Widerspruch (`nein`),
    oder beim Schweigen nach `fiktion` (`zustimmungFingiert` ergibt `ja`; `widerspruchsfristOffen` ergibt `offen`;
    `verstaendigungOffen` ergibt in der Frist `nein`, weil die Zustimmung dann bei keiner Entscheidung von
    `beschreibungKlar` fingiert sein kann, sonst `offen`; sonst `nein`). Das gilt nur für die
    Zustimmung als solche, nicht dafür, dass ein wesentlich und dauernd Beeinträchtigter dulden müsste
    (Abs 5 letzter Satz). -/
def zustimmungGiltW (art : Art) (v : Verstaendigung) (r : Reaktion) (heute : Tag)
    (k : Fristkalender := argKalender) : Grundlagen.Wertung.Wertung :=
  match r with
  | .zugestimmt => .ja
  | .widerspruch => .nein
  | .still =>
    match fiktion art v none heute k with
    | .zustimmungFingiert => .ja
    | .widerspruchsfristOffen => .offen
    | .verstaendigungOffen =>
      if inWiderspruchsfrist k v.zugang heute = .ja then .nein else .offen
    | _ => .nein

/-- **Satz (Monotonie von `zustimmungGiltW`):** Verfeinert `v'` die offene Wertung `beschreibungKlar` von
    `v`, so verfeinert `zustimmungGiltW art v' r heute` das Ergebnis `zustimmungGiltW art v r heute`. -/
theorem zustimmungGiltW_mono (art : Art) {v v' : Verstaendigung} (r : Reaktion) (heute : Tag)
    (k : Fristkalender) (hv : v.Verfeinert v') :
    Grundlagen.Wertung.Wertung.Verfeinert (zustimmungGiltW art v r heute k)
      (zustimmungGiltW art v' r heute k) := by
  rcases hv with ⟨hu, hr, hz, hbk⟩
  cases r with
  | zugestimmt => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  | widerspruch => exact Grundlagen.Wertung.Wertung.verfeinert_refl _
  | still =>
    unfold zustimmungGiltW fiktion
    simp only [hu, hr, hz]
    by_cases hf : fiktionsfaehig art = true
    · by_cases hok : (v'.uebersandt && v'.rechtsfolgenGenannt) = true
      · cases hb : v.beschreibungKlar with
        | nein =>
          have hb' : v'.beschreibungKlar = .nein :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hb] using hbk) (by decide)).symm
          simp [hf, hok, hb', Grundlagen.Wertung.Wertung.verfeinert_refl]
        | ja =>
          have hb' : v'.beschreibungKlar = .ja :=
            (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hb] using hbk) (by decide)).symm
          simp [hf, hok, hb', Grundlagen.Wertung.Wertung.verfeinert_refl]
        | offen =>
          by_cases hfr : inWiderspruchsfrist k v'.zugang heute = .ja
          · cases v'.beschreibungKlar <;>
              simp [hf, hok, hfr, Grundlagen.Wertung.Wertung.verfeinert_refl]
          · simp [hf, hok, hfr, Grundlagen.Wertung.Wertung.offen_verfeinert]
      · simp [hf, hok, Grundlagen.Wertung.Wertung.verfeinert_refl]
    · simp [hf, Grundlagen.Wertung.Wertung.verfeinert_refl]

/-- Punktweise Verfeinerung einer Liste von `(Verstaendigung, Reaktion)`-Paaren: gleiche Länge, gleiche
    Reaktionen und jede Verständigung wird im Sinn von `Verstaendigung.Verfeinert` verfeinert. -/
inductive ReaktionenVerfeinert :
    List (Verstaendigung × Reaktion) → List (Verstaendigung × Reaktion) → Prop where
  | nil : ReaktionenVerfeinert [] []
  | cons {v v' : Verstaendigung} {r : Reaktion} {ps ps' : List (Verstaendigung × Reaktion)} :
      v.Verfeinert v' → ReaktionenVerfeinert ps ps' →
      ReaktionenVerfeinert ((v, r) :: ps) ((v', r) :: ps')

/-- Ob die Zustimmung aller anderen Wohnungseigentümer gilt (Kleene-„und“ über alle Miteigentümer): ein
    einzelnes `nein` (Widerspruch oder fehlende Fiktion) ergibt `nein`, auch wenn bei anderen die
    Verständigung offen ist. -/
def alleZugestimmtW (art : Art) (andere : List (Verstaendigung × Reaktion)) (heute : Tag)
    (k : Fristkalender := argKalender) : Grundlagen.Wertung.Wertung :=
  andere.foldl (fun acc p => Grundlagen.Wertung.Wertung.und acc (zustimmungGiltW art p.1 p.2 heute k)) .ja

private theorem foldl_alleZugestimmtW_mono (art : Art) (heute : Tag) (k : Fristkalender) :
    ∀ {andere andere' : List (Verstaendigung × Reaktion)} {acc acc' : Grundlagen.Wertung.Wertung},
      Grundlagen.Wertung.Wertung.Verfeinert acc acc' →
      ReaktionenVerfeinert andere andere' →
      Grundlagen.Wertung.Wertung.Verfeinert
        (andere.foldl (fun a p => Grundlagen.Wertung.Wertung.und a (zustimmungGiltW art p.1 p.2 heute k)) acc)
        (andere'.foldl (fun a p => Grundlagen.Wertung.Wertung.und a (zustimmungGiltW art p.1 p.2 heute k)) acc')
  | [], [], _, _, hacc, .nil => hacc
  | _, _, _, _, hacc, .cons hv hps => by
    simp only [List.foldl]
    exact foldl_alleZugestimmtW_mono art heute k
      (Grundlagen.Wertung.Wertung.und_mono hacc (zustimmungGiltW_mono art _ heute k hv)) hps

/-- **Satz (Monotonie von `alleZugestimmtW`):** Verfeinert jeder Eintrag von `andere'` die offene Wertung
    `beschreibungKlar` des entsprechenden Eintrags von `andere`, so verfeinert `alleZugestimmtW` das
    Ergebnis. -/
theorem alleZugestimmtW_mono (art : Art) {andere andere' : List (Verstaendigung × Reaktion)} (heute : Tag)
    (k : Fristkalender) (hl : ReaktionenVerfeinert andere andere') :
    Grundlagen.Wertung.Wertung.Verfeinert (alleZugestimmtW art andere heute k)
      (alleZugestimmtW art andere' heute k) :=
  foldl_alleZugestimmtW_mono art heute k (Grundlagen.Wertung.Wertung.verfeinert_refl _) hl

/-- Wo steht die Änderung, wenn alle anderen Wohnungseigentümer verständigt wurden? -/
inductive Ausgang where
  /-- Es ist keine Zustimmung nötig. -/
  | ohneZustimmung
  /-- Alle anderen haben ausdrücklich oder durch Fiktion zugestimmt. Wer wesentlich und dauernd
      beeinträchtigt wäre, muss trotzdem nicht dulden (Abs 5 letzter Satz). -/
  | zugestimmt
  /-- Es fehlt Zustimmung, die gerichtlich ersetzt werden kann. -/
  | gerichtlicheErsetzungMoeglich
  /-- Es fehlt Zustimmung, und das Gericht ersetzt sie nicht. -/
  | zustimmungFehlt
  /-- Ob überhaupt eine Zustimmung nötig ist (`beeintraechtigungMoeglich`), ist nicht entschieden (AP 177). -/
  | erforderlichkeitOffen
  /-- Eine Zustimmung ist nötig, kein Miteigentümer hat widersprochen oder sicher nicht zugestimmt, aber
      bei mindestens einem Schweigenden ist offen, ob die Fiktion gilt (`beschreibungKlar` nach Ablauf der Frist offen,
      AP 177, oder das Fristende hängt am Karfreitag). -/
  | fiktionOffen
  /-- Es fehlt Zustimmung; ob das Gericht sie ersetzen kann, hängt an mindestens einer nicht entschiedenen
      Wertung (`keineSchaedigung`, `wesentlichUndDauernd` oder `zumutbar` bei fremden Objekten, AP 177). -/
  | ersetzungOffen
  deriving DecidableEq, Repr

/-- Zusammenfassung aller anderen Wohnungseigentümer: Jeder hat eine Verständigung (`v`) und eine
    Reaktion. -/
def ausgang (a : Aenderung) (andere : List (Verstaendigung × Reaktion)) (heute : Tag)
    (k : Fristkalender := argKalender) : Ausgang :=
  match a.beeintraechtigungMoeglich with
  | .nein => .ohneZustimmung
  | .offen => .erforderlichkeitOffen
  | .ja =>
    match alleZugestimmtW a.art andere heute k with
    | .ja => .zugestimmt
    | .offen => .fiktionOffen
    | .nein =>
      match ersetzbarW a with
      | .ja => .gerichtlicheErsetzungMoeglich
      | .nein => .zustimmungFehlt
      | .offen => .ersetzungOffen

/-- **Satz (bestimmt bleibt bestimmt, `ausgang`):** Ist `ausgang a andere heute` keiner der drei
    Offen-Ausgänge (`erforderlichkeitOffen`, `fiktionOffen`, `ersetzungOffen`), so bleibt der Ausgang bei
    jeder Verfeinerung von `a` und der Verständigungen in `andere` gleich. -/
theorem ausgang_bestimmt_bleibt {a a' : Aenderung} {andere andere' : List (Verstaendigung × Reaktion)}
    {heute : Tag} (k : Fristkalender) (ha : a.Verfeinert a') (hl : ReaktionenVerfeinert andere andere')
    (h1 : ausgang a andere heute k ≠ .erforderlichkeitOffen)
    (h2 : ausgang a andere heute k ≠ .fiktionOffen)
    (h3 : ausgang a andere heute k ≠ .ersetzungOffen) :
    ausgang a' andere' heute k = ausgang a andere heute k := by
  have he := ersetzbarW_mono ha
  have hart := ha.1
  have hbm := ha.2.2.2.2.2.1
  have haz := alleZugestimmtW_mono a.art heute k hl
  cases hbm0 : a.beeintraechtigungMoeglich with
  | offen =>
    exfalso; apply h1; simp [ausgang, hbm0]
  | nein =>
    have hbm' : a'.beeintraechtigungMoeglich = .nein :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    simp [ausgang, hbm0, hbm']
  | ja =>
    have hbm' : a'.beeintraechtigungMoeglich = .ja :=
      (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [hbm0] using hbm) (by decide)).symm
    cases haz0 : alleZugestimmtW a.art andere heute k with
    | offen =>
      exfalso; apply h2; simp [ausgang, hbm0, haz0]
    | ja =>
      have haz' : alleZugestimmtW a'.art andere' heute k = .ja := by
        rw [← hart]
        exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [haz0] using haz) (by decide)).symm
      simp [ausgang, hbm0, hbm', haz0, haz']
    | nein =>
      have haz' : alleZugestimmtW a'.art andere' heute k = .nein := by
        rw [← hart]
        exact (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [haz0] using haz) (by decide)).symm
      cases he0 : ersetzbarW a with
      | offen =>
        exfalso; apply h3; simp [ausgang, hbm0, haz0, he0]
      | ja =>
        have he' : ersetzbarW a' = .ja :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he0] using he) (by decide)).symm
        simp [ausgang, hbm0, hbm', haz0, haz', he0, he']
      | nein =>
        have he' : ersetzbarW a' = .nein :=
          (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by simpa [he0] using he) (by decide)).symm
        simp [ausgang, hbm0, hbm', haz0, haz', he0, he']

/-- Eine Wallbox ohne Schädigung (`keineSchaedigung := ja`, `beeintraechtigungMoeglich := ja`) mit zwei
    Nachbarn (klar verständigt, `beschreibungKlar := ja`): Einer stimmt zu, der andere schweigt zwei Monate:
    die Zustimmung aller gilt. Widerspricht der andere, bleibt der Weg zum Gericht. Bleibt `beschreibungKlar`
    beim Schweigenden nach Ablauf der Frist offen, liefert `ausgang` `fiktionOffen`; vor Ablauf der Frist
    (10. März 2027) steht die fehlende Fiktion dagegen schon fest (`gerichtlicheErsetzungMoeglich`, beziehungsweise
    `zustimmungFehlt` bei `keineSchaedigung := nein`). -/
theorem wallbox_ausgang :
    let wallbox : Aenderung := { art := .ladestation true, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .ja,
                                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ausgang wallbox [(zugangJaenner, .zugestimmt), (zugangJaenner, .still)] ⟨2027, 3, 11⟩ = .zugestimmt ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), (zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), (zugangJaenner, .still)] ⟨2027, 3, 10⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), ({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 11⟩
      = .fiktionOffen ∧
    ausgang wallbox [(zugangJaenner, .zugestimmt), ({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩
      = .gerichtlicheErsetzungMoeglich ∧
    ausgang { wallbox with keineSchaedigung := .nein } [({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩
      = .zustimmungFehlt ∧
    ausgang { art := .ladestation false, allgemeineTeile := true, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
              beeintraechtigungMoeglich := .ja }
      [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt := by decide +kernel

/-- Nicht-Leerheit von `ausgang_bestimmt_bleibt`: Vor Ablauf der Zweimonatsfrist steht `zustimmungFehlt` bei
    `keineSchaedigung := nein` auch bei offener `beschreibungKlar` fest und bleibt bei jeder Verfeinerung
    gleich. -/
example :
    let a : Aenderung := { art := .ladestation true, allgemeineTeile := true,
                           beeintraechtigungMoeglich := .ja, keineSchaedigung := .nein }
    ausgang a [(zugangJaenner, .still)] ⟨2027, 3, 10⟩ =
    ausgang a [({ zugang := ⟨2027, 1, 10⟩ }, .still)] ⟨2027, 3, 10⟩ :=
  ausgang_bestimmt_bleibt argKalender
    ⟨rfl, rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _,
      Grundlagen.Wertung.Wertung.verfeinert_refl _⟩
    (ReaktionenVerfeinert.cons
      ⟨rfl, rfl, rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _⟩
      ReaktionenVerfeinert.nil)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Am Dienstag nach Ostern ist die Frist eines Schweigenden, deren Ende auf dem Karfreitag liegt, offen: Der Ausgang ist
    `fiktionOffen`; am Mittwoch gilt die Zustimmung als erteilt. -/
theorem wallbox_ausgang_karfreitag :
    let wallbox : Aenderung := { art := .ladestation true, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .ja,
                                 beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    ausgang wallbox [({ zugang := ⟨2027, 1, 26⟩, beschreibungKlar := .ja }, .still)] ⟨2027, 3, 30⟩ = .fiktionOffen ∧
    ausgang wallbox [({ zugang := ⟨2027, 1, 26⟩, beschreibungKlar := .ja }, .still)] ⟨2027, 3, 31⟩ = .zugestimmt := by
  decide +kernel

/-- **Beispiel (AP 177):** Bei fremden Objekten, angenommener Beeinträchtigungsmöglichkeit, keiner Schädigung
    und keiner wesentlichen und dauernden Beeinträchtigung (`wesentlichUndDauernd := nein`), aber offener
    Zumutbarkeit fehlt einem Widerspruch gegenüber die Zustimmung, und ob das Gericht sie ersetzt, ist offen
    (`ersetzungOffen`); mit `ja` wäre es `gerichtlicheErsetzungMoeglich`, mit `nein` `zustimmungFehlt`. Bleibt
    `wesentlichUndDauernd` bei `zumutbar := ja` offen, bleibt es ebenfalls `ersetzungOffen`. Bleibt schon
    `beeintraechtigungMoeglich` offen, ist der Ausgang `Ausgang.erforderlichkeitOffen`. -/
theorem ausgang_zumutbar_offen :
    let a : Aenderung := { art := .sonstige, beeintraechtigungMoeglich := .ja,
                           keineSchaedigung := .ja, fremdeObjekte := true,
                           wesentlichUndDauernd := .nein }
    ausgang a [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .ersetzungOffen ∧
    ausgang { a with zumutbar := .ja } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .gerichtlicheErsetzungMoeglich ∧
    ausgang { a with zumutbar := .nein } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt ∧
    ausgang { a with wesentlichUndDauernd := .offen, zumutbar := .ja }
      [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .ersetzungOffen ∧
    ausgang { art := .sonstige } [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .erforderlichkeitOffen := by decide +kernel

private theorem foldl_und_nein (art : Art) (rest : List (Verstaendigung × Reaktion)) (heute : Tag) (k : Fristkalender) :
    rest.foldl (fun acc p => Grundlagen.Wertung.Wertung.und acc (zustimmungGiltW art p.1 p.2 heute k)) .nein = .nein := by
  induction rest with
  | nil => rfl
  | cons _ xs ih =>
    simp only [List.foldl, Grundlagen.Wertung.Wertung.und]
    exact ih

/-- Fehlt auch nur einer, der zustimmt, ist es nie `.zugestimmt`: Ein Widerspruch genügt, um die
    Zustimmung aller zu verhindern (auch wenn bei anderen Nachbarn die Verständigung offen ist und auch
    wenn das Gericht die Zustimmung dann ersetzen kann). -/
theorem ein_widerspruch_genuegt (a : Aenderung) (v : Verstaendigung)
    (rest : List (Verstaendigung × Reaktion)) (heute : Tag) (k : Fristkalender) :
    ausgang a ((v, .widerspruch) :: rest) heute k ≠ .zugestimmt := by
  unfold ausgang
  cases a.beeintraechtigungMoeglich with
  | nein => simp
  | offen => simp
  | ja =>
    have hw : alleZugestimmtW a.art ((v, .widerspruch) :: rest) heute k = .nein := by
      unfold alleZugestimmtW
      simp only [List.foldl, zustimmungGiltW, Grundlagen.Wertung.Wertung.und]
      exact foldl_und_nein a.art rest heute k
    rw [hw]
    cases ersetzbarW a <;> simp

/-- **Satz (vor Fristablauf bei Schädigung immer `zustimmungFehlt`, AP 177):** Ist Zustimmung nötig
    (`beeintraechtigungMoeglich = ja`) und liegt eine Schädigung vor (`keineSchaedigung = nein`), so
    liefert `ausgang` vor Ablauf der Zweimonatsfrist eines Schweigenden immer `zustimmungFehlt`, gleich wie
    dessen Wertung `beschreibungKlar` steht (auch bei `offen`). -/
theorem ausgang_vor_fristablauf_schaedigung (a : Aenderung) (v : Verstaendigung)
    (rest : List (Verstaendigung × Reaktion)) (heute : Tag) (k : Fristkalender)
    (hbm : a.beeintraechtigungMoeglich = .ja) (hks : a.keineSchaedigung = .nein)
    (hfr : inWiderspruchsfrist k v.zugang heute = .ja) :
    ausgang a ((v, .still) :: rest) heute k = .zustimmungFehlt := by
  have hz : zustimmungGiltW a.art v .still heute k = .nein := by
    unfold zustimmungGiltW
    have hnf : fiktion a.art v none heute k ≠ .zustimmungFingiert :=
      fiktion_nie_vor_fristablauf a.art v none heute k hfr
    have hno : fiktion a.art v none heute k ≠ .widerspruchsfristOffen := by
      unfold fiktion
      simp only [hfr]
      split <;> try simp
      split <;> try simp
      split <;> simp
    cases hf : fiktion a.art v none heute k with
    | zustimmungFingiert => exact absurd hf hnf
    | widerspruchsfristOffen => exact absurd hf hno
    | verstaendigungOffen => simp [hfr]
    | _ => rfl
  have haz : alleZugestimmtW a.art ((v, .still) :: rest) heute k = .nein := by
    unfold alleZugestimmtW
    simp only [List.foldl, hz, Grundlagen.Wertung.Wertung.und]
    exact foldl_und_nein a.art rest heute k
  have he : ersetzbarW a = .nein := schaedigung_blockiert_immer a hks
  simp [ausgang, hbm, haz, he]

/-- Wer wesentlich und dauernd beeinträchtigt wäre (Abs 5 letzter Satz), muss trotz Schweigens nicht
    dulden. Das Modell gibt für diesen Fall `false` zurück (`darfOhneDuldung`). Beide Parameter sind
    `Bool` ohne Offen-Zustand; die Wertung `Aenderung.wesentlichUndDauernd` fließt hier nicht ein (die
    dreiwertige Fassung ist `ausgang`). -/
def darfOhneDuldung (fiktionGilt wesentlichUndDauernd : Bool) : Bool :=
  fiktionGilt && !wesentlichUndDauernd

/-- Wer wesentlich und dauernd beeinträchtigt wäre, muss nicht dulden, auch wenn die Fiktion gilt;
    sonst darf die Änderung auf die Fiktion gestützt werden. -/
theorem fiktion_wirkt_nicht_gegen_wesentliche :
    darfOhneDuldung true true = false ∧ darfOhneDuldung true false = true := by decide

/-- Lage des Issue #871: Eine Wallbox zum Langsamladen, obwohl der Anschluss an eine bestehende Ladeeinrichtung möglich und
    zumutbar ist, ohne Übung des Verkehrs und ohne wichtiges Interesse. Gericht: nicht ersetzbar. Zustimmungsfiktion (Abs 5,
    ohne diesen Vorbehalt): Wer nicht widerspricht, gilt als zustimmend; bei Widerspruch bleibt die Zustimmung aus. -/
theorem wallbox_anschluss_moeglich :
    let a : Aenderung := { art := .ladestation true, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .nein,
                           anschlussUnzumutbar := .nein, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                           beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    zustimmung a = .erforderlichVerweigerbar ∧
    ausgang a [(zugangJaenner, .still)] ⟨2027, 3, 11⟩ = .zugestimmt ∧
    ausgang a [(zugangJaenner, .widerspruch)] ⟨2027, 3, 11⟩ = .zustimmungFehlt ∧
    zustimmung { a with anschlussUnzumutbar := .ja } = .erforderlichErsetzbar ∧
    zustimmung { a with wichtigesInteresse := .ja } = .erforderlichErsetzbar := by decide +kernel

/-- § 16 Abs 2 Z 2: Wo der Vorbehalt greift und wo nicht, bei möglichem und zumutbarem Anschluss, ohne Übung des Verkehrs und
    ohne wichtiges Interesse. Barrierefreiheit und Leitungen bleiben ersetzbar, die Photovoltaikanlage am Balkon nicht. Für
    die nicht steckerfertige Anlage gibt es auch keine Zustimmungsfiktion (Abs 5): Schweigen ist keine Zustimmung. -/
theorem vorbehalt_grenzen :
    let a : Aenderung := { art := .barrierefrei, allgemeineTeile := true, ladePvAnschlussUnmoeglich := .nein,
                           anschlussUnzumutbar := .nein, uebungDesVerkehrs := .nein, wichtigesInteresse := .nein,
                           beeintraechtigungMoeglich := .ja, keineSchaedigung := .ja }
    zustimmung a = .erforderlichErsetzbar ∧
    zustimmung { a with art := .leitungenOderHeizung } = .erforderlichErsetzbar ∧
    zustimmung { a with art := .pvAnlageBalkon } = .erforderlichVerweigerbar ∧
    ausgang { a with art := .pvAnlageBalkon } [(zugangJaenner, .still)] ⟨2027, 3, 11⟩ = .zustimmungFehlt ∧
    ausgang { a with art := .pvSteckerfertig } [(zugangJaenner, .still)] ⟨2027, 3, 11⟩ = .zugestimmt := by decide +kernel

/-! ## Bestehende Einrichtung (OGH 5 Ob 158/23f) -/

/-- § 16 Abs 2 Z 2 Schlusssatz mit OGH 5 Ob 158/23f (Rn 8): Die Tatsache ‚Anschluss nicht möglich‘ als Wert für
    `Aenderung.ladePvAnschlussUnmoeglich`. Angeschlossen werden kann nur an eine errichtete Einrichtung; dass eine Anlage erst
    beschlossen ist, zählt nicht. Ob ein Anschluss an die errichtete Anlage technisch möglich ist, ist eine Angabe. Der OGH hat das zu einer
    Wallbox gesagt; für die Photovoltaikanlage am Balkon ist es eine Analogie (gleicher Wortlaut, keine Entscheidung gefunden). -/
def anschlussNichtMoeglich (errichtet technischAnschliessbar _anlageBeschlossen : Bool) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.ofBool (!(errichtet && technischAnschliessbar))

/-- Folgt aus der Definition (ausgewiesen): Ob die Errichtung beschlossen ist, ändert an der Tatsache nichts. -/
theorem anschluss_beschluss_unerheblich (e t : Bool) : anschlussNichtMoeglich e t true = anschlussNichtMoeglich e t false := rfl

/-- **Rechtsprechungssatz (OGH 5 Ob 158/23f, ECLI:AT:OGH0002:2023:0050OB00158.23F.1109.000):** Eine beschlossene, nicht
    errichtete Gemeinschaftsanlage hindert die ‚jedenfalls‘-Regel für die Wallbox zum Langsamladen nicht. Der Satz folgt aus der
    Definition `anschlussNichtMoeglich`, die Rn 8 abbildet; ohne jeden Beschluss (`b := false`) gilt er ebenso, darüber hatte der
    OGH nicht zu entscheiden. -/
theorem beschlossene_anlage_hindert_nicht (t b : Bool) (a : Aenderung) (hart : a.art = .ladestation true)
    (hu : a.ladePvAnschlussUnmoeglich = anschlussNichtMoeglich false t b) (hs : a.keineSchaedigung = .ja)
    (hf : a.fremdeObjekte = false) : ersetzbarW a = .ja := by
  apply langsamladen_ohne_anschluss_ersetzbar a hart _ hs hf
  have h : a.ladePvAnschlussUnmoeglich = .ja := by rw [hu]; rfl
  unfold Aenderung.anschlussW
  rw [hart]
  show Grundlagen.Wertung.Wertung.oder a.ladePvAnschlussUnmoeglich a.anschlussUnzumutbar = .ja
  rw [h]
  cases a.anschlussUnzumutbar <;> rfl

/-- Nicht-Leerheit: beschlossene, nicht errichtete Anlage gegen errichtete, anschließbare Anlage. -/
example :
    let a : Aenderung := { art := .ladestation true, allgemeineTeile := true, uebungDesVerkehrs := .nein,
                           wichtigesInteresse := .nein, anschlussUnzumutbar := .nein, keineSchaedigung := .ja,
                           ladePvAnschlussUnmoeglich := anschlussNichtMoeglich false false true }
    ersetzbarW a = .ja ∧ ersetzbarW { a with ladePvAnschlussUnmoeglich := anschlussNichtMoeglich true true true } = .nein := by
  decide

/-! ## Einzelladestation und gemeinsame Ladeanlage (Abs 8) -/

/-- § 16 Abs 8: Wer an seinem Stellplatz eine einzelne Ladevorrichtung angebracht hat, muss deren
    Nutzung unterlassen, wenn (1) die gemeinsame Ladeanlage in Betrieb genommen ist, (2) die
    Eigentümergemeinschaft das auf Grundlage eines Beschlusses verlangt (`ja`, `nein` von `gesamt`
    Anteilen nach § 24 Abs 4), (3) die elektrische Versorgung durch die gemeinsame Anlage besser
    genützt werden kann und (4) seit der Errichtung der Einzelladestation mindestens fünf Jahre
    (60 Monate) vergangen sind. -/
def muss_unterlassen (gesamt ja nein : Nat) (gemeinsameAnlageInBetrieb besserGenuetzt : Bool)
    (monateSeitErrichtung : Nat) : Bool :=
  Beschluss.beschlossen gesamt ja nein && gemeinsameAnlageInBetrieb && besserGenuetzt &&
    60 ≤ monateSeitErrichtung

/-- Vor Ablauf von fünf Jahren nie, auch bei Beschluss, laufender Anlage und besserer Nutzung. -/
theorem einzelladestation_fuenf_jahre (g j n m : Nat) (a b : Bool) (hm : m < 60) :
    muss_unterlassen g j n a b m = false := by
  simp [muss_unterlassen, Nat.not_le.mpr hm]

/-- Nicht-Leerheit: Nach 61 Monaten, mit Beschluss (60 von 100 Anteilen, 40 dagegen), laufender Anlage und
    besserer Nutzung muss die Nutzung unterlassen werden; ohne Beschluss (40 zu 60) nicht. -/
theorem unterlassen_beispiele :
    muss_unterlassen 100 60 40 true true 61 = true ∧
    muss_unterlassen 100 40 60 true true 61 = false ∧
    muss_unterlassen 100 60 40 false true 61 = false := by decide

end AustrianLawLean.WEG.Aenderung

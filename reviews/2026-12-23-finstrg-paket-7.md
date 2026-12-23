# Bericht: FinStrG Paket 7, §§ 98 bis 114 (Beweise, Auskünfte, Zeugen, Sachverständige, Augenschein), 23. 12. 2026

Branch `finstrg-paket-7`. Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Was dazukommt

* `FinStrG/Beweise.lean`: §§ 98, 100, 101, 114 (Zweifel, Verwertungsverbot, Daten aus der StPO, Verleitung zur Tat, Urkunden, Beweisanträge, Teilnahme an der Beweisaufnahme).
* `FinStrG/Auskunft.lean`: § 99 (Auskunftspflicht, Prüfungen, Telefon, Post, IP-Adressen, Identität und Fingerabdrücke, Bankauskunft, Zustellung und Beschwerde).
* `FinStrG/Zeugen.lean`: §§ 102 bis 108 (Vernehmungsverbote, Aussageverweigerung, Vorladung, Zwang, Belehrung, Eid, Gebühren).
* `FinStrG/Sachverstaendige.lean`: §§ 109 bis 113 (Bestellung, Enthebung, Ablehnung, Eid, Gebühren, Dolmetscher, Augenschein).
* `Fragen/FinanzstrafrechtBeweise.lean`: sieben Fragen.
* `FinStrG/Geltung.lean`: fünf Novellen und ihre Grenztage (`novellen_grenztage_beweise`); sonst nur der Kopf.

Wiederverwendet: `BWG.Bankgeheimnis` (Brücke `bankauskunft_wie_38_bwg`), `StPO.DatenAmtshilfe`, `ZPO.Urkundenbeweis292`, `GebAG.Zeuge`, `StGB` (Angehörige), `BAO.Fristen`, `FinStrG.Beschlagnahme`, `Befangenheit`, `Beteiligte`, `Rechtsschutzbeauftragter`, `Zustaendigkeit`.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `Beweise.zugrundeZuLegen` | § 98 Abs 3 | „so darf die Tatsache nicht zum Nachteil des Beschuldigten oder der Nebenbeteiligten als erwiesen angenommen werden“ |
| `vomVerbotErfasst`, `verwertbar` | § 98 Abs 4, § 99 Abs 6 | „des § 84 Abs. 4 erster und letzter Satz, des § 89 Abs. 3, 4, 8 oder 9, des § 103 lit. a bis c oder des § 106 Abs. 2“ |
| `datenAusStpo` | § 98 Abs 5 | „unter den Bedingungen des § 76 Abs. 4 StPO“ |
| `verleitungVerboten`, `verfolgungUnterbleibt` | § 100 | „zur Begehung, Fortsetzung oder Vollendung eines Finanzvergehens“; „hat die Finanzstrafbehörde abzusehen“ |
| `stattzugeben`, `ablehnungFormgerecht` | § 114 Abs 2 | „falls dies im Interesse der Wahrheitsfindung notwendig erscheint“; „samt Gründen zu verkünden und protokollarisch festzuhalten“ |
| `teilhabe` | § 114 Abs 3 | „wenn besondere Umstände gegen ihre Beteiligung sprechen“; „die eine spätere Wiederholung nicht zulassen“ |
| `auskunftspflicht`, `strukturierteDaten` | § 99 Abs 1 | „von jedermann Auskunft für Zwecke des Finanzstrafverfahrens“; „Soweit dies der zur Auskunft verpflichteten Person zumutbar ist“ |
| `darfPruefen` | § 99 Abs 2 | „anzuordnen oder selbst durchzuführen“ |
| `dienstauskunft` | § 99 Abs 3, 4 | „Namen, Anschrift und Nutzernummer eines bestimmten Anschlusses“; „von den Betreibern von Post- und Paketdiensten“ |
| `ipAbfrage` | § 99 Abs 3a | „vorsätzliches Finanzvergehen, ausgenommen Finanzordnungswidrigkeiten“; „soweit dies für eine Auskunft nach Z 2 erforderlich ist“; „noch rechtmäßig verarbeitet werden“ |
| `anordnungsbefugt` | § 99 Abs 3a, 6 | „auf Anordnung des Vorsitzenden eines Spruchsenates (§ 65 Abs. 1)“ |
| `identitaetsfeststellung`, `fingerabdruecke` | § 99 Abs 5 | „soweit dies zur Identitätsfeststellung erforderlich ist“; „auf Grund bestimmter Tatsachen angenommen werden kann, dass sie Spuren hinterlassen haben“ |
| `bankgeheimnisAufgehoben` | § 38 Abs 2 Z 1 BWG | bis 2015 „eingeleiteten Strafverfahren“, seit 2016 „in einem Strafverfahren wegen vorsätzlicher Finanzvergehen“ |
| `bankauskunft` | § 99 Abs 6 | „bedürfen einer Anordnung des Vorsitzenden eines Spruchsenates“; „ausgenommen die Einsicht in das Kontenregister“ |
| `zustellungAufschiebbar` | § 99 Abs 3a, 6 | „gefährdet wäre und dies notwendig und verhältnismäßig ist“; „solange durch sie der Zweck der Ermittlungen gefährdet wäre“ |
| `darfBeschwerde` | § 99 Abs 3a, 6, § 74b | „Der Beschuldigte und jeder durch die Ermittlungsmaßnahme Betroffene“; „dem Beschuldigten und den aus der Geschäftsverbindung verfügungsberechtigten Personen“ |
| `vernehmungsverbot` | § 103 | „insofern sie der Pflicht zur Geheimhaltung nicht entbunden sind“; „die Nebenbeteiligten des Verfahrens“ |
| `berechtigt`, `darfSchweigen` | § 104 | „von der er nicht gültig entbunden wurde“; „glaubhaft zu machen“ |
| `mussVorlegen` | § 102 Abs 4 | „die sich auf bestimmt zu bezeichnende Tatsachen beziehen“ |
| `kostenersatzMoeglich`, `vorfuehrung` | § 105 | „abgesehen von Zwangsstrafen“; „wenn dies in der Vorladung angedroht war“ |
| `belehrungKorrekt`, `vorhaltKorrekt` | § 106 Abs 1, 3 | „erforderlichenfalls“; „sind möglichst zu vermeiden“ |
| `vorladungVollstaendig` | § 102 Abs 2, § 91 Abs 2 BAO | „welche Folgen an ein Ausbleiben geknüpft sind“ |
| `zwangsstrafe` | § 105, § 91 Abs 3, § 111 Abs 3 BAO | „in der Vorladung angedroht und die Vorladung zu eigenen Handen zugestellt“; „5 000 Euro“ |
| `ordnungsstrafe` | § 112 Abs 2, 5 BAO | „nach vorausgegangener Androhung“; „Ordnungsstrafe bis 700 Euro“ |
| `vereidigung`, `eidesabnahme` | § 107 | „Tatsachen von besonderer Tragweite“; „unbedingt erforderlich“ |
| `Zeugen.ersatzBis`, `Sachverstaendige.ersatzBis` | §§ 108, 112 | „binnen zwei Wochen nach der Vernehmung“; „binnen zwei Wochen ab Erstattung des Gutachtens“ |
| `beiziehung`, `folgepflicht` | § 109 | „wenn es mit Rücksicht auf die Besonderheit des Falles geboten erscheint“; „öffentlich als Erwerb ausübt“ |
| `enthebung`, `ablehnung` | § 110 | „Öffentlich Bedienstete“; „aus dienstlichen Gründen untersagt wird“; „die die Fachkunde des Sachverständigen in Zweifel stellen“ |
| `eidschritt` | § 111 | „wegen der besonderen Tragweite des Falles für erforderlich hält“ |
| `einbindung`, `verteidigerKorrekt`, `vertrauenspersonBeantragbar` | § 113 Abs 1 | „wenn dies zweckdienlich ist“; „kann ihm nicht versagt werden“; „kann beantragen“, „eine Person seines Vertrauens“ |

Aus der Rechtsprechung und nicht aus dem Gesetz: Beschuldigte sind keine Zeugen (VwGH 88/16/0002), keine Fernwirkung des Verwertungsverbotes (90/14/0238), Schutz der Unterlagen des Klienten beim verdächtigen Parteienvertreter (96/15/0225), Gründe für die Ablehnung von Beweisanträgen (86/16/0199), die Androhung der Zwangsstrafe mit einem Betrag (90/09/0181, ein Disziplinarfall), Auskunft schon vor der Einleitung (92/13/0036).

## Befunde

* **Was durch Drohung erlangt wurde, ist unverwertbar; für Versprechungen und Täuschungen sagt § 98 Abs 4 das nicht.**
* **Ein verbotener Beweis darf auf die Spur zu weiteren führen.**
* **Wer zur Tat verleitet wurde, wird seit 22. Juli 2023 deswegen nicht verfolgt.**
* **Kontobewegungen nur auf Anordnung eines Senatsvorsitzenden, der Inhaber eines Telefonanschlusses auf bloßes Verlangen.**
* **Für Bankauskünfte muss das Strafverfahren seit 1. Jänner 2016 nicht mehr förmlich eingeleitet sein.**
* **Für unzulässige Abfragen von IP-Adressen fehlt ein Verwertungsverbot,** für Bankauskünfte gibt es eines.
* **Zwei behobene Fehler im Gesetz:** § 98 Abs 4 verwies von 1. Jänner bis 26. Juni 2008 auf den falschen Absatz des § 84. Die Änderung des § 99 durch BGBl. I Nr. 98/2025 passte nicht zum Text und wurde zum 1. Juli 2026 nachgeholt. Eine Fehlerseite ist nicht angelegt, weil beide behoben sind.
* **Der Sachverständigeneid hat eine niedrigere Schwelle als der Zeugeneid.**

## Auslegungen, bitte prüfen

* **Versprechungen und Vorspiegelungen:** kein Verwertungsverbot, nach OGH 15 Os 3/92 (taxativ). Gegenlesart `vomVerbotErfasstWeit`.
* **Anordnung durch einen anderen Vorsitzenden, 1. Jänner bis 30. Juni 2026:** `offen`.
* **Beschwerde der Bank oder des Anbieters seit 2016, Beschwerde des Beschuldigten gegen den Bescheid an die Bank 2011 bis 2015:** `offen`.
* **Aufschub der Zustellung:** bei Banken ohne Verhältnismäßigkeit `offen`; nach dem Ende des Untersuchungsverfahrens bei beiden `offen`.
* **Aussage des Beschuldigten, der als Zeuge vernommen wurde, gegen ihn selbst:** `offen`.
* **Ausschluss des Beschuldigten vom Augenschein (§ 113 gegen § 114 Abs 3):** `offen`.
* **Zwangsstrafe ohne angedrohten Betrag, Vorlage anderer Gegenstände, Vorladung ohne Hinweis auf Zeugengebühren:** `offen`.
* **Fingerabdrücke von Verdächtigen ohne Verfolgungshandlung:** `offen`.
* **Parteienvertreter nach der Entbindung (§ 104 Abs 2):** `offen`.
* **Vorführung:** nur ohne Entschuldigung. Gegenlesart `vorfuehrungWortlaut`. Die Verhältnismäßigkeit ist Eingabe, steht aber nicht in § 105.
* **Verleitung nur zur Fortsetzung oder Vollendung, Verleitung vor 2023, verlocktes Geständnis als Beweis:** `offen`.
* **Ablehnung des Sachverständigen (§ 110 Abs 3):** Seine eigene Rolle macht ihn nicht befangen. Gegenlesart `ablehnungWoertlich`.
* **Vertrauensperson beim Augenschein, wenn der bloß verständigte Beschuldigte selbst kommt:** `offen`.

## Gesucht

OGH, VwGH und VfGH nach Norm, beim VwGH zu §§ 98, 99 und 114 auch nach Absätzen, und im Volltext; Suchworte, Trefferzahlen und gelesene Mengen stehen in den Modulköpfen. Materialien: ErläutRV 874 BlgNR XXIV. GP, 684 und 685 BlgNR XXV. GP, 190 BlgNR XXVI. GP, 2086 BlgNR XXVII. GP, 504 BlgNR XXVIII. GP. **Nicht durchsucht:** Entscheidungen des Bundesfinanzgerichts in der Findok.

## Nicht enthalten

* Durchlaufstelle (§ 99 Abs 3b), Versiegelung bei der Bank (2011 bis 2015), Einsicht in das Kontenregister, Bemessung von Zwangsstrafen, Höhe der Gebühren, Beweiswürdigung.
* § 99 Abs 5 (Mitwirkung, Anlass, Abgleich, Vernichtung), § 99 Abs 6 (keine Begründung an die Bank, Geheimhaltung), § 102 Abs 3, § 107 Abs 2, § 114 Abs 3 Satz 3 und letzter Satz: nur im Modulkopf, mit Grund.
* Issues #41 und #42 bleiben offen.

## Veröffentlichte Ergebnisse, die sich ändern

* Keine. Sieben Fragen sind neu.

## Prüfungen

* **Build:** `lake build --wfail` aller Module, die ein FinStrG-Modul importieren, auf dem Stand mit eingemischtem main: ohne Fehler und Warnung.
* **Mutation,** getötete von gültigen Mutanten, nach den Änderungen aus dem Review: Zeugen 84 von 98, Beweise 64 von 70, Auskunft 69 von 76, Sachverständige 45 von 50. Die Überlebenden vertauschen nur die Seiten von `Wertung.und` oder `Wertung.oder` und sind gleichwertig, ebenso `dolmetscherErsatzBis` (Gutachten statt Entlassung). Ohne gültigen Mutanten blieben `kostenersatzMoeglich`, `dienstauskunft`, `Sachverstaendige.ersatzBis` und `Ende.tag`; sie sind durch Beispiele belegt.
* **Skripte:** `check_sources.sh --ohne-tests` und die Python-Tests in `verify/` ohne Fehler; `zitate.py` für die neuen Module ohne Fehlzitat; `hinweise.py --nur-fehler` ohne Treffer in FinStrG. `zitate_gate.py` meldet lokal nur `BVG/Gleichheit.lean`; diese Datei ändert der Zweig nicht.
* **Zitate:** Gesetz, Rechtsprechung und Materialien sind maschinell gegen die geladenen Texte abgeglichen, bei der Rechtsprechung auch, ob das Zitat aus der genannten Entscheidung stammt.
* **Doppelte Satznamen:** keine.
* **Nicht gelaufen:** das Gate, der volle Build und die Linkprüfung.

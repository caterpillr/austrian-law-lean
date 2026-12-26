# Übersicht Formvorschriften (26. Dezember 2026)

Seite `site/formvorschriften.md`, Modul `Formvorschriften/Uebersicht.lean` (40 Zeilen), Entscheidungsbaum `testament-form`,
vier Fragen, Test `verify/test_uebersicht_formvorschriften.py`.

## Zeile → Funktion → Bestimmung

| Zeile | Funktion | § (Dokumentnummer) |
|---|---|---|
| Sache kaufen (Kaufhaus, Flohmarkt) | `formwirkung` | § 883 ABGB (`NOR12018607`) |
| Online bestellen | `onlineGebunden`, `telefonGebunden`, `ruecktrittForm` | § 8 FAGG (`NOR40279254`) |
| Dienstleistung am Telefon (Anruf der Firma) | `onlineGebunden`, `telefonGebunden`, `ruecktrittForm` | § 9 FAGG (`NOR40192492`) |
| Rücktritt von Online- oder Telefonkauf | `onlineGebunden`, `telefonGebunden`, `ruecktrittForm` | § 13 FAGG (`NOR40162339`) |
| Etwas schenken, das erst später übergeben wird | `gueltigNachNotariatsaktsgesetz` | § 943 ABGB (`NOR12018669`), § 1 NotAktG (`NOR40108891`) |
| Geld ohne Zinsen verleihen, Geld kommt später | `form984` | § 984 ABGB (`NOR40117754`) |
| Bürgen | `Buergschaft.gueltig` | § 1346 ABGB (`NOR12019091`), § 1432 (`NOR12019178`) |
| Kreditvertrag als Verbraucher | `erstellungsPflichtErfuellt` | § 20 VKrG (`NOR40278366`) |
| Unbefristet mieten | `formwirkung` | § 883 ABGB (`NOR12018607`) |
| Mietvertrag befristen (wenn das MRG gilt) | `giltAlsUnbefristet` | § 29 MRG (`NOR40273695`) |
| Wohnung als Mieterin oder Mieter kündigen (MRG) | `formWirksam` | § 33 MRG (`NOR40105103`) |
| Mietvertrag als Vermieterin oder Vermieter kündigen (MRG) | `formWirksam` | § 33 MRG (`NOR40105103`) |
| Wohnung oder Grundstück kaufen (Vertrag) | `formwirkung` | § 883 ABGB (`NOR12018607`) |
| Ins Grundbuch eingetragen werden | `beglaubigungNoetig` | § 31 GBG (`NOR40204928`) |
| Bauträgervertrag | `formmangelGeltend` | § 3 BTVG (`NOR12039317`) |
| Makler allein beauftragen (Verbraucher) | `wirksamAbs1` | § 31 KSchG (`NOR12039285`) |
| Wohnungseigentum vereinbaren | `maengel` | § 3 WEG (`NOR40138439`) |
| Testament selbst schreiben | `pruefeEigenhaendig`, `pruefeFremdhaendig` | § 578 ABGB (`NOR40172855`), § 601 (`NOR40172866`) |
| Testament tippen oder schreiben lassen | `pruefeEigenhaendig`, `pruefeFremdhaendig` | § 579 ABGB (`NOR40172856`) |
| Erbvertrag (Ehegatten) | `erbvertragGueltigkeit` | § 1249 ABGB (`NOR40173053`) |
| Auf Erbe oder Pflichtteil verzichten | `verzichtFormgueltig` | § 551 ABGB (`NOR40172833`) |
| Ehepakt | `noetig` | § 1 NotAktG (`NOR40108891`) |
| Heiraten, eingetragene Partnerschaft | `formEingehalten`, `formGewahrt` | § 17 EheG (`NOR12024727`), § 6 EPG (`NOR40112707`) |
| Vorsorgevollmacht | `Form.erfuellt` | § 262 ABGB (`NOR40193068`) |
| Verbindliche Patientenverfügung | `status` | § 6 PatVG (`NOR40211861`) |
| Vaterschaft anerkennen | `formgerecht145` | § 145 ABGB (`NOR40258356`) |
| Arbeitsvertrag schließen | `formwirkung` | § 883 ABGB (`NOR12018607`) |
| Dienstzettel bekommen | `formErfuellt` | § 2 AVRAG (`NOR40260833`) |
| Einvernehmlich lösen (schwanger oder bis 4 Monate nach der Geburt) | `einvernehmlich` | § 10 MSchG (`NOR40178133`) |
| Lehrvertrag schließen | `schriftformEingehalten` | § 12 BAG (`NOR40221623`) |
| Lehre auflösen | `pruefe` | § 15 BAG (`NOR40221636`) |
| Neuen Verein anzeigen | `vollstaendig` | § 11 VerG (`NOR40239112`) |
| GmbH gründen | `formErfordernis4` | § 4 GmbHG (`NOR40208405`) |
| GmbH-Anteil übertragen | `formerfordernis76` | § 76 GmbHG (`NOR40233217`) |
| GmbH-Vertrag ändern | `formBeschluss49` | § 49 GmbHG (`NOR12023048`) |
| Ins Firmenbuch anmelden | `beglaubigungErforderlich` | § 11 UGB (`NOR40248501`) |
| Antrag bei einer Behörde | `erlaubt`, `schriftlichZulaessig` | § 13 AVG (`NOR40280794`) |
| Berufung oder Beschwerde in der Verwaltung | `erlaubt`, `schriftlichZulaessig` | § 13 AVG (`NOR40280794`) |
| Eingabe an das Finanzamt | `istEingabe` | § 85 BAO (`NOR40104644`), § 86a (`NOR40254846`) |
| Schriftsatz an das Zivilgericht | `wegZulaessig` | § 74 ZPO (`NOR12020207`) |

## Neu gelesen und angelegt

§ 1 NotAktG, § 4 SVG, §§ 8, 9, 13 FAGG, § 20 Abs 1 VKrG 2026, § 2 AVRAG, § 12 BAG, § 10 Abs 7 MSchG, § 551 Abs 1 ABGB,
§§ 85, 86a BAO (mit zwei VwGH-Rechtssätzen).

## Lesarten

* ‚Mündlich reicht‘ bei Kauf, unbefristeter Miete, Liegenschaftskauf und Arbeitsvertrag: § 883 ABGB, kein Gesetz mit
  Formgebot gelesen. Das ist eine Aussage über das Fehlen einer Vorschrift.
* Verglichen werden je Zeile nur die Formen in `stufen`, nicht alle denkbaren.
* E-Mail ist keine Unterschrift (OGH RS0126251). Für die Mieterkündigung nach § 33 MRG ist das nicht entschieden (keine
  Entscheidung gefunden mit den Abfragen „MRG §33“ und „E-Mail“, „schriftlich Kündigung Unterschrift“ und im Volltext
  „Kündigung Mieter per E-Mail unwirksam Schriftform“).
* ‚Text, etwa E-Mail‘ bei der Vereinsanzeige stützt sich auf § 13 Abs 2 AVG, beim Telefonvertrag auf die Lesart, dass die
  Annahme auf dauerhaftem Datenträger keine Unterschrift verlangt.
* Gericht: nur Zivilgerichte; die E-Mail ist im Modul offen.

## Was fehlt

* Kündigung im Arbeitsverhältnis (§ 20 AngG nennt keine Form): nur als Hinweis ohne Modell.
* Strafverfahren, Verwaltungsgerichte, Verbraucherklauseln über die Form (§ 4 Abs 3 SVG), Notariatskosten, Muster.
* Nottestament und notarielles Testament im Einzelnen.

## Korrekturen an veröffentlichten Ergebnissen

Keine. Die Paragrafen der Module mit Stand 4. Dezember (ABGB, MRG, WEG, PatVG, BAG) wurden gegen die heutige RIS-Fassung
über die Hashes geprüft; für die hier benutzten Paragrafen keine Abweichung. Der Lauf meldet außerhalb dieses Pakets leere
Texte bei MRG §§ 53 bis 56 und nicht mehr auffindbare ABGB-Übergangsartikel.

## Prüfung

Mutation (`tools/mutiere.py -j 1`): neun kleine Module ohne Überlebende (ein Überlebender in `BAG/Lehrvertrag` mit einem
ergänzten Satz getötet); Übersicht: 604 Mutanten, 542 gültig, 387 getötet,
155 überlebt, 62 ungültig. Die Überlebenden sind: die schwächeren Vergleichsformen in `stufen` (78), über die die Seite
nichts behauptet; geänderte Argumente oder Felder in Aufrufen und Hilfswerten, die das Ergebnis der Fachfunktion nicht
beeinflussen (die übrigen). Ein Satz, der nur die Definition von `noetig` wiederholte, ist durch `muendlich_genuegt_nur`
ersetzt. Entscheidungsbaum: 23 gültige Mutanten, 22 getötet; überlebt nur die Farbe des Anfangsknotens.
Seitentest mit 14 absichtlichen Änderungen (Form, Folge, RIS-Nummer, Linktext, Modulpfad, gelöschte Zeile, Zahl im Hinweis,
Zeugenzahl, Rechtssatznummer, Stand, Überschrift, Bild, Tabellensatz, Bezeichnung im Modul): alle erkannt.

# Übersicht Formvorschriften (26. Dezember 2026)

Seite `site/formvorschriften.md`, Modul `Formvorschriften/Uebersicht.lean` (44 Zeilen), Entscheidungsbaum `testament-form`,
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
| Einvernehmlich lösen (schwanger, nach der Geburt oder in Karenz) | `einvernehmlich` | § 10 MSchG (`NOR40178133`), § 15 (`NOR40255811`), § 7 VKG (`NOR40052586`) |
| Lehrvertrag schließen | `schriftformEingehalten` | § 12 BAG (`NOR40221623`) |
| Lehre auflösen | `pruefe` | § 15 BAG (`NOR40221636`) |
| Neuen Verein anzeigen | `vollstaendig` | § 11 VerG (`NOR40239112`) |
| GmbH gründen | `formErfordernis4` | § 4 GmbHG (`NOR40208405`) |
| GmbH-Anteil übertragen | `formerfordernis76` | § 76 GmbHG (`NOR40233217`) |
| GmbH-Vertrag ändern | `formBeschluss49` | § 49 GmbHG (`NOR12023048`) |
| Ins Firmenbuch anmelden | `beglaubigungErforderlich` | § 11 UGB (`NOR40248501`) |
| Antrag bei einer Behörde | `erlaubt` | § 13 AVG (`NOR40280794`) |
| Einspruch gegen eine Strafverfügung | `einspruchFormZulaessig` | § 49 VStG (`NOR40205647`) |
| Beschwerde gegen einen Bescheid | `erlaubt`, `schriftlichZulaessig` | § 13 AVG (`NOR40280794`) |
| Eingabe an das Finanzamt | `istEingabe` | § 85 BAO (`NOR40274628`, ab 2027), § 86a (`NOR40274630`), § 2 Telekopie-Verordnung (`NOR40036302`) |
| Schriftsatz an das Zivilgericht | `wegZulaessig` | § 74 ZPO (`NOR12020207`) |
| Klage ohne Anwalt | `klageZuProtokoll` | § 434 ZPO (`NOR40030263`), § 39 ASGG (`NOR40124905`) |
| Haustürgeschäft: Rücktritt | `erklaerungsweiseZulaessig` | § 3 KSchG (`NOR40204682`) |
| Einvernehmliche Scheidung | `vereinbarungFormgerecht` | § 55a EheG (`NOR40146894`) |

## Neu gelesen und angelegt

§ 1 NotAktG, § 4 SVG, §§ 8, 9, 13 FAGG, § 20 Abs 1 VKrG 2026, § 2 AVRAG, § 12 BAG, § 10 Abs 7 MSchG, § 551 Abs 1 ABGB,
§§ 85, 86a BAO (mit zwei VwGH-Rechtssätzen).

## Lesarten

* ‚Mündlich reicht‘ bei Kauf, unbefristeter Miete, Liegenschaftskauf und Arbeitsvertrag: § 883 ABGB, kein Gesetz mit
  Formgebot gelesen. Das ist eine Aussage über das Fehlen einer Vorschrift.
* Verglichen werden je Zeile nur die Formen in `stufen`, nicht alle denkbaren.
* E-Mail ist keine Unterschrift (OGH RS0126251). Für die Mieterkündigung nach § 33 MRG ist das entschieden: OGH 8 Ob 102/16g
  und 8 Ob 74/24a (eine gewöhnliche E-Mail genügt nicht; qualifiziert signierte E-Mail, unterschriebenes Telefax und
  eingescannter unterschriebener Brief genügen).
* ‚Text, etwa E-Mail‘ bei der Vereinsanzeige stützt sich auf § 13 Abs 2 AVG, beim Telefonvertrag auf die Lesart, dass die
  Annahme auf dauerhaftem Datenträger keine Unterschrift verlangt.
* Gericht: nur Zivilgerichte; die E-Mail ist im Modul offen.

## Was fehlt

* Kündigung im Arbeitsverhältnis (§ 20 AngG nennt keine Form; § 32 VBG): nur als Hinweis auf der Seite.
* Strafverfahren vor Gericht, Verwaltungsgerichte, Verbraucherklauseln über die Form (§ 4 Abs 3 SVG), Notariatskosten, Muster.
* Nottestament und notarielles Testament im Einzelnen.

## Korrekturen an veröffentlichten Ergebnissen

Keine. Die Paragrafen der Module mit Stand 4. Dezember (ABGB, MRG, WEG, PatVG, BAG) wurden gegen die heutige RIS-Fassung
über die Hashes geprüft; für die hier benutzten Paragrafen keine Abweichung. Der Lauf meldet außerhalb dieses Pakets leere
Texte bei MRG §§ 53 bis 56 und nicht mehr auffindbare ABGB-Übergangsartikel.

## Prüfung

Mutation nach der Behebung des Reviews: siehe den Abschnitt ‚Erledigung‘ in
`reviews/2026-12-26-uebersicht-formvorschriften-review.md`. Der Seitentest prüft jetzt auch die Antworten in
`Fragen/Formvorschriften.lean`, die Knotentexte des Baums (DOT und SVG) und den Kurztext in `site/build.py`.

## Gate

Volles Gate am 26. Dezember 2026 auf `6c501d62f`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).

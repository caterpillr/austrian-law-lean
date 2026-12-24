import AustrianLawLean.OeZG.Geltung
import AustrianLawLean.ARG.Feiertage

/-!
# Öffnungszeitengesetz 2003: Offenhaltezeiten, Wochenhöchstmaß, Sonn- und Feiertage, Strafe (§§ 3 bis 6, 8 bis 11 ÖZG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (die Fassung ab 1. Jänner 2027 wurde mit `--datum
2027-06-01` abgefragt und ist für § 4 unverändert). Öffnungszeitengesetz 2003 (Gesetzesnummer 20002816):
§ 3 (`NOR40090391`), § 4 (`NOR40090392`), § 4a (`NOR40090393`), § 5 (`NOR40090394`), § 6 (`NOR40090395`),
§ 8 (`NOR40042365`), § 9 (`NOR40042366`), § 10 (`NOR40042367`), § 11 (`NOR40090396`); Arbeitsruhegesetz § 27
(`NOR40243262`).

Zitate:
* **§ 3 ÖZG:** „Die Bestimmungen dieses Bundesgesetzes regeln das Offenhalten der Verkaufsstellen (§ 1). An
  Samstagen nach 18 Uhr, an Sonntagen, an Feiertagen (§ 7 Abs. 2 des Arbeitsruhegesetzes) und an Montagen
  bis 6 Uhr sind die Verkaufsstellen, soweit sich nicht nach den folgenden Bestimmungen anderes ergibt,
  geschlossen zu halten.“
* **§ 4 Abs 1 ÖZG:** „Die Verkaufsstellen (§ 1) dürfen, soweit sich nicht nach den folgenden Bestimmungen
  anderes ergibt, an Montagen bis Freitagen von 6 Uhr bis 21 Uhr, an Samstagen von 6 Uhr bis 18 Uhr offen
  gehalten werden.“
* **§ 4 Abs 2 ÖZG:** „Bäckereibetriebe dürfen ab 5.30 Uhr offen gehalten werden, soweit der Landeshauptmann
  keine Festlegung der Offenhaltezeiten gemäß § 4a Abs. 1 Z 1 trifft.“
* **§ 4 Abs 3 ÖZG:** „Die Gesamtoffenhaltezeit gemäß Abs. 1 und 2 darf innerhalb einer Kalenderwoche 72
  Stunden nicht überschreiten.“
* **§ 4a Abs 1 ÖZG:** „Der Landeshauptmann kann nach Anhörung der zuständigen gesetzlichen
  Interessenvertretungen der Arbeitgeber und Arbeitnehmer sowie unter Berücksichtigung der
  Einkaufsbedürfnisse der Bevölkerung, insbesondere auch der am Pendelverkehr zwischen Wohn- und Arbeitsort
  teilnehmenden Berufstätigen, und der Einkaufsbedürfnisse der Touristen sowie besonderer regionaler und
  örtlicher Gegebenheiten mit Verordnung festlegen, dass die Verkaufsstellen an Werktagen ausgenommen
  Samstag 1. ab 5 Uhr offen gehalten werden dürfen oder 2. in besonders wichtigen Tourismusorten oder
  touristisch besonders wichtigen Teilen von Orten über 21 Uhr hinaus offen gehalten werden dürfen oder 3.
  aus Anlass von Orts- und Straßenfesten insbesondere in historischen Orts- oder Stadtkernen oder in
  Gebieten, in denen bedeutende Veranstaltungen stattfinden, am Tag der Veranstaltung über 21 Uhr hinaus
  offen gehalten werden dürfen oder 4. […]“
* **§ 4a Abs 2 ÖZG:** „Für Verkaufsstellen von Bäckereibetrieben, Verkaufsstellen für Naturblumen,
  Verkaufsstellen für Süßwaren und Verkaufsstellen für Obst und Gemüse kann der Landeshauptmann durch
  Verordnung eine 72 Stunden übersteigende wöchentliche Gesamtoffenhaltezeit festlegen; in einer solchen
  Verordnung kann der Landeshauptmann auch bestimmen, dass die genannten Verkaufsstellen am Samstag nach 18
  Uhr offen gehalten werden dürfen.“
* **§ 5 Abs 1 ÖZG:** „An Samstagen nach 18 Uhr, an Sonntagen, an Feiertagen und an Montagen bis 6 Uhr dürfen
  die Verkaufsstellen nur für Verkaufstätigkeiten offen gehalten werden, für die durch Verordnungen gemäß Abs.
  2 bis 4 bestimmte Offenhaltezeiten festgelegt wurden.“
* **§ 5 Abs 2 ÖZG** (Satz 1): „Für Verkaufstätigkeiten, für die an Samstagen nach 18 Uhr, an Sonntagen, an
  Feiertagen oder an Montagen bis 6 Uhr ein besonderer regionaler Bedarf besteht, hat der Landeshauptmann
  nach Anhörung der zuständigen gesetzlichen Interessenvertretungen der Arbeitgeber und Arbeitnehmer durch
  Verordnung jene Zeiten festzulegen, in denen diese Tätigkeiten an Samstagen nach 18 Uhr, an Sonntagen, an
  Feiertagen oder an Montagen bis 6 Uhr ausgeübt werden dürfen.“
* **§ 6 Abs 1 ÖZG:** „Am 24. Dezember, sofern dieser auf einen Werktag fällt, dürfen die Verkaufsstellen von 6
  Uhr bis 14 Uhr offen gehalten werden. Die Verkaufsstellen für Süßwaren und für Naturblumen dürfen bis 18
  Uhr offen gehalten werden; Christbäume dürfen bis 20 Uhr verkauft werden.“
* **§ 6 Abs 2 ÖZG:** „Am 31. Dezember, sofern dieser auf einen Werktag fällt, dürfen die Verkaufsstellen von
  6 Uhr bis 17 Uhr offen gehalten werden. Die Verkaufsstellen für Lebensmittel dürfen bis 18 Uhr offen
  gehalten werden. Die Verkaufsstellen für Süßwaren, für Naturblumen und für Silvesterartikel dürfen bis 20
  Uhr offen gehalten werden.“
* **§ 8 ÖZG:** „Die für eine Verkaufsstelle, ausgenommen eine Verkaufsstelle gemäß § 7 Z 4 und 5, geltenden
  Ladenöffnungszeiten sowie der Zeitpunkt, ab welchem diese Ladenöffnungszeiten gelten, sind an der
  Verkaufsstelle so kundzumachen, dass sie sowohl während als auch außerhalb der Öffnungszeiten der
  Verkaufsstelle ersichtlich sind.“
* **§ 9 ÖZG:** „Der Kleinverkauf von Waren im Umherziehen (§§ 53 und 53a GewO 1994) und im Straßenhandel ist
  während der Zeit, in der die Verkaufsstellen für solche Waren offen gehalten werden dürfen, zulässig.“
* **§ 10 ÖZG:** „Kunden, die am Ende der Ladenöffnungszeit im Laden oder bei der sonstigen Verkaufsstelle
  anwesend sind, dürfen ungeachtet der vorstehenden Bestimmungen noch bedient werden.“
* **§ 11 ÖZG:** „Wer entgegen den Bestimmungen dieses Bundesgesetzes oder der auf Grund dieses
  Bundesgesetzes erlassenen Verordnungen seine Verkaufsstelle nicht geschlossen hält, Waren verkauft,
  Bestellungen entgegennimmt oder die für seine Verkaufsstelle geltenden Ladenöffnungszeiten nicht
  kundmacht, ist nach den Bestimmungen der Gewerbeordnung 1994 zu bestrafen. Übertretungen von Verordnungen
  nach § 5 Abs. 3 sind nach den Bestimmungen des § 27 des Arbeitsruhegesetzes zu bestrafen.“
* **§ 27 Abs 1 ARG** (Auszug): „Arbeitgeber, die den §§ 3, 4, 5 Abs. 1 und 2, §§ 6, 6a, 7, 8 und 9 Abs. 1 bis
  3 und 5 oder den §§ 10 bis 22b, 22c zweiter Satz, 22f sowie 24 bis 25a zuwiderhandeln, sind, sofern die Tat
  nicht nach anderen Vorschriften einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit
  einer Geldstrafe von 72 Euro bis 2 180 Euro, im Wiederholungsfall von 145 Euro bis 2 180 Euro zu
  bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Das Gesetz hat im RIS keine
Abkürzung (Feld `Abkuerzung` leer); als `kurz` dient der Kurztitel „Öffnungszeitengesetz 2003“.

## Rechtsprechung

Abgefragt am 5. 12. 2026: VwGH zu „Öffnungszeitengesetz“, „Öffnungszeitengesetz 2003“, „ÖZG §4“ und
„Öffnungszeitengesetz §11“, OGH (Justiz) zu „Öffnungszeitengesetz“: jeweils 0 Treffer. Keine Rechtssätze
im RIS gefunden; in Entscheidungstexten kommt das Gesetz vor (Volltextsuche): VwGH Ra 2020/11/0077 (5. 10.
2021), Ra 2018/11/0139 (2. 8. 2019) und 2013/11/0189 (17. 10. 2013) betreffen Übertretungen des
Öffnungszeitengesetzes (Sonntagsöffnung, Gastgewerbe-Nebenrecht), nicht die Zählung der 72 Stunden und nicht den
Samstag der Bäckereien; sie belegen nur die Strafnorm (siehe Befund). Sonst setzt das Modell den Wortlaut um.

## Befunde

* **Der volle Rahmen ist mehr als 72 Stunden (`voller_rahmen_ueberschreitet`):** Montag bis Freitag je 15
  Stunden (6 bis 21 Uhr) und Samstag 12 Stunden (6 bis 18 Uhr) sind 87 Stunden. Die Grenze des § 4 Abs 3 (72
  Stunden) bindet also immer; `zwoelf_stunden_sechs_tage` zeigt eine Aufteilung (sechs Tage zu zwölf
  Stunden), die genau 72 Stunden ausschöpft.
* **Strafrahmen nach § 11 Satz 1 (`strafrahmenGewO`):** § 376 Z 39 GewO (`NOR40281316`, „Wenn Rechtsvorschriften auf die
  Strafbestimmungen der Gewerbeordnung verweisen, sind für Übertretungen dieser Rechtsvorschriften, sofern
  keine Übertretung gemäß §§ 366 bis 368 dieses Bundesgesetzes vorliegt, die im § 368 Z 14 vorgesehenen Strafen
  zu verhängen.“) macht daraus die Strafe des § 368 GewO (`NOR40096375`): „Geldstrafe bis zu 1 090 Euro“. Die Verweisung auf
  „§ 368 Z 14“ ist die alte Gliederung; § 368 Z 14 in der Fassung vom 1. 1. 1996 (`NOR12082641`, „andere als im § 366, § 367 und
  in Z 1 bis 13 genannte Gebote oder Verbote dieses Bundesgesetzes […]“) entspricht dem heutigen Wortlaut des
  ganzen § 368 („andere als in den §§ 366, 367 und 367a genannte Gebote oder Verbote dieses Bundesgesetzes
  […]“). Die Verwaltungsbehörden strafen so: VwGH 5. 10. 2021, Ra 2020/11/0077 (Straferkenntnis wegen § 11
  ÖZG »gemäß § 368 GewO 1994«, 175 Euro) und VwGH 17. 10. 2013, 2013/11/0189 (UVS-Bescheid: »§ 368 GewO 1994
  (zu ergänzen: in Verbindung mit § 376 Z. 39 leg. cit.)«, 105 Euro); der VwGH hat den Strafrahmen dort nicht
  zu prüfen gehabt (Sachverhaltswiedergabe, kein Spruch dazu).
* **Verordnungszeiten zählen nicht mit (`anrechenbar`, `verordnungszeit_zaehlt_nicht`):** Auf die 72 Stunden
  werden nur Zeiten „gemäß Abs. 1 und 2“ angerechnet (ErläutRV 140, siehe Annahme 5); eine Öffnung ab 5 Uhr oder
  nach 21 Uhr nach einer Verordnung nach § 4a Abs 1 mindert den Rahmen nicht.
* **Das Höchstmaß liegt nie unter 72 Stunden (`hoechstmass_mindestens_72`, `hoechstmass_sonst_72`):** Nur
  für Bäckereien, Naturblumen, Süßwaren sowie Obst und Gemüse kann die Verordnung nach § 4a Abs 2 mehr
  zulassen; für alle anderen Waren bleibt es bei 72 Stunden. Der Landeshauptmann kann das Höchstmaß nicht
  senken.
* **Verordnungen erweitern, sie verengen nie (`verordnung_nie_strenger`):** Ist eine Verkaufsstelle nach dem
  Gesetz allein offen haltbar, so erlaubt sie jede Verordnung nach §§ 4a und 5 mindestens im selben
  Zeitfenster (frühere Öffnung, spätere Schließung).
* **Sonn- und Feiertage (`ohne_verordnung_ruhetage_geschlossen`):** Ohne Verordnung nach § 5 sind die
  Verkaufsstellen an jedem Tag mit Wochenend- oder Feiertagsruhe nach dem Arbeitsruhegesetz (`ARG.Feiertage.ruhe`)
  geschlossen zu halten; die Feiertage kommen aus `ARG.Feiertage` (§ 7 Abs 2 ARG), nichts ist doppelt
  modelliert. Der 8. Dezember 2026 (Dienstag) und der 26. Dezember 2026 (Samstag) sind solche Tage.
* **24. und 31. Dezember (`heiligabend_kuerzer`, `silvester_kuerzer`):** Auf einen Werktag fallend gelten
  6 bis 14 Uhr (statt bis 21 Uhr beziehungsweise 18 Uhr), bis 18 Uhr für Süßwaren und Naturblumen, bis
  20 Uhr für Christbäume; am 31. Dezember bis 17 Uhr, bis 18 Uhr für Lebensmittel, bis 20 Uhr für Süßwaren,
  Naturblumen und Silvesterartikel.
* **Kundenbedienung nach Ladenschluss (`bedienung_nach_ende`):** Wer bei Ende der Öffnungszeit im Laden ist,
  darf noch bedient werden (§ 10); ohne anwesenden Kunden endet das Verkaufen um das Ende der Zeit.

**Annahmen:** (1) Zeiten sind Minuten ab 0 Uhr; „bis 21 Uhr“ heißt Ende bei 1260. (2) „Werktag“ in § 6 umfasst den
Samstag (nur Sonn- und Feiertage sind keine Werktage); Beleg für diese Lesart im Gesetz selbst: § 4a Abs 1
spricht von „Werktagen ausgenommen Samstag“, rechnet den Samstag also zu den Werktagen. (3) Die Verordnungen des Landeshauptmanns (§ 4a Abs 1 und
2, § 5 Abs 2) sind **Parameter** (`Verordnung`); ihr Inhalt (Orte, Zeiträume, Waren) wurde nicht aus dem
Landesrecht entnommen, auch Tourismuszonen sind nur das Kennzeichen `imTourismusgebiet`. (4) § 4 Abs 2 mit
§ 4a Abs 1 Z 1 gelesen als: Gibt es die Festlegung ab 5 Uhr (die Samstage ausnimmt), entfällt 5.30 Uhr nur an
Montag bis Freitag; am Samstag bleibt Abs 2. Das stützt der Wortlaut („soweit der Landeshauptmann keine Festlegung […] trifft“;
die Festlegung nach Z 1 gilt nur „an Werktagen ausgenommen Samstag“); die ErläutRV 140 sagen zu dieser Frage
nur, die Regelung zu den Bäckereien ab 5.30 Uhr werde ‚wieder ins Gesetz übernommen (Abs. 2)‘. Rechtsprechung
dazu gibt es im RIS nicht; entschieden ist die Frage nicht. **Issue #51 (Teil 2), teilweise:** Der Wortlaut
spricht für den Samstag klar für 5.30 Uhr (§ 4a Abs 1: „an Werktagen ausgenommen Samstag 1. ab 5
Uhr“; eine Festlegung nach Z 1 kann den Samstag also nicht erfassen, und „soweit“ in § 4 Abs 2 lässt Abs 2
für den Samstag bestehen). Die Landesverordnungen im RIS zeigen
diese Aufteilung: NÖ Öffnungszeitenverordnung 2003, LGBl. 7010, § 2 Abs 1 (LNO40009150, Fassung vom 9. 12.
2026): „An Montagen bis Freitagen dürfen alle Verkaufsstellen ab 5.00 Uhr offen gehalten werden.“ (also eine
Festlegung nach Z 1 nur für Montag bis Freitag; für Samstag trifft die Verordnung keine Festlegung ab 5 Uhr).
Wien (Wiener Öffnungszeitenverordnung 2008, LGBl. 41/2007, §§ 1 bis 16) und Tirol (Tiroler
Öffnungszeitenverordnung 2008, LGBl. 97/2007, §§ 1 bis 9) enthalten keine Festlegung ab 5 Uhr. Steiermark
(Steiermärkische Öffnungszeitenverordnung 2008, LGBl. 101/2007, § 1 Abs 1, LST40010247): „Bäckereibetriebe
dürfen für den Verkauf von Backwaren werktags ab 5.30 Uhr offen gehalten werden; ihre wöchentliche
Gesamtoffenhaltezeit darf 87,5 Stunden betragen.“ („werktags“, also mit Samstag).
Salzburg (Öffnungszeitenverordnung 2008, § 2 Abs 2, LSB40008999: „Bäckereibetriebe dürfen ab 5:30 Uhr offen
gehalten werden.“) und Vorarlberg (Werktag-Öffnungszeitenverordnung, § 2 Abs 2 und § 3 Abs 2, LVB40008987 und
LVB40008988: „Bäckereibetriebe dürfen ab 5.30 Uhr offen gehalten werden.“, auch für die Samstage) wiederholen
die 5.30 Uhr. In den durchgesehenen Verordnungen (NÖ, Wien, Steiermark, Tirol, Salzburg, Vorarlberg; Burgenland,
Kärnten und Oberösterreich nicht durchgesehen) verlegt keine den Samstag für Bäckereien auf 5 Uhr vor. Für Issue
#51 wurde die Rechtsprechung nicht neu abgefragt (frühere Abfragen VwGH und OGH ohne Treffer, siehe oben); die
Antwort folgt aus dem Gesetzeswortlaut, nicht aus einer Entscheidung (`beginnSamstag`,
`baeckerei_samstag_trotz_ab5Uhr`). ErläutRV 140 BlgNR XXIII. GP zu Z 5 (§ 4a): Die Z 1 diene ‚der Deckung des
typischen frühmorgendlichen Einkaufsbedarfes von Pendler/innen und Schichtarbeiter/innen‘ (zum Samstag nichts).
(5) Die Gesamtoffenhaltezeit
des Abs 3 zählt nur Zeiten „gemäß Abs. 1 und 2“ (`anrechenbar`): Nach den ErläutRV 140 BlgNR XXIII. GP (zu Z 4,
§ 4) sind ‚die tatsächlichen Öffnungszeiten gemäß Abs. 1 und 2 einzurechnen. Legt der Landeshauptmann besondere
Öffnungszeiten gemäß § 4a fest, mindern diese Zeiten den Offenhalterahmen nicht.‘ Zeiten, die erst eine
Verordnung nach § 4a Abs 1 eröffnet (ab 5 Uhr, nach 21 Uhr in Tourismusorten oder bei Festen), zählen daher
nicht. Für die Samstagszeit nach 18 Uhr nach § 4a Abs 2 (nur die vier Waren) rechnet das Modell sie mit, weil
diese Verordnung gerade die Gesamtoffenhaltezeit über 72 Stunden anhebt (Vermutung; die Materialien sagen dazu
nichts). Sonn- und Feiertage zählen im Modell nicht (kein Abs 1 oder 2). (6) Der Strafrahmen nach § 11 Satz 1 ist der des § 368 GewO (bis 1 090 Euro; siehe Befund), nach Satz 2 der des § 27 Abs 1 ARG.

## Spannungen

### Landesverordnung rechnet Zeiten nach § 4a in die 72 Stunden ein, die Materialien tun es nicht
**Art:** Materialien

**Wortlaut:** § 4 Abs 3 ÖZG: „Die Gesamtoffenhaltezeit gemäß Abs. 1 und 2 darf innerhalb einer Kalenderwoche 72
Stunden nicht überschreiten.“ (NOR40090392)

**Materialien:** ErläutRV 140 BlgNR XXIII. GP zu Z 4 (§ 4): ‚Legt der Landeshauptmann besondere Öffnungszeiten
gemäß § 4a fest, mindern diese Zeiten den Offenhalterahmen nicht.‘ Dagegen NÖ Öffnungszeitenverordnung 2003, § 2
Abs 6 (LNO40009150): „Offenhaltezeiten gemäß Abs. 1 bis 4 sind in die Gesamtoffenhaltezeit gemäß § 4 des
Öffnungszeitengesetzes 2003, BGBl. I Nr. 48/2003 in der Fassung BGBl. I Nr. 62/2007, bzw. in die
Gesamtoffenhaltezeit gemäß Abs. 5 einzurechnen.“ (Abs 1 ist die Festlegung ab 5 Uhr an Montagen bis Freitagen.)

**Modell:** Das Modell folgt dem Gesetzeswortlaut und den Materialien (`anrechenbar`, `verordnungszeit_zaehlt_nicht`):
Zeiten ab 5 Uhr nach § 4a Abs 1 Z 1 zählen nicht mit. Die Verordnung des Landes Niederösterreich sagt für ihr
Gebiet das Gegenteil; ob sie damit vom Gesetz gedeckt ist, hat kein Gericht entschieden, soweit ersichtlich
(Rechtsprechung dazu nicht eigens abgefragt).

## Nicht modelliert

* **Verordnungen nach § 4a Abs 3 und § 5 Abs 2 sind nur grob abgebildet:** `ab5Uhr`, `tourismusEnde`,
  `festEnde` und `samstagEnde` gelten im Modell für alle Waren, die Beschränkung auf bestimmte Tage,
  Teilgebiete oder Waren (§ 4a Abs 3) fehlt. `sonnFeiertag` erfasst nur Sonn- und Feiertage; ein Fenster
  für Samstag nach 18 Uhr (außer den vier Waren in `samstagEnde`) oder Montag bis 6 Uhr nach § 5 Abs 2
  lässt sich nicht ausdrücken.
* **Verhältnis zum ARG:** Das ÖZG regelt das Offenhalten, nicht die Beschäftigung (`ARG.Wochenruhe`:
  Wochenendruhe ab Samstag 13 Uhr, § 3 Abs 2 ARG). Eine Verknüpfung beider Regelwerke für Verkaufsstellen
  ist im RIS-Text der §§ 12 bis 16 ARG nicht zu finden und hier nicht modelliert.
* Der Inhalt der Landes-Verordnungen, § 4a Abs 1 Z 4 (Marktnähe), § 5 Abs 3 und 4 (Beschäftigung von Arbeitnehmern
  an Sonn- und Feiertagen durch Verordnung), § 7 (siehe `Geltung`), § 12 und § 13.
* Eine Mindeststrafe und allgemeine Strafbemessungsregeln (VStG): § 368 GewO nennt nur die Höchstgrenze.
* Die Frage, wer als Täter haftet (Gewerbeinhaber, Geschäftsführer, § 9 VStG), Kumulation, Verjährung (VStG,
  siehe `VStG`) und das Verhältnis der Strafen zueinander.
* Wiederholungsfall nach § 27 ARG nur als Parameter; die Voraussetzungen der Wiederholung sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 6, 8 bis 11 ÖZG, § 27 ARG; keine Rechtsprechung | `ohne_verordnung_ruhetage_geschlossen`, `verordnung_nie_strenger`, `hoechstmass_mindestens_72`, `gesamtOk_mit_verordnung`, `voller_rahmen_ueberschreitet`, `bedienung_nach_ende`

namespace AustrianLawLean.OeZG.Offenhaltezeiten

open AVG.Fristen ARG.Feiertage Geltung

/-! ## Waren und Verordnung -/

/-- Waren (Sortiment) der Verkaufsstelle, soweit das Gesetz danach unterscheidet (§ 4 Abs 2, § 4a Abs 2, § 6). -/
inductive Ware where
  /-- Keine besondere Ware im Sinn des Gesetzes. -/
  | allgemein
  /-- Verkaufsstelle eines Bäckereibetriebs (§ 4 Abs 2, § 4a Abs 2). -/
  | baeckerei
  /-- Süßwaren (§ 4a Abs 2, § 6). -/
  | suesswaren
  /-- Naturblumen (§ 4a Abs 2, § 6). -/
  | naturblumen
  /-- Obst und Gemüse (§ 4a Abs 2). -/
  | obstGemuese
  /-- Lebensmittel (§ 6 Abs 2). -/
  | lebensmittel
  /-- Christbäume (§ 6 Abs 1). -/
  | christbaeume
  /-- Silvesterartikel (§ 6 Abs 2). -/
  | silvesterartikel
  deriving DecidableEq, Repr

/-- Eine Verkaufsstelle: Betrieb (Geltung), Ware und örtliche Besonderheiten (Parameter). -/
structure Verkaufsstelle where
  /-- Der Betrieb (§§ 1, 2). -/
  betrieb : Betrieb
  /-- Die Ware. -/
  ware : Ware := .allgemein
  /-- § 4a Abs 1 Z 2: liegt in einem besonders wichtigen Tourismusort oder -teil (Parameter, Tourismuszone). -/
  imTourismusgebiet : Bool := false
  /-- § 4a Abs 1 Z 3: Am Tag findet ein Orts- oder Straßenfest im Gebiet statt (Parameter). -/
  fest : Bool := false

/-- Der Inhalt der Verordnungen des Landeshauptmanns (§ 4a Abs 1 und 2, § 5 Abs 2) als Parameter. Die
    Standardwerte bedeuten: keine Verordnung. -/
structure Verordnung where
  /-- § 4a Abs 1 Z 1: Verkaufsstellen dürfen an Werktagen ausgenommen Samstag ab 5 Uhr offen gehalten werden. -/
  ab5Uhr : Bool := false
  /-- § 4a Abs 1 Z 2: Ende (Minuten ab 0 Uhr) in Tourismusorten, `none`: keine Festlegung. -/
  tourismusEnde : Option Nat := none
  /-- § 4a Abs 1 Z 3: Ende am Tag eines Orts- oder Straßenfestes, `none`: keine Festlegung. -/
  festEnde : Option Nat := none
  /-- § 4a Abs 2: wöchentliche Gesamtoffenhaltezeit in Stunden (muss 72 übersteigen, sonst unbeachtlich). -/
  gesamtStunden : Option Nat := none
  /-- § 4a Abs 2 zweiter Halbsatz: Ende am Samstag nach 18 Uhr für die vier genannten Waren. -/
  samstagEnde : Option Nat := none
  /-- § 5 Abs 2: Zeitfenster (Beginn, Ende in Minuten) an Sonntagen und Feiertagen je Ware. Samstag nach
      18 Uhr und Montag bis 6 Uhr, die § 5 Abs 2 auch nennt, sind **nicht** ausdrückbar (siehe „Nicht
      modelliert“). -/
  sonnFeiertag : Ware → Option (Nat × Nat) := fun _ => none

/-- § 4a Abs 2: die vier Waren, für die eine längere Gesamtoffenhaltezeit festgelegt werden kann. -/
def vierWaren (w : Ware) : Bool :=
  decide (w = .baeckerei ∨ w = .naturblumen ∨ w = .suesswaren ∨ w = .obstGemuese)

/-! ## Der Tag -/

/-- Art des Tages für das Gesetz. -/
inductive Tagesart where
  /-- Montag bis Freitag (ohne Feiertag, ohne 24. und 31. Dezember). -/
  | montagBisFreitag
  /-- Samstag (ohne Feiertag, ohne 24. und 31. Dezember). -/
  | samstag
  /-- Sonntag (§ 3). -/
  | sonntag
  /-- Feiertag nach § 7 Abs 2 ARG, der kein Sonntag ist (§ 3). -/
  | feiertag
  /-- 24. Dezember an einem Werktag (§ 6 Abs 1). -/
  | heiligabend
  /-- 31. Dezember an einem Werktag (§ 6 Abs 2). -/
  | silvester
  deriving DecidableEq, Repr

/-- § 3, § 6 mit § 7 Abs 2 ARG: Tagesart des Datums. Sonntage und Feiertage (`ARG.Feiertage`) gehen vor;
    „Werktag“ heißt (Annahme) kein Sonn- oder Feiertag. Wochentag 5 ist Samstag (`AVG.Fristen.wtNr`). -/
def tagesart (d : Datum) : Tagesart :=
  if istSonntag d then .sonntag
  else if istFeiertag d then .feiertag
  else if d.monat = 12 ∧ d.tag = 24 then .heiligabend
  else if d.monat = 12 ∧ d.tag = 31 then .silvester
  else if wtNr d.toTag = 5 then .samstag
  else .montagBisFreitag

/-! ## Offenhaltefenster -/

/-- Ergebnis: das Zeitfenster, in dem offen gehalten werden darf. -/
inductive Fenster where
  /-- Das Gesetz regelt diese Einrichtung nicht (nicht erfasst oder ausgenommen); weder erlaubt noch verboten. -/
  | keineRegelung (grund : Geltung)
  /-- Geschlossen zu halten (§ 3). -/
  | geschlossen
  /-- Offen halten ist zulässig von `beginn` bis `ende` (Minuten ab 0 Uhr). -/
  | offen (beginn ende : Nat)
  deriving DecidableEq, Repr

/-- § 4 Abs 1: Ende der allgemeinen Offenhaltezeit Montag bis Freitag, 21 Uhr (Minuten ab 0 Uhr). -/
def werktagEnde : Nat := 21 * 60

/-- § 4 Abs 1: Ende der allgemeinen Offenhaltezeit am Samstag, 18 Uhr. -/
def samstagEnde18 : Nat := 18 * 60

/-- Die Verordnung ohne Festlegungen (keine Verordnung). -/
def keine : Verordnung := {}

@[simp] theorem keine_ab5Uhr : keine.ab5Uhr = false := rfl

@[simp] theorem keine_tourismusEnde : keine.tourismusEnde = none := rfl

@[simp] theorem keine_festEnde : keine.festEnde = none := rfl

@[simp] theorem keine_gesamtStunden : keine.gesamtStunden = none := rfl

@[simp] theorem keine_samstagEnde : keine.samstagEnde = none := rfl

@[simp] theorem keine_sonnFeiertag (w : Ware) : keine.sonnFeiertag w = none := rfl

/-- Hilfsfunktion: das spätere von Basis und einer optionalen Verordnungszeit. -/
def spaeter (basis : Nat) : Option Nat → Nat
  | some e => max basis e
  | none => basis

/-- § 4 Abs 1 und 2, § 4a Abs 1 Z 1: Beginn an Montag bis Freitag (Minuten ab 0 Uhr). -/
def beginnMoFr (v : Verordnung) (s : Verkaufsstelle) : Nat :=
  if v.ab5Uhr then 5 * 60
  else if s.ware = .baeckerei then 5 * 60 + 30
  else 6 * 60

/-- § 4 Abs 1, § 4a Abs 1 Z 2 und 3: Ende an Montag bis Freitag. -/
def endeMoFr (v : Verordnung) (s : Verkaufsstelle) : Nat :=
  let e1 := if s.imTourismusgebiet then spaeter werktagEnde v.tourismusEnde else werktagEnde
  if s.fest then spaeter e1 v.festEnde else e1

/-- § 4 Abs 1 und 2: Beginn am Samstag (Bäckereien ab 5.30 Uhr). -/
def beginnSamstag (s : Verkaufsstelle) : Nat :=
  if s.ware = .baeckerei then 5 * 60 + 30 else 6 * 60

/-- § 4 Abs 1, § 4a Abs 2: Ende am Samstag (18 Uhr, für die vier Waren auch später nach Verordnung). -/
def endeSamstag (v : Verordnung) (s : Verkaufsstelle) : Nat :=
  if vierWaren s.ware then spaeter samstagEnde18 v.samstagEnde else samstagEnde18

/-- § 6 Abs 1: Ende am 24. Dezember. -/
def endeHeiligabend (w : Ware) : Nat :=
  match w with
  | .suesswaren => 18 * 60
  | .naturblumen => 18 * 60
  | .christbaeume => 20 * 60
  | _ => 14 * 60

/-- § 6 Abs 2: Ende am 31. Dezember. -/
def endeSilvester (w : Ware) : Nat :=
  match w with
  | .lebensmittel => 18 * 60
  | .suesswaren => 20 * 60
  | .naturblumen => 20 * 60
  | .silvesterartikel => 20 * 60
  | _ => 17 * 60

/-- Das Fenster für eine Tagesart (nur wenn das Gesetz gilt): §§ 3 bis 6. -/
def fensterFuerTag (v : Verordnung) (s : Verkaufsstelle) (art : Tagesart) : Fenster :=
  match art with
  | .montagBisFreitag => .offen (beginnMoFr v s) (endeMoFr v s)
  | .samstag => .offen (beginnSamstag s) (endeSamstag v s)
  | .sonntag | .feiertag =>
      match v.sonnFeiertag s.ware with
      | some (b, e) => .offen b e
      | none => .geschlossen
  | .heiligabend => .offen (6 * 60) (endeHeiligabend s.ware)
  | .silvester => .offen (6 * 60) (endeSilvester s.ware)

/-- §§ 1 bis 6: das Offenhaltefenster der Verkaufsstelle am Datum `d`. -/
def fenster (v : Verordnung) (s : Verkaufsstelle) (d : Datum) : Fenster :=
  match geltung s.betrieb with
  | .gilt => fensterFuerTag v s (tagesart d)
  | g => .keineRegelung g

/-- §§ 3 bis 6: Darf die Verkaufsstelle am Datum `d` von `beginn` bis `ende` offen gehalten werden? `none`: Das
    Gesetz regelt die Einrichtung nicht. -/
def darfOffenHalten (v : Verordnung) (s : Verkaufsstelle) (d : Datum) (beginn ende : Nat) : Option Bool :=
  match fenster v s d with
  | .keineRegelung _ => none
  | .geschlossen => some false
  | .offen b e => some (decide (b ≤ beginn ∧ beginn ≤ ende ∧ ende ≤ e))

/-- § 10: Darf zur Zeit `zeit` (Minuten ab 0 Uhr) noch bedient werden? Innerhalb des Fensters ja; nach dem
    Ende nur Kunden, die bei Ende der Ladenöffnungszeit anwesend waren (`kundeBeiEndeAnwesend`). `none`: keine
    Regelung durch das Gesetz. -/
def darfBedienen (v : Verordnung) (s : Verkaufsstelle) (d : Datum) (zeit : Nat) (kundeBeiEndeAnwesend : Bool) :
    Option Bool :=
  match fenster v s d with
  | .keineRegelung _ => none
  | .geschlossen => some false
  | .offen b e => some ((decide (b ≤ zeit) && decide (zeit < e)) || (kundeBeiEndeAnwesend && decide (e ≤ zeit)))

/-- § 9: Verkauf im Umherziehen und im Straßenhandel ist während der Zeit zulässig, in der die Verkaufsstellen
    für solche Waren offen gehalten werden dürfen: dieselbe Antwort wie `darfOffenHalten` für die Verkaufsstelle
    mit derselben Ware. -/
def strassenhandelZulaessig (v : Verordnung) (s : Verkaufsstelle) (d : Datum) (beginn ende : Nat) : Option Bool :=
  darfOffenHalten v s d beginn ende

/-! ## Wochenhöchstmaß (§ 4 Abs 3, § 4a Abs 2) -/

/-- Summe der Minuten einer Liste von Offenhaltezeiten (Beginn, Ende) einer Kalenderwoche. -/
def wochenGesamt : List (Nat × Nat) → Nat
  | [] => 0
  | p :: ps => (p.2 - p.1) + wochenGesamt ps

/-- § 4 Abs 3 und § 4a Abs 2: Höchstmaß der wöchentlichen Gesamtoffenhaltezeit in Minuten: 72 Stunden; für
    die vier Waren des § 4a Abs 2 mehr, wenn eine Verordnung das festlegt (eine kleinere Zahl bleibt
    unbeachtlich, die Verordnung kann nur „übersteigend“ festlegen). -/
def hoechstMass (v : Verordnung) (w : Ware) : Nat :=
  if vierWaren w then
    match v.gesamtStunden with
    | some h => max 72 h * 60
    | none => 72 * 60
  else 72 * 60

/-- § 4 Abs 3: Eine Woche mit diesen Offenhaltezeiten hält das Höchstmaß ein. Die Zeiten müssen schon die
    angerechneten sein (§ 4 Abs 3: nur Zeiten „gemäß Abs. 1 und 2“); für tatsächliche Öffnungszeiten siehe
    `gesamtOkTage`. -/
def gesamtOk (v : Verordnung) (w : Ware) (tage : List (Nat × Nat)) : Bool :=
  decide (wochenGesamt tage ≤ hoechstMass v w)

/-- Länge der Überschneidung der tatsächlichen Öffnungszeit `[b, e]` mit dem Fenster `[lo, hi]`. -/
def ueberschneidung (lo hi b e : Nat) : Nat := min e hi - max b lo

/-- § 4 Abs 3 mit ErläutRV 140 BlgNR XXIII. GP (zu § 4): Die Minuten einer tatsächlichen Öffnungszeit `[b, e]`
    an einem Tag der Art `art`, die auf die Gesamtoffenhaltezeit „gemäß Abs. 1 und 2“ angerechnet werden:
    nur die Überschneidung mit dem Fenster des Gesetzes selbst (Montag bis Freitag 6 bis 21 Uhr, Samstag 6 bis
    18 Uhr, Bäckereien ab 5.30 Uhr; Bäckereien Montag bis Freitag nur 6 Uhr, wenn die Festlegung nach § 4a
    Abs 1 Z 1 besteht). Zeiten, die erst eine Verordnung nach § 4a Abs 1 eröffnet, zählen nicht. Samstag nach
    18 Uhr nach § 4a Abs 2 (vier Waren) zählt (Vermutung, siehe Dateikopf), Sonn- und Feiertage zählen nicht;
    den 24. und 31. Dezember rechnet das Modell wie einen Montag bis Freitag. -/
def anrechenbar (v : Verordnung) (s : Verkaufsstelle) (art : Tagesart) (b e : Nat) : Nat :=
  match art with
  | .montagBisFreitag | .heiligabend | .silvester =>
      ueberschneidung (if s.ware = .baeckerei ∧ v.ab5Uhr = false then 5 * 60 + 30 else 6 * 60) werktagEnde b e
  | .samstag => ueberschneidung (beginnSamstag s) (endeSamstag v s) b e
  | .sonntag | .feiertag => 0

/-- Die angerechneten Minuten einer Kalenderwoche aus den tatsächlichen Öffnungszeiten je Tag. -/
def wochenAnrechenbar (v : Verordnung) (s : Verkaufsstelle) : List (Tagesart × Nat × Nat) → Nat
  | [] => 0
  | t :: ts => anrechenbar v s t.1 t.2.1 t.2.2 + wochenAnrechenbar v s ts

/-- § 4 Abs 3 aus den tatsächlichen Öffnungszeiten: Die angerechnete Gesamtoffenhaltezeit der Woche hält das
    Höchstmaß ein. -/
def gesamtOkTage (v : Verordnung) (s : Verkaufsstelle) (tage : List (Tagesart × Nat × Nat)) : Bool :=
  decide (wochenAnrechenbar v s tage ≤ hoechstMass v s.ware)

/-! ## Kundmachung (§ 8) und Strafe (§ 11) -/

/-- Verstöße, die § 11 Satz 1 nennt (Beschreibung der Tathandlung). -/
inductive Verstoss where
  /-- Verkaufsstelle nicht geschlossen gehalten. -/
  | nichtGeschlossen
  /-- Waren verkauft (außerhalb der Zeiten). -/
  | warenVerkauft
  /-- Bestellungen entgegengenommen. -/
  | bestellungEntgegengenommen
  /-- Ladenöffnungszeiten nicht kundgemacht (§ 8). -/
  | nichtKundgemacht
  deriving DecidableEq, Repr

/-- Nach welchen Bestimmungen bestraft wird (§ 11 Satz 1 und 2). -/
inductive Strafnorm where
  /-- § 11 Satz 1: nach den Bestimmungen der Gewerbeordnung 1994. -/
  | gewO
  /-- § 11 Satz 2: Übertretung einer Verordnung nach § 5 Abs 3 (Beschäftigung von Arbeitnehmern): nach § 27
      ARG. -/
  | arg27
  deriving DecidableEq, Repr

/-- § 11: Strafnorm. Nur Übertretungen von Verordnungen nach § 5 Abs 3 werden nach § 27 ARG bestraft, alle
    anderen Verstöße nach der GewO. -/
def strafnorm (verordnungNachParagraph5Abs3 : Bool) : Strafnorm :=
  if verordnungNachParagraph5Abs3 then .arg27 else .gewO

/-- Strafrahmen (Mindest- und Höchststrafe in Cent) bei Übertretung der Verordnung nach § 5 Abs 3: § 27
    Abs 1 ARG: 72 bis 2 180 Euro, im Wiederholungsfall 145 bis 2 180 Euro. -/
def strafrahmenArg27 (wiederholung : Bool) : Nat × Nat :=
  if wiederholung then (14500, 218000) else (7200, 218000)

/-- Strafrahmen in Cent bei Bestrafung nach der GewO (§ 11 Satz 1 ÖZG): Nach § 376 Z 39 GewO sind, wenn
    Rechtsvorschriften auf die Strafbestimmungen der GewO verweisen, „die im § 368 Z 14 vorgesehenen Strafen zu
    verhängen“; das ist der Auffangtatbestand, der heute den ganzen § 368 GewO bildet: Geldstrafe bis zu 1 090
    Euro. Eine Mindeststrafe nennt § 368 nicht; die Untergrenze 0 bedeutet nur „im GewO-Text keine“ (allgemeine
    Mindestgrenzen des VStG sind nicht geprüft). -/
def strafrahmenGewO : Nat × Nat := (0, 109000)

/-- Strafrahmen in Cent nach § 11: bei Bestrafung nach der GewO bis 1 090 Euro (§ 376 Z 39 mit § 368 GewO,
    siehe `strafrahmenGewO`), bei § 27 ARG je nach Wiederholung. -/
def strafrahmen (n : Strafnorm) (wiederholung : Bool) : Option (Nat × Nat) :=
  match n with
  | .gewO => some strafrahmenGewO
  | .arg27 => some (strafrahmenArg27 wiederholung)

/-- § 8: Die Kundmachung der Ladenöffnungszeiten fehlt oder ist nicht ersichtlich; ausgenommen sind
    Verkaufsstellen nach § 7 Z 4 und 5 (Messen). -/
def kundmachungVerletzt (messeNachParagraph7Z4Z5 kundgemacht : Bool) : Bool :=
  !messeNachParagraph7Z4Z5 && !kundgemacht

/-! ## Sätze -/

/-- § 4 Abs 3 und § 4a Abs 2: Das Höchstmaß liegt nie unter 72 Stunden. -/
theorem hoechstmass_mindestens_72 (v : Verordnung) (w : Ware) : 72 * 60 ≤ hoechstMass v w := by
  unfold hoechstMass
  split
  · split
    · omega
    · exact Nat.le_refl _
  · exact Nat.le_refl _

/-- Für alle anderen Waren bleibt es bei 72 Stunden, was immer die Verordnung sagt. -/
theorem hoechstmass_sonst_72 (v : Verordnung) (w : Ware) (h : vierWaren w = false) :
    hoechstMass v w = 72 * 60 := by
  simp [hoechstMass, h]

/-- Eine Woche, die das Höchstmaß einhält, hält es auch bei einer Verordnung ein, die es erhöht: Verordnungen
    nach § 4a Abs 2 machen nichts unzulässig, was ohne sie zulässig war. -/
theorem gesamtOk_mit_verordnung (v : Verordnung) (w : Ware) (tage : List (Nat × Nat))
    (h : gesamtOk keine w tage = true) : gesamtOk v w tage = true := by
  have h1 := of_decide_eq_true h
  have h2 : hoechstMass keine w ≤ hoechstMass v w := by
    unfold hoechstMass
    split
    · simp only [keine_gesamtStunden]
      split
      · omega
      · exact Nat.le_refl _
    · exact Nat.le_refl _
  exact decide_eq_true (Nat.le_trans h1 h2)

/-- Angerechnet wird nie mehr, als tatsächlich offen gehalten wurde. -/
theorem anrechenbar_le (v : Verordnung) (s : Verkaufsstelle) (art : Tagesart) (b e : Nat) :
    anrechenbar v s art b e ≤ e - b := by
  unfold anrechenbar ueberschneidung
  cases art <;> simp only [Nat.zero_le] <;> omega

/-- ErläutRV 140 (zu § 4): Eine Öffnung vor dem Fenster des Gesetzes, die erst die Verordnung nach § 4a Abs 1 Z 1
    (ab 5 Uhr) eröffnet, wird nicht angerechnet: Montag bis Freitag zählt eine Nicht-Bäckerei von 5 bis 21 Uhr
    gleich viel wie von 6 bis 21 Uhr. -/
theorem verordnungszeit_zaehlt_nicht (v : Verordnung) (s : Verkaufsstelle) (h : s.ware ≠ .baeckerei) :
    anrechenbar v s .montagBisFreitag (5 * 60) werktagEnde = anrechenbar v s .montagBisFreitag (6 * 60) werktagEnde := by
  simp [anrechenbar, ueberschneidung, h, werktagEnde]

/-- Issue #51 (Teil 2): Eine Festlegung nach § 4a Abs 1 Z 1 („an Werktagen ausgenommen Samstag … ab 5 Uhr“) verlegt
    den Beginn einer Bäckerei nur Montag bis Freitag auf 5 Uhr (und damit vor 5.30 Uhr); am Samstag bleibt es
    für jede Verordnung bei § 4 Abs 2 (5.30 Uhr). -/
theorem baeckerei_samstag_trotz_ab5Uhr (v : Verordnung) (b : Betrieb) :
    beginnSamstag { betrieb := b, ware := .baeckerei } = 5 * 60 + 30 ∧
    beginnMoFr { v with ab5Uhr := true } { betrieb := b, ware := .baeckerei } = 5 * 60 ∧
    beginnMoFr { v with ab5Uhr := true } { betrieb := b, ware := .baeckerei } <
      beginnSamstag { betrieb := b, ware := .baeckerei } := by
  simp [beginnSamstag, beginnMoFr]

/-- Ohne Verordnung nach § 5 sind die Verkaufsstellen an jedem Tag mit Wochenend- oder Feiertagsruhe nach dem
    Arbeitsruhegesetz (`ARG.Feiertage.ruhe`) geschlossen zu halten (§ 3 mit § 7 Abs 2 ARG), sofern das Gesetz
    gilt. -/
theorem ohne_verordnung_ruhetage_geschlossen (s : Verkaufsstelle) (d : Datum)
    (hg : geltung s.betrieb = .gilt) (hr : ruhe d ≠ .keine) : fenster keine s d = .geschlossen := by
  simp only [fenster, hg, tagesart, ruhe] at hr ⊢
  split at hr <;> split <;> simp_all [fensterFuerTag]

/-- Hilfssatz: `spaeter` liegt nie unter der Basis. -/
theorem spaeter_ge (b : Nat) (o : Option Nat) : b ≤ spaeter b o := by
  cases o <;> simp [spaeter] <;> omega

/-- Hilfssatz: eine Verordnung öffnet Montag bis Freitag nie später und schließt nie früher. -/
theorem mofr_nie_strenger (v : Verordnung) (s : Verkaufsstelle) :
    beginnMoFr v s ≤ beginnMoFr keine s ∧ endeMoFr keine s ≤ endeMoFr v s := by
  have a := spaeter_ge werktagEnde v.tourismusEnde
  have c1 := spaeter_ge werktagEnde v.festEnde
  have c2 := spaeter_ge (spaeter werktagEnde v.tourismusEnde) v.festEnde
  have z : endeMoFr keine s = werktagEnde := by
    simp [endeMoFr, keine, spaeter]
  constructor
  · unfold beginnMoFr
    by_cases h1 : v.ab5Uhr = true <;> by_cases h2 : s.ware = .baeckerei <;> simp [h1, h2]
  · rw [z]
    unfold endeMoFr
    dsimp only
    split <;> split <;> omega

/-- Hilfssatz: dasselbe für den Samstag. -/
theorem samstag_nie_strenger (v : Verordnung) (s : Verkaufsstelle) :
    endeSamstag keine s ≤ endeSamstag v s := by
  have a := spaeter_ge samstagEnde18 v.samstagEnde
  have e : spaeter samstagEnde18 keine.samstagEnde = samstagEnde18 := rfl
  unfold endeSamstag
  split <;> omega

/-- Verordnungen erweitern nur: Erlaubt das Gesetz allein ein Fenster, erlaubt jede Verordnung mindestens dasselbe
    Fenster (frühere Öffnung, spätere Schließung). An Sonn- und Feiertagen erlaubt das Gesetz allein nie ein
    Fenster, die Aussage betrifft dort nur Werktage. -/
theorem verordnung_nie_strenger (v : Verordnung) (s : Verkaufsstelle) (d : Datum) (b e : Nat)
    (h : fenster keine s d = .offen b e) :
    ∃ b' e', fenster v s d = .offen b' e' ∧ b' ≤ b ∧ e ≤ e' := by
  unfold fenster at h ⊢
  cases hg : geltung s.betrieb with
  | gilt =>
    simp only [hg] at h ⊢
    cases ha : tagesart d with
    | montagBisFreitag =>
      simp only [ha, fensterFuerTag, Fenster.offen.injEq] at h ⊢
      obtain ⟨h1, h2⟩ := h
      have := mofr_nie_strenger v s
      exact ⟨_, _, ⟨rfl, rfl⟩, h1 ▸ this.1, h2 ▸ this.2⟩
    | samstag =>
      simp only [ha, fensterFuerTag, Fenster.offen.injEq] at h ⊢
      obtain ⟨h1, h2⟩ := h
      have := samstag_nie_strenger v s
      exact ⟨_, _, ⟨rfl, rfl⟩, Nat.le_of_eq h1, h2 ▸ this⟩
    | sonntag => simp [ha, fensterFuerTag] at h
    | feiertag => simp [ha, fensterFuerTag] at h
    | heiligabend =>
      simp only [ha, fensterFuerTag, Fenster.offen.injEq] at h ⊢
      obtain ⟨h1, h2⟩ := h
      exact ⟨_, _, ⟨rfl, rfl⟩, Nat.le_of_eq h1, Nat.le_of_eq h2.symm⟩
    | silvester =>
      simp only [ha, fensterFuerTag, Fenster.offen.injEq] at h ⊢
      obtain ⟨h1, h2⟩ := h
      exact ⟨_, _, ⟨rfl, rfl⟩, Nat.le_of_eq h1, Nat.le_of_eq h2.symm⟩
  | ausgenommen g => simp [hg] at h
  | nichtErfasst => simp [hg] at h

/-- § 6 Abs 1: Am 24. Dezember endet die Offenhaltezeit für jede Ware vor 21 Uhr und höchstens um 20 Uhr
    (Christbäume), für alle Waren außer Süßwaren, Naturblumen und Christbäumen schon um 14 Uhr. -/
theorem heiligabend_kuerzer (w : Ware) :
    endeHeiligabend w < werktagEnde ∧ endeHeiligabend w ≤ 20 * 60 ∧
    (w ≠ .suesswaren → w ≠ .naturblumen → w ≠ .christbaeume → endeHeiligabend w = 14 * 60) := by
  unfold endeHeiligabend werktagEnde
  refine ⟨?_, ?_, ?_⟩ <;> cases w <;> simp

/-- § 6 Abs 2: Am 31. Dezember endet die Offenhaltezeit für jede Ware vor 21 Uhr und höchstens um 20 Uhr. -/
theorem silvester_kuerzer (w : Ware) : endeSilvester w < werktagEnde ∧ endeSilvester w ≤ 20 * 60 := by
  unfold endeSilvester werktagEnde
  constructor <;> cases w <;> simp

/-- § 10: Ein bei Ende der Öffnungszeit anwesender Kunde darf auch danach noch bedient werden; ohne ihn endet
    der Verkauf mit dem Ende. -/
theorem bedienung_nach_ende (v : Verordnung) (s : Verkaufsstelle) (d : Datum) (b e zeit : Nat)
    (h : fenster v s d = .offen b e) (hz : e ≤ zeit) :
    darfBedienen v s d zeit true = some true ∧ darfBedienen v s d zeit false = some false := by
  unfold darfBedienen
  rw [h]
  have : ¬ zeit < e := by omega
  simp [this, hz]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Blumenhandlung (Naturblumen). -/
def blumen : Verkaufsstelle := { betrieb := blumenladen, ware := .naturblumen }

/-- Ein Modegeschäft (allgemein). -/
def mode : Verkaufsstelle := { betrieb := blumenladen }

/-- Ein Warenautomat: nach § 2 Z 1 ausgenommen. -/
def automat : Verkaufsstelle := { betrieb := { blumenladen with ausnahme := some .automat } }

/-- Beispiele: Tagesarten im Dezember 2026: Montag der 7. (Montag bis Freitag), Samstag der 5., Sonntag der
    6., Feiertag Dienstag der 8. (Mariä Empfängnis), Heiligabend (Donnerstag), Silvester (Donnerstag),
    Samstag der 26. (Stephanstag, Feiertag). -/
example :
    tagesart ⟨2026, 12, 7⟩ = .montagBisFreitag ∧ tagesart ⟨2026, 12, 5⟩ = .samstag ∧
    tagesart ⟨2026, 12, 6⟩ = .sonntag ∧ tagesart ⟨2026, 12, 8⟩ = .feiertag ∧
    tagesart ⟨2026, 12, 24⟩ = .heiligabend ∧ tagesart ⟨2026, 12, 31⟩ = .silvester ∧
    tagesart ⟨2026, 12, 26⟩ = .feiertag := by
  decide

/-- Beispiele zu den Fenstern ohne Verordnung: Mode Montag 6 bis 21 Uhr, Samstag 6 bis 18 Uhr, Sonntag und
    Feiertag geschlossen, Heiligabend bis 14 Uhr, Blumen am Heiligabend bis 18 Uhr; Automat: keine Regelung. -/
example :
    fenster keine mode ⟨2026, 12, 7⟩ = .offen 360 1260 ∧ fenster keine mode ⟨2026, 12, 5⟩ = .offen 360 1080 ∧
    fenster keine mode ⟨2026, 12, 6⟩ = .geschlossen ∧ fenster keine mode ⟨2026, 12, 8⟩ = .geschlossen ∧
    fenster keine mode ⟨2026, 12, 24⟩ = .offen 360 840 ∧ fenster keine blumen ⟨2026, 12, 24⟩ = .offen 360 1080 ∧
    fenster keine mode ⟨2026, 12, 31⟩ = .offen 360 1020 ∧ fenster keine blumen ⟨2026, 12, 31⟩ = .offen 360 1200 ∧
    fenster keine automat ⟨2026, 12, 7⟩ = .keineRegelung (.ausgenommen .automat) := by
  decide

/-- Beispiele zu den Verordnungen: Bäckerei Montag 5.30 Uhr, mit Verordnung ab 5 Uhr (`ab5Uhr`) schon 5 Uhr,
    am Samstag bleibt 5.30; Tourismusgebiet mit Ende 23 Uhr; Fest mit Ende 22 Uhr; Samstagsöffnung für Blumen
    bis 20 Uhr; Sonntagsverordnung nur für Blumen von 8 bis 12 Uhr (Parameter, keine Landesverordnung). -/
example :
    fenster keine { betrieb := blumenladen, ware := .baeckerei } ⟨2026, 12, 7⟩ = .offen 330 1260 ∧
    fenster { ab5Uhr := true } { betrieb := blumenladen, ware := .baeckerei } ⟨2026, 12, 7⟩ = .offen 300 1260 ∧
    fenster { ab5Uhr := true } { betrieb := blumenladen, ware := .baeckerei } ⟨2026, 12, 5⟩ = .offen 330 1080 ∧
    fenster { tourismusEnde := some 1380 } { mode with imTourismusgebiet := true } ⟨2026, 12, 7⟩ = .offen 360 1380 ∧
    fenster { tourismusEnde := some 1380 } mode ⟨2026, 12, 7⟩ = .offen 360 1260 ∧
    fenster { festEnde := some 1320 } { mode with fest := true } ⟨2026, 12, 7⟩ = .offen 360 1320 ∧
    fenster { samstagEnde := some 1200 } blumen ⟨2026, 12, 5⟩ = .offen 360 1200 ∧
    fenster { samstagEnde := some 1200 } mode ⟨2026, 12, 5⟩ = .offen 360 1080 ∧
    fenster { sonnFeiertag := fun w => if w = .naturblumen then some (480, 720) else none } blumen ⟨2026, 12, 6⟩
      = .offen 480 720 ∧
    fenster { sonnFeiertag := fun w => if w = .naturblumen then some (480, 720) else none } mode ⟨2026, 12, 6⟩
      = .geschlossen := by
  decide

/-- Beispiele zu `darfOffenHalten` und `darfBedienen`: Mode am Montag bis 20 Uhr ja, bis 22 Uhr nein, am
    Sonntag nein, Automat keine Regelung; um 21.10 Uhr bedient wird mit Kunde bei Ende ja, ohne nein. -/
example :
    darfOffenHalten keine mode ⟨2026, 12, 7⟩ 600 1200 = some true ∧
    darfOffenHalten keine mode ⟨2026, 12, 7⟩ 600 1320 = some false ∧
    darfOffenHalten keine mode ⟨2026, 12, 6⟩ 600 1200 = some false ∧
    darfOffenHalten keine automat ⟨2026, 12, 6⟩ 600 1200 = none ∧
    darfBedienen keine mode ⟨2026, 12, 7⟩ 1270 true = some true ∧
    darfBedienen keine mode ⟨2026, 12, 7⟩ 1270 false = some false ∧
    darfBedienen keine mode ⟨2026, 12, 7⟩ 1200 false = some true ∧
    darfBedienen keine mode ⟨2026, 12, 6⟩ 600 true = some false ∧
    darfBedienen keine automat ⟨2026, 12, 7⟩ 1270 true = none ∧
    strassenhandelZulaessig keine mode ⟨2026, 12, 7⟩ 600 1200 = some true ∧
    strassenhandelZulaessig keine mode ⟨2026, 12, 6⟩ 600 1200 = some false := by
  decide

/-- Der volle Rahmen (Montag bis Freitag 6 bis 21 Uhr, Samstag 6 bis 18 Uhr) hat 87 Stunden und überschreitet
    die 72 Stunden des § 4 Abs 3; sechs Tage zu zwölf Stunden schöpfen sie genau aus; eine Verordnung nach
    § 4a Abs 2 mit 90 Stunden erlaubt den vollen Rahmen für Bäckereien, nicht aber für allgemeine Waren. -/
theorem voller_rahmen_ueberschreitet :
    wochenGesamt [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = 87 * 60 ∧
    gesamtOk keine .allgemein
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = false ∧
    gesamtOk { gesamtStunden := some 90 } .baeckerei
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = true ∧
    gesamtOk { gesamtStunden := some 90 } .allgemein
      [(360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1260), (360, 1080)] = false := by
  decide

/-- Sechs Tage zu zwölf Stunden sind genau 72 Stunden und halten das Höchstmaß ein; eine Minute mehr nicht. -/
theorem zwoelf_stunden_sechs_tage :
    gesamtOk keine .allgemein [(360, 1080), (360, 1080), (360, 1080), (360, 1080), (360, 1080), (360, 1080)]
      = true ∧
    gesamtOk keine .allgemein [(360, 1081), (360, 1080), (360, 1080), (360, 1080), (360, 1080), (360, 1080)]
      = false := by
  decide

/-- Beispiel zur Anrechnung (ErläutRV 140): Mit einer Verordnung nach § 4a Abs 1 Z 1 (ab 5 Uhr) öffnet ein
    Modegeschäft Montag bis Donnerstag von 5 bis 21 Uhr (16 Stunden) und Samstag von 6 bis 18 Uhr. Tatsächlich
    sind das 76 Stunden, angerechnet werden nur 4 mal 15 plus 12 gleich 72 Stunden: zulässig. Ohne die
    Anrechnungsregel (alle 76 Stunden gezählt, zweites Beispiel) wäre es unzulässig; ein fünfter Wochentag von
    6 bis 21 Uhr (15 Stunden) überschreitet auch angerechnet das Höchstmaß (drittes Beispiel). -/
example :
    gesamtOkTage { ab5Uhr := true } mode
      [(.montagBisFreitag, 300, 1260), (.montagBisFreitag, 300, 1260), (.montagBisFreitag, 300, 1260),
       (.montagBisFreitag, 300, 1260), (.samstag, 360, 1080)] = true ∧
    gesamtOk keine .allgemein
      [(300, 1260), (300, 1260), (300, 1260), (300, 1260), (360, 1080)] = false ∧
    gesamtOkTage { ab5Uhr := true } mode
      [(.montagBisFreitag, 300, 1260), (.montagBisFreitag, 300, 1260), (.montagBisFreitag, 300, 1260),
       (.montagBisFreitag, 300, 1260), (.montagBisFreitag, 360, 1260), (.samstag, 360, 1080)] = false := by
  decide

/-- Beispiele zu Strafnorm und Kundmachung: Verstöße gegen Verordnungen nach § 5 Abs 3 werden nach § 27 ARG
    bestraft (72 bis 2 180 Euro, im Wiederholungsfall 145 bis 2 180 Euro), alle anderen nach der GewO
    (Strafrahmen im Modell unbekannt); Messen müssen nicht kundmachen. -/
example :
    strafnorm true = .arg27 ∧ strafnorm false = .gewO ∧
    strafrahmen .arg27 false = some (7200, 218000) ∧ strafrahmen .arg27 true = some (14500, 218000) ∧
    strafrahmen .gewO false = some (0, 109000) ∧
    kundmachungVerletzt false false = true ∧ kundmachungVerletzt false true = false ∧
    kundmachungVerletzt true false = false := by
  decide

end AustrianLawLean.OeZG.Offenhaltezeiten

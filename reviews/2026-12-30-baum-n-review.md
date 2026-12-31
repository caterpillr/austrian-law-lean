# Review Thema N „Steuern“ (Branch `baum-n`)

Unabhängiges Review, 30. Dezember 2026. Inoffiziell, keine Rechtsauskunft. Nur gelesen: nichts gebaut, geändert oder veröffentlicht.

**Zahl je Klasse: K1 6, K2 5, K3 8, K4 8.**
Die Modelländerung beim Altvermögen ist richtig. Die Fehler liegen in Fragen, Kastentexten und einem Seitensatz.

## Vor dem PR beheben
Alle K1, dazu K2-1 bis K2-4.

## K1: falsches Rechtsergebnis

**K1-1 ImmoESt Bild 2: Wer schon ausgezogen ist, landet bei „Steuerpflichtig“.** `AustrianLawLean/EStG/DiagrammImmoEst.lean:96`.
Frage: „Ziehen Sie dort als Hauptwohnsitz aus (beim Verkauf oder bald danach)?“ „nein“ → Herstellerfrage → „keine Befreiung passt“.
§ 30 Abs 2 Z 1 lit b: „innerhalb der letzten zehn Jahre vor der Veräußerung mindestens fünf Jahre durchgehend als Hauptwohnsitz gedient haben und der Hauptwohnsitz aufgegeben wird“. Wer vor Jahren ausgezogen ist (der typische Fall der lit b), hat ihn aufgegeben, antwortet aber wahrheitsgemäß „nein“.
Vorschlag: „Sind Sie dort schon ausgezogen oder ziehen Sie beim Verkauf oder bald danach aus?“ Bei lit a mit früherem Auszug „offen“ statt „steuerpflichtig“.

**K1-2 ImmoESt: Die Herstellerfrage verneint zu viel.** `DiagrammImmoEst.lean:92`.
„Haben Sie das Gebäude selbst gebaut und in den letzten 10 Jahren nie vermietet oder beruflich genutzt?“
a) § 30 Abs 2 Z 2 sagt „selbst hergestellten Gebäuden“. Nach VwGH 20. 9. 2001, 98/15/0071 (Rechtssatz gelesen, zur früheren Fassung der Ziffer) zählt auch, wer als Bauherr mit uneingeschränktem Bauherrenrisiko bauen lässt. Wer eine Baufirma beauftragt hat, antwortet „nein“.
b) Z 2: „soweit sie innerhalb der letzten zehn Jahre nicht zur Erzielung von Einkünften gedient haben“. Bei teilweiser Vermietung bleibt der übrige Teil frei; „nie vermietet“ führt zu „keine Befreiung passt“.
Vorschlag: „selbst gebaut oder auf eigenes Risiko bauen lassen?“; Teilvermietung → „offen: nur der nicht vermietete Teil ist frei“.

**K1-3 ORF: „Keine Befreiung: Kein Grund“, obwohl jemand im Haushalt den Grund hat.** `ORFBeitrG/DiagrammBeitrag.lean:93`.
Gefragt wird „Beziehen Sie Pflegegeld, …“. § 5 Abs 6: „Eine dem Antragsteller gewährte Befreiung … erstreckt sich auf alle Personen, die mit dem Antragsteller in einem gemeinsamen Haushalt leben.“ Lebt z. B. eine Partnerperson mit Pflegegeld oder ein studierendes Kind mit Studienbeihilfe im Haushalt, kann diese Person den Antrag stellen, sofern sie dort Beitragsschuldnerin ist (volljährig mit Hauptwohnsitz, § 3 Abs 2).
Vorschlag: „Bezieht jemand an Ihrer Adresse … (dann stellt diese Person den Antrag)?“

**K1-4 Steuererklärung, Seitentext: falsche Entwarnung.** `site/steuererklaerung-diagramm.md:31`.
„Selbst abgeben müssen Sie erst ab dem Einkommen der zweiten Schwelle oder wenn es Sie auffordert.“
Nach § 42 Abs 1 Z 4 und 5 besteht die Pflicht bei Kapitaleinkünften ohne KESt und bei nicht abgegoltenen Grundstücksverkäufen ohne Einkommensschwelle (ebenso Z 2, Bilanz). Bild 2 sagt das richtig, der Satz widerspricht ihm.
Vorschlag: den Satz auf die Fälle aus Bild 3 beschränken und für Kapital, Grundstück und Bilanz auf Bild 1 und 2 verweisen.

**K1-5 GrESt: Familienfrage zu weit und zu eng.** `GrEStG/DiagrammGrundstueck.lean:128`.
„An Ehegatten, Partner, Lebensgefährten, Eltern, Kinder, Enkel, Geschwister, Nichten, Neffen (siehe Text)?“ → ja → Stufentarif.
§ 26a Abs 1 Z 1 GGG verlangt bei Lebensgefährten, dass sie „einen gemeinsamen Hauptwohnsitz haben oder hatten“, bei Ehegatten und eingetragenen Partnern „während aufrechter Ehe (Partnerschaft) oder im Zusammenhang mit der Auflösung“. Ein Kauf zwischen Lebensgefährten ohne gemeinsamen Hauptwohnsitz bekommt 0,5 % statt 3,5 %. Umgekehrt fehlen in der Frage Verschwägerte in gerader Linie und Stief-, Wahl- und Pflegekinder (nur der Seitentext nennt sie).
Vorschlag: die Bedingungen in die Frage.

**K1-6 Steuererklärung: „Freiwillig“ trotz möglicher Pflicht (Freiwilligenpauschale).** `EStG/DiagrammSteuererklaerung.lean:122`.
§ 41 Abs 1 Z 5 („die Voraussetzungen gemäß § 3 Abs. 1 Z 42 nicht vorlagen“) führt nach § 42 Abs 1 Z 3 zur Erklärungspflicht. Das Freiwilligenpauschale zahlt ein Verein, nach ihm fragt „Hat der Arbeitgeber etwas zu Unrecht berücksichtigt?“ nicht, und es steht in keiner Aufzählung. Weg: alles „nein“ → „Freiwillig“.
Vorschlag: „Freiwilligenpauschale zu Unrecht steuerfrei“ in die Frage, Frage nicht auf den Arbeitgeber verengen.

## K2: zu eng, unehrlich, Widerspruch

**K2-1 Behördlicher Eingriff nur als Enteignung.** `DiagrammImmoEst.lean:106`. § 30 Abs 2 Z 3: „infolge eines behördlichen Eingriffs oder zur Vermeidung eines solchen nachweisbar unmittelbar drohenden Eingriffs“. Wer wegen eines anderen Eingriffs verkauft, wird als steuerpflichtig geführt. Vorschlag: „wegen eines behördlichen Eingriffs (etwa Enteignung) oder um einen nachweisbar unmittelbar drohenden zu vermeiden?“

**K2-2 ORF Betrieb: „den Sie führen“.** `DiagrammBeitrag.lean:83`. § 3 Abs 4: „sofern eine an dieser Adresse mit Hauptwohnsitz gemeldete Person die Betriebsstätte entweder selbst betreibt“. Führt eine andere Person im Haushalt den Betrieb, sagt der Baum „Ja, zahlen“. Vorschlag: „den jemand an der Adresse führt“.

**K2-3 Neues Auto und Übersiedlung: Umsatzsteuer zu Unrecht.** `KFG/DiagrammAutoimport.lean:111`. „In einem EU-Staat gekauft und beim Kauf neu“ → 20 % selbst zahlen. Ein innergemeinschaftlicher Erwerb setzt voraus, dass der Gegenstand bei einer Lieferung aus einem Mitgliedstaat in den anderen gelangt (Art 1 Abs 2 UStG; dieser Absatz wurde nicht neu gelesen, Kenntnisstand). Wer das Auto in einem anderen Mitgliedstaat neu gekauft, dort benutzt und später beim Umzug mitgebracht hat, erwirbt danach in Österreich nichts. Vorschlag: nach Lieferung bzw. Kauf für Österreich fragen oder den Übersiedlungsfall als „offen“ führen.

**K2-4 Feste Grenzbeträge ohne Jahr.** `DiagrammSteuererklaerung.lean:108,115`. „Einkommen über 13 539 Euro (2027: 13 846)?“ Die Seite sagt „für 2026“, das Bild nicht. Bild 4 schickt für alte Jahre zu „Bild 1 bis 3“. Die Grenzen früherer Jahre waren niedriger (nicht am Text nachgelesen), „Keine Erklärung nötig“ kann dann für 2025 und früher falsch sein. Vorschlag: „2026:“ ins Bild und „für frühere Jahre gelten niedrigere Grenzen“.

**K2-5 „Was bewiesen ist“ beim Auto ist weiter als der Satz.** `site/autoimport-diagramm.md`. `auto_nova_wie_modell` variiert nur „elektrisch“ und „Behinderung“ (Pkw, 133 oder 0 g, noch nicht zugelassen). „genau dann, wenn das Modell für das Fahrzeug steuerpflichtig rechnet“ entsprechend einschränken. Der Behinderten-Kasten ist im Entwarnungssatz nicht enthalten.

## K3: fehlt

1. **Umwidmungszuschlag bei Pauschalierung** (`DiagrammImmoEst.lean:162`): „Steuer 18 % vom Erlös … Dazu Zuschläge“. Bei Umwidmung nach 2024 sind es durch den Zuschlag auf den Grundanteil bis zu 23,4 % (ab 2027 bis 27,3 %). Den Zuschlag benennen. In den Kästen ohne Umwidmung ist „Dazu Zuschläge“ unklar.
2. **Spätere Umwidmung und Sonderfälle:** § 30 Abs 6a verweist auf Abs 4 Z 1 zweiten und dritten Satz und gilt damit auch für Neuvermögen; die Seite nennt nur alten Grund. „Damit erledigt“ (`:167`) verschweigt, dass die Abgeltung bei späterer Umwidmung entfällt (§ 30b Abs 2 letzter Satz). Eine wechselseitige Grenzbereinigung (Z 4) wird kaum als „Bodenverfahren“ erkannt und endet dann bei „Steuerpflichtig“.
3. **„Sie zahlen 30 %“** (`:168`): wovon? „30 % vom Gewinn“ (Bemessungsgrundlage), sonst liest man 30 % vom Erlös.
4. **GrESt-Befreiungskästen** (`DiagrammGrundstueck.lean:150,152`): kein Hinweis auf die Eintragungsgebühr. Ehewohnung: Es fehlen „ohne Änderung der Eigentumsverhältnisse“ und die Anzeige binnen eines Monats, wenn die Befreiung wegfällt (§ 3 Abs 1 Z 7).
5. **Tarif** (`:127`): Die Erfüllung des Pflichtteils gilt nach § 7 Abs 1 Z 1 lit b nur bei Vereinbarung vor Ende des Verfahrens ohne Weiteres als unentgeltlich; die Schenkung auf den Todesfall steht in lit b nicht und wird nach der Gegenleistung eingeordnet. Die Frage führt beide ohne Bedingung zum Stufentarif.
6. **Import aus einem Drittland:** Übersiedlungsgut kann zoll- und einfuhrumsatzsteuerfrei sein (Unionsrecht, nicht am Text geprüft). Der Kasten `p-zoll` sagt nur „Abgaben“.
7. **Reihenfolge Zulassung → NoVA:** § 30a Abs 9a KFG erlaubt der Finanzverwaltung Zulassungssperren; § 11 Abs 6 NoVAG setzt eine Sperre voraus. „4. Zulassen. 5. NoVA“ ist nicht sicher; Hinweis „Ist das Fahrzeug gesperrt, zuerst zum Finanzamt“. Unsicher, ob beim privaten Eigenimport regelmäßig gesperrt wird. „ohne: ab Hereinbringen“ (`DiagrammAutoimport.lean:125`) ist als Zahlungsfrist aus § 11 Abs 3 nicht ablesbar; § 7 regelt dort nur das Entstehen.
8. **ORF:** Gründungsjahr (§ 8 Abs 3: Beitrag rückwirkend, obwohl es im Vorjahr keine Kommunalsteuer gab; `p-betrieb` sagt „wenn im Vorjahr“). Die Befreiung erlischt durch Abmeldung des Hauptwohnsitzes (§ 15 Abs 8a): beim Umzug neu beantragen, das steht nirgends.

## K4: Text

1. Autorenbericht, Pflichttabelle „Wohnung beim Tod“: „Anzeige, Gebühr K“. Die Gebühr steht in keinem der Kästen.
2. `EStG/Unentgeltlich.lean:177–178, 244` (30 und 80 Prozent) und `Faelle/HertasSchenkungen.lean:49` (80 %) nennen die Sätze ohne „Verkauf ab 2027“.
3. „auch vor dem Erben“ in der Fünfjahresfrage ist missverständlich; besser „Ihre eigenen Wohnjahre“.
4. `z-selbst`: „bis 15. des zweitfolgenden Monats“ ohne Bezugspunkt (nach Entstehen der Steuerschuld; Zahlung nach dem Monat der Selbstberechnung).
5. ORF `z-beschwerde`: statt „meist vier Wochen“ die Frist nennen (§ 7 Abs 4 VwGVG, hier nicht neu abgerufen).
6. ORF-Seite: „Die Befreiung braucht zweierlei“ passt nicht zu § 5 Abs 5 (unterjährig gesunken).
7. Offen-Kästen zur Erklärung: „bis Ende Juni abgeben“; für schon abgelaufene Fristen „sofort“.
8. `ris=`: `z-selbst` steht in §§ 11, 13 (verweist auf § 10), `p-einzeln` in § 31a (auf § 37), `k-offen` in § 79 (auf § 82), die Fälligkeit in `n-nova` in § 11 NoVAG (auf § 3).

## Eigene Pflichttabelle (entwarnende, verneinende, erlaubende Blätter)

| Blatt | Ergebnis |
| --- | --- |
| ImmoESt behördlicher Eingriff | zu eng (K2-1) |
| ImmoESt Schenkung | Merkmale gefragt; Teilentgelt hat eigenes Blatt; GrESt und Gebühr genannt |
| Haus/Wohnung frei | Merkmale gefragt (2/3, 2 oder 5 aus 10 Jahren, Aufgabe, etwa 1000 m²); Fehler im Nein-Weg (K1-1) |
| Gebäude frei (Hersteller) | Ja-Weg richtig, Nein-Weg zu streng (K1-2) |
| Keine Vorauszahlung (befreit, Rente) | stimmt mit § 30b Abs 4, § 30c Abs 4 |
| Abgegolten | Zufluss, Versteigerung, richtige Angaben genannt; spätere Umwidmung fehlt (K3-2) |
| Keine Pflicht (nicht ansässig) | stimmt mit § 42 Abs 2 |
| Keine Erklärung nötig | Merkmale des § 42 Abs 1 gefragt; Jahr fehlt (K2-4) |
| Freiwillig | Freiwilligenpauschale fehlt (K1-6); Reiseaufwandsentschädigung und Gewinnbeteiligung nur unter „Etwa“ mitgemeint |
| Antragsfrist vorbei / 2021 | stimmt mit § 41 Abs 2; 2021 endet am 31. 12. 2026 |
| GrESt bis 1 100 Euro | Freigrenze je Erwerbsvorgang, Anzeige genannt |
| Wohnung beim Tod befreit | Merkmale stimmen; Gebühr fehlt |
| Ehewohnung befreit | Bedingungen unvollständig (K3-4) |
| NoVA keine, schon bezahlt | stimmt mit § 1 Z 3 |
| NoVA keine, 0 g | stimmt mit § 3 Abs 1 Z 1, in beiden Fassungen |
| NoVA befreit, Behinderung | stimmt mit § 3 Abs 2 Z 2 (2027 neu gegliedert, für Private gleich) |
| Keine Erwerbsteuer | „neu“ richtig (höchstens 6 Monate oder höchstens 6 000 km) |
| ORF keine private Pflicht (keine Person; Betrieb) | erstes stimmt, zweites zu eng auf „Sie“ (K2-2) |
| ORF keine Befreiung, kein Grund | falsch je Haushalt (K1-3) |
| ORF keine Befreiung, zu hoch | Merkmale gefragt |

## Geprüft und in Ordnung
- **Altvermögen:** 86 % und 40 % bis 31. 12. 2026, 80 % und 30 % für Veräußerungen ab 1. 1. 2027 (§ 30 Abs 4, § 30b Abs 6, § 124b Z 498; Vergleich mit der Fassung zum 29. 7. 2026). Es zählt die Veräußerung, nicht der Zufluss. Zuschlag: Umwidmung nach 2024, Verkauf nach dem 30. 6. 2025, Deckel. `pauschaleAnschaffungProzent`, `umwidmungszuschlag`, `einkuenfte`, `wohnungseigentumBemessungCent` stimmen mit dem Wortlaut.
- **§ 3 Abs 1 Z 7a GrEStG:** Die Ehegatten-Voraussetzung steht im Schlussteil der Ziffer und gilt damit für alle fünf Erwerbswege. Die Lesart des Autors trägt.
- Grenzbeträge 13 539/13 846, 14 769/15 104, 2 463/2 519; 730 Euro; Stufentarif und die drei Beispielbeträge; § 82 Abs 8 und § 79 KFG; ORF-Grenzen rechnerisch.
- VwGH Ro 2022/15/0020, Ro 2025/13/0024 (1 000 m²) und Ra 2022/13/0091 (angemessene Frist): Die Rechtssätze stützen die Aussagen.
- Bilder unter 800 pt; die Einleitungen nennen die richtige Zahl an Bildern.

## Nicht geprüft
Zoll und Zollbefreiungen (Unionsrecht); NoVA-Tarif und §§ 2, 5 NoVAG; Grundstückswert bei Land- und Forstwirtschaft außerhalb der Familie; Rechtsprechung zum Zeitpunkt der Veräußerung bei bedingten Verträgen; Bemessung des Zuschlagsdeckels (nur Grundanteil ist eine Lesart); ORF-Richtsatz 2027 am BGBl und Beitragshöhe nach § 31 ORF-G; § 25a GGG selbst (RIS-Abruf ohne Treffer, passt zum Außerkrafttreten); VwGH-Entscheidungen nur als Rechtssätze; die Bilder nicht als PNG angesehen; Lean-Bau, Mutation und die Prüfungen ohne Lean (laufen beim Auftraggeber).

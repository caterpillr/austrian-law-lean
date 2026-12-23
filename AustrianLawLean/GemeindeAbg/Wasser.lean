import AustrianLawLean.GemeindeAbg.Kanal

/-!
# Wasseranschlussabgaben und Wassergebühren der Gemeinden (Landesrecht, Rahmen der Gemeindeabgabe)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit `ris.py gesetz ... --land ... --datum 2026-12-07`). Die Fassung ab 1. Jänner 2027
(Abruf mit `--datum 2027-01-01`, Textvergleich je Gesetz) ist bei allen gelesenen Wassergesetzen gleich: keine kundgemachte Änderung.
Rechtsgrundlage sind § 16 Abs 1 Z 15 FAG 2024 (Interessentenbeiträge, ohne Höhenbegrenzung im FAG) und § 17 Abs 3 Z 4 FAG 2024 (Gebühren bis zum doppelten Jahreserfordernis, vorbehaltlich weitergehender Ermächtigung durch die Landesgesetzgebung). Der Aufbau folgt `GemeindeAbg.Kanal`
(gleiche Typen `Beitrag`, `Satzgrenze`, `Pruefung`, `GebuehrRegel`): Das Landesgesetz setzt den Rahmen, die **Gemeinde setzt Einheitssatz und Gebührensatz durch Verordnung
(Wasserabgabenordnung, Wassergebührenordnung)**; die Sätze sind Eingaben. Die Wiener Umweltabgabe auf Wasser ist ein eigenes Modul (AP 128), nicht hier.

| Land | Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Wasserleitungsabgabengesetz (Einhebung einer Wasserleitungsabgabe durch die Gemeinden), §§ 2, 4 | `LBG40002020`, `LBG40027460` |
| Kärnten | Gemeindewasserversorgungsgesetz (K-GWVG), §§ 12, 13, 16, 24, Anlage | `LKT12004629`, `LKT12004630`, `LKT40019842`, `LKT40018516`, `LKT12004644` |
| Niederösterreich | Gemeindewasserleitungsgesetz 1978, §§ 5, 6, 9, 10 | `LNO40004761`, `LNO40016051`, `LNO40016055`, `LNO40004767` |
| Salzburg | Benützungsgebührengesetz §§ 2, 6, 7 | `LSB12013050`, `LSB12001063`, `LSB12001064` |
| Steiermark | Wasserleitungsbeitragsgesetz § 4; Gemeindewasserleitungsgesetz 1971 § 5 | `LST40020571`; `LST40032760` |
| Wien | Wasserversorgungsgesetz §§ 6a (auch Abs 11), 20 (auch Abs 3) | `LWI40018008`, `LWI40015098` |
| Oberösterreich | Interessentenbeiträge-Gesetz 1958 § 1 (Wasserleitungs-Anschlussgebühr) | `LOO12000393` |
| Tirol, Vorarlberg | **nicht gefunden** (siehe Befunde) | – |

Zitate (Wortlaut RIS):
* **Burgenland, § 4 (`LBG40027460`):** „Die Höhe der Abgabe ergibt sich aus dem Produkt der festgesetzten Wassermenge (Abs. 2) mit dem Einheitssatz (Abs. 3).“ „Die Mengenangaben erfolgen nach m 3 pro Stunde.“
  „Er darf das Doppelte jenes Betrages nicht überschreiten, der sich aus der Teilung der unter Zugrundelegung der im Zeitpunkt der Beschlußfassung für die gesamte Wasserleitungsanlage erforderlichen Baukosten durch die gesamte festgesetzte Wassermenge ergibt.“
  Abs 4: „Unbeschadet der vorstehenden Bestimmungen über die Berechnung der Abgabe dürfen bei Wohngebäuden bis zu zwei Wohnungen maximal 70 % des jeweiligen im Sinne des Abs. 3 errechneten und festgesetzten Einheitssatzes angewendet werden. Für Anschlüsse, die ausschließlich der Löschwasserversorgung dienen, wird die Abgabe mit 25 % des errechneten Betrages begrenzt.“
* **Kärnten, §§ 12, 13, 24 und Anlage (`LKT12004629`, `LKT12004630`, `LKT40018516`, `LKT12004644`):** „Die Höhe des Wasseranschlußbeitrages ergibt sich aus der Vervielfachung der Summe der Bewertungseinheiten für das anzuschließende Grundstück oder Bauwerk mit dem Beitragssatz (§ 13).“
  § 13 Abs 1 nennt für den Beitragssatz keinen Höchstbetrag („ist einerseits auf die Errichtungskosten abzüglich […] und andererseits auf die Summe der Bewertungseinheiten […] Bedacht zu nehmen“). Anlage: „Für die Herstellung eines Wasseranschlusses beträgt die Bewertungseinheit jedenfalls 1 (Grundeinheit)“, Wohnraum je Quadratmeter Nutzfläche 0,01.
  § 24 Abs 2: „Werden die Wasserbezugsgebühren nach Bereitstellungsgebühr und Benützungsgebühr geteilt ausgeschrieben, hat das Gebührenaufkommen aus der Benützungsgebühr zumindest 50 v.H. des Aufkommens an Wasserbezugsgebühren für die gesamte Wasserversorgungsanlage zu betragen.“
* **Niederösterreich, §§ 6, 9, 10 (`LNO40016051`, `LNO40016055`, `LNO40004767`):** „Die Höhe der Wasseranschlußabgabe ist derart zu berechnen, daß die Berechnungsfläche (Abs. 3 und 4) für das angeschlossene Grundstück mit dem Einheitssatz (Abs. 5) vervielfacht wird.“
  Berechnungsfläche: „die Hälfte der bebauten Fläche a) bei Wohngebäuden mit der um eins erhöhten Anzahl der mit Wasser zu versorgenden Geschosse vervielfacht, b) in allen anderen Fällen verdoppelt und das Produkt um 15 % der unbebauten Fläche vermehrt“, die unbebaute Fläche „nur bis zu einem Ausmaß von höchstens 500 m²“.
  „Der Einheitssatz darf 5 % der auf den laufenden Meter der Gemeindewasserleitung entfallenden durchschnittlichen Baukosten nicht übersteigen.“
  § 9 Abs 2: „Der Bereitstellungsbetrag ist so festzusetzen, daß der Jahresertrag an Bereitstellungsgebühren 50 % des Jahresaufwandes (§ 10 Abs. 5) nicht übersteigt. Er hat mindestens € 1,80 (pro m 3 /h) zu betragen“. § 10 Abs 5: Die Grundgebühr in Euro pro Kubikmeter ist so festzusetzen, „daß der voraussichtliche Jahresertrag an Wasserversorgungsabgaben und Wassergebühren den für die Erhaltung und den Betrieb der Gemeindewasserleitung sowie die Verzinsung und Tilgung der Anlagekosten erforderlichen voraussichtlichen doppelten Jahresaufwand nicht übersteigt“; „Die Grundgebühr darf nicht höher sein als das Doppelte des nach der Anlage 1 errechneten Wertes.“
* **Salzburg (`LSB12013050`, `LSB12001063`, `LSB12001064`):** Die Wasseranschlussgebühr „wird in einem Pauschsatz erhoben, der unter Berücksichtigung der geschätzten Höhe des Wasserverbrauches sowie der Länge und des Querschnittes des zum Anschluß des Grundstückes (Objektes) erforderlichen Hauptrohrstranges“ festzusetzen ist (§ 6 Abs 1); die laufende Wasserbenützungsgebühr wird „nach dem Ausmaß des tatsächlichen Wasserverbrauches“ bemessen (§ 7 Abs 1). Höchstmaß der Gebühren: § 2 Abs 2 Benützungsgebührengesetz (Wortlaut siehe `GemeindeAbg.Kanal`: Verweis auf die bundesgesetzliche Ermächtigung).
* **Steiermark, Wasserleitungsbeitragsgesetz § 4 (`LST40020571`):** „Die Höhe des Wasserleitungsbeitrages bestimmt sich bei Gebäuden aus dem Produkt von Einheitssatz und der Bruttogeschoßflächen (in Quadratmetern).“ „Dabei sind Keller- und Dachgeschoße zur Hälfte, die übrigen Geschoße zur Gänze zu berechnen“; bei unbebauten Liegenschaften beträgt der Berechnungsfaktor „unabhängig von der Größe der Liegenschaft, 100“.
  Der Einheitssatz „darf, in Euro ausgedrückt, 7,5% der durchschnittlichen, für die gesamte öffentliche Wasserversorgungsanlage erforderlichen Baukosten auf den laufenden Meter der Anlage nicht übersteigen“. Gemeindewasserleitungsgesetz 1971 § 5 Abs 1 (`LST40032760`): Die Gemeinden werden ermächtigt, eine einmalige Abgabe „bis zur Höhe der tatsächlichen Herstellungskosten der Anschlußleitung zu erheben (Anschlußgebühr)“; Abs 2 lässt das bundesgesetzlich eingeräumte Recht auf Wasserverbrauchsgebühren (Wasserzins) und Wasserzählergebühren „unberührt“.
* **Wien, §§ 6a, 20 (`LWI40018008`, `LWI40015098`):** „Bei einer neu hergestellten Anschlussleitung wird die Anschlussabgabe durch Multiplikation der Kennzahl (Abs. 6) mit dem Einheitssatz (Abs. 7) errechnet.“ Kennzahl nach dem Innendurchmesser in mm: bis 42: 7, über 42 bis 53: 17, über 53 bis 86: 50, über 86 bis 106: 78, über 106: 176.
  „Der Einheitssatz ist vom Gemeinderat mit 30 vH der durchschnittlichen Kosten für Erd- und Baumeisterarbeiten, Rohmaterial, Rohrlegearbeiten, Austauschmaterial und definitive Straßeninstandsetzung für die Herstellung eines Laufmeters einer Versorgungsleitung DN 100 durch Verordnung festzusetzen.“ „Auf die zu entrichtende Anschlussabgabe ist ein für dieselbe Liegenschaft nachweislich bezahlter Anliegerbeitrag gemäß § 51 der Bauordnung für Wien mit jenem Hundertsatz anzurechnen, der auf die Kosten der Verlegung der Versorgungsleitung entfallen ist.“
  § 6a Abs 11: „Die Bestimmungen des Abs. 7 zur Ermittlung des Einheitssatzes sind bei Vorliegen einer bundesgesetzlichen Ermächtigung zur Erhebung der Gebühren nicht anzuwenden.“ Dann kann der Gemeinderat den Einheitssatz durch Verordnung festsetzen und eine Wertsicherung nach dem Baupreisindex Tiefbau vorsehen. § 20 Abs 3: „Die Ermächtigung nach Abs. 2 ist nur anwendbar, sofern die auf Basis des § 7 Abs. 5 des Finanz-Verfassungsgesetzes 1948 […] bundesgesetzlich bestehende Ermächtigung […] entfällt oder eingeschränkt wird.“
  § 20 Abs 2: „Der mutmaßliche Jahresertrag dieser Gebühren darf das doppelte Jahreserfordernis für die Erhaltung und den Betrieb der benützten Einrichtungen sowie für die Verzinsung und Tilgung der Errichtungskosten unter Berücksichtigung einer der Art der Einrichtungen entsprechenden Lebensdauer nicht übersteigen.“ Die Wasserbezugsgebühren sind „durch Multiplikation der Gebühr für einen Kubikmeter Wasser mit der Kubikmeteranzahl der bezogenen Wassermenge zu errechnen“.
* **Oberösterreich, Interessentenbeiträge-Gesetz 1958 § 1 (`LOO12000393`):** erlaubt Interessentenbeiträge für die „Wasserleitungs-Anschlußgebühr“; Teilungsschlüssel und Deckelung wie bei der Kanal-Anschlußgebühr (Wortlaut siehe `GemeindeAbg.Kanal`).

## Rechtsprechung

* Abfrage im RIS (VwGH, Norm „NÖ GWLG 1978 §6“): 0 Treffer; zu den übrigen Wassergesetzen wurde keine gefestigte Rechtsprechung mit Zahlen gelesen. **Kein Praxisfall** (Paketdatei, `offen`).

* VfGH 7. 12. 2023, V76/2023 ua, zu Wasser- und Kanalgebührenordnungen einer oberösterreichischen Gemeinde (Entscheidungstext am 23. Dezember 2026 gelesen), ECLI:AT:VFGH:2023:V76.2023: »Ob ein solcher Zusammenhang besteht, ist im Einzelfall nach dem Gesamtbild der Verhältnisse und unter Berücksichtigung eines längeren Zeitraumes zu beurteilen«. Zur Grundlage (B260/01) und zur Spannung mit dem Wortlaut siehe `GemeindeAbg.Kanal`; für Oberösterreich führt dieses Modul kein Landesgesetz (`gebuehrPruefen` sagt `.keineRegelGelesen`), die Höhe prüft `Kanal.fagHoehe` unmittelbar nach dem FAG.

## Spannungen

### In Niederösterreich zählen die Wasseranschlussabgaben in die Schranke der Gebühren
**Art:** Höchstgericht

**Wortlaut:** § 10 Abs 5 NÖ Gemeindewasserleitungsgesetz 1978 (LNO40004767): „daß der voraussichtliche Jahresertrag an Wasserversorgungsabgaben und Wassergebühren den für die Erhaltung und den Betrieb der Gemeindewasserleitung sowie die Verzinsung und Tilgung der Anlagekosten erforderlichen voraussichtlichen doppelten Jahresaufwand nicht übersteigt“; „Die Grundgebühr darf nicht höher sein als das Doppelte des nach der Anlage 1 errechneten Wertes.“

**Rechtsprechung:** VfGH 10. 10. 2002, G229/02 ua, ECLI:AT:VFGH:2002:G229.2002: eine landesgesetzliche Ermächtigung darf die bundesgesetzliche »nur konkretisieren und nicht einschränken«; § 17 Abs 3 Z 4 FAG 2024 begrenzt nach seinem Wortlaut den Ertrag der Gebühren.

**Modell:** Die Schranke zählt die Anschlussabgaben mit und kann insoweit enger sein als die Ermächtigung. Ob sie hält, ist offen; zu ihr wurde keine Entscheidung gelesen. `gebuehrPruefen` rechnet den Wortlaut des Landesgesetzes, `Kanal.fagHoehe` nur den Gebührenertrag.

## Befunde

* **Tirol und Vorarlberg: kein Landesgesetz über Wasseranschlussabgaben oder Wassergebühren gefunden.** Volltextsuche im RIS-Landesrecht (7. 12. 2026) nach „Wasserversorgung“, „Wasserleitung“, „Wasseranschluss“ mit „Abgabe“, „Gebühr“ ergab für beide Länder 0 Treffer. Das heißt: **nicht gefunden, nicht „gibt es nicht“**. Für das Burgenland ist zwar das Wasserleitungsabgabengesetz (einmalige Abgabe) gelesen, aber **kein Landesgesetz über die laufende Wasserbezugsgebühr gefunden**.
* **Burgenland: bei Wohngebäuden bis zu zwei Wohnungen höchstens 70 vH des Einheitssatzes, bei reinem Löschwasseranschluss die Abgabe auf 25 vH begrenzt** (§ 4 Abs 4, `bgldAbgabe`, `bgld_grenze`). Das Ergebnis ist deshalb ein Höchstbetrag: Die Gemeinde darf weniger festsetzen.
* **Kärnten: kein Euro-Höchstbetrag für den Wasserbeitragssatz** (anders als beim Kanal mit 3.500 Euro, `ktn_kein_deckel`).
* **Niederösterreich: Der Jahresertrag aus Abgaben und Gebühren zusammen ist auf den doppelten Jahresaufwand gedeckelt** (§ 10 Abs 5), nicht nur die Gebühr; die Bereitstellungsgebühr ist zusätzlich auf 50 vH des Jahresaufwandes beschränkt, mit Mindestbetrag 1,80 Euro je m³/h (`noe_bereitstellung`).
* **Steiermark: Die Anschlussgebühr für die Anschlussleitung ist auf die tatsächlichen Herstellungskosten begrenzt**, der Wasserleitungsbeitrag auf 7,5 vH der Meterkosten; das Wasserzinsrecht bleibt dem Bundesrecht (FAG) überlassen: Das Landesgesetz regelt die Höhe des Wasserzinses nicht.
* **Wien: Der Einheitssatz nach § 6a Abs 7 (30 vH der Kosten je Laufmeter DN 100, `wienEinheitssatzAbs7`) gilt nach Abs 11 nicht, solange eine bundesgesetzliche Ermächtigung besteht**; dann setzt der Gemeinderat den Einheitssatz durch Verordnung fest (mit Wertsicherung möglich), der Wortlaut nennt keine Grenze (`satzgrenze .wien = keine`). Auch die Ermächtigung zur Wasserbezugsgebühr (§ 20 Abs 2 mit dem doppelten Jahreserfordernis) ist nach § 20 Abs 3 nur anwendbar, wenn die bundesgesetzliche entfällt oder eingeschränkt wird (`ausdruecklichNachrangig`). Die Verordnung mit dem Betrag ist im RIS nicht gefunden. Ein bezahlter Anliegerbeitrag wird nach § 51 BO für Wien anteilig angerechnet.

**Annahmen:** (1) Beträge in Cent, Wassermengen in Zehntel m³/h, Flächen in ganzen m², abgerundet (keine Rundung im Wortlaut). (2) Kärnten: Bewertungseinheiten mindestens 1 (Lesart „anzurechnen“), Wohnraum 0,01 je m² (10 Tausendstel). (3) Die Klassen der Wasserzähler über 40 m³/h (10er-Klassen, „jeweiliger Mittelwert“) sind Lesart: Mitte der Klasse (45 für über 40 bis 50). (4) Niederösterreich: Die Anlage 1 (Grundgebühr) ist nicht modelliert, der Wert nach Anlage 1 ist Eingabe. (5) Wien: Der Anteil des Anliegerbeitrags für die Verlegung der Versorgungsleitung (Hundertsatz) ist Eingabe. (6) Burgenland: Die Abschläge (70 vH, 25 vH) sind die Höchstwerte nach dem Wortlaut („maximal“, „begrenzt“); das Modell rechnet mit ihnen, Zwischenwerte sind nicht gerundet, das Ergebnis ist abgerundet. (7) `gebuehrPruefen` prüft nur die Zahlengrenze (`.bisZumDoppelten`), kein Urteil, ob die Gebühr zulässig ist. Über dem einfachen Jahreserfordernis braucht es bei Benützungsgebühren Gründe mit innerem Zusammenhang (VfGH B260/01, V76/2023 ua), siehe `Kanal.fagHoehe`; bei Niederösterreich ist dort nur der Gebührenertrag gemeint, nicht die Summe mit den Anschlussabgaben nach § 10 Abs 5. (8) Engere Landesschranken (siehe Spannungen): Niederösterreich (§ 10 Abs 5: Abgaben und Gebühren zusammen; Grundgebühr höchstens das Doppelte des Wertes nach Anlage 1; § 9 Abs 2: Bereitstellungsgebühren höchstens 50 vH des Jahresaufwandes, ein Teilbereich). Wien nennt das doppelte Jahreserfordernis wie das FAG; Salzburg und Kärnten verweisen auf das FAG (Kärnten mit Mindestanteil der Benützungsgebühr). Zeit von `Kanal.fagHoehe`: siehe `GemeindeAbg.Kanal`, Annahme 9.

## Nicht modelliert

* Wien: Wertsicherung des Einheitssatzes nach dem Baupreisindex Tiefbau (§ 6a Abs 11), Anrechnung von Neu- und Umlegungskosten (§ 6a Abs 8). Burgenland: Neuberechnung nach Um- und Zubau (§ 4 Abs 5).
* Ergänzungs-, Sonder- und Nachtragsabgaben, Vorauszahlungen, Abteilung von Grundstücken (Niederösterreich § 6 Abs 8), Befreiungen, Ermäßigung für Betriebe mit großem Wasserverbrauch (Niederösterreich § 10 Abs 6: bis auf 70 vH), Wasserzählergebühren, Wasserumsatzsteuer, Verordnungen der Gemeinden.
* Bauordnungen: Die Anschlusspflicht an die Wasserleitung steht in den Baugesetzen (`WrBO`, `NOeBO` und andere), nicht hier. Die Wiener Umweltabgabe auf Wasser gehört zu AP 128.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Wasseranschlussbeiträge und Wassergebühren der Gemeinden (Burgenland, Kärnten ohne Eurodeckel, Niederösterreich mit Verrechnungsgröße und Bereitstellungsgebühr, Steiermark, Burgenland mit 70-vH-Regel für kleine Wohngebäude und 25 vH für Löschwasser, Wien mit Kennzahl und Anrechnung, Einheitssatz nachrangig); Tirol und Vorarlberg sowie die laufende Gebühr im Burgenland: nicht gefunden | `bgld_grenze`, `noe_grenze`, `stmk_grenze`, `ktn_kein_deckel`, `wien_einheitssatz`, `wien_kennzahl_monoton`, `wien_anrechnung`, `schluessel_offen_und_nicht_gefunden`, `wasser_gebuehr_doppeltes_erfordernis`, `noe_verrechnungsgroesse`, `noe_bereitstellung`, `noe_grundgebuehr`, `fuenf_laender_zulaessig`, `wasser_gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe`

namespace AustrianLawLean.GemeindeAbg.Wasser

open Kanal

/-- Angaben zu einem Wasseranschluss (Flächen in m², Wassermenge in Zehntel m³/h, Durchmesser in mm). Jedes Land liest nur die Felder, die sein Wortlaut verwendet. -/
structure Anschluss where
  /-- Bebaute Fläche in m². -/
  bebaut : Nat
  /-- Zahl der mit Wasser zu versorgenden Geschoße (Niederösterreich, nur Wohngebäude). -/
  geschosse : Nat
  /-- Unbebaute Fläche in m² (Niederösterreich: nur bis 500 m² gezählt). -/
  unbebaut : Nat
  /-- Wohngebäude (Niederösterreich: Geschoßfaktor, sonst verdoppelt; Burgenland: 70-vH-Regel bei höchstens zwei Wohnungen). -/
  wohngebaeude : Bool
  /-- Wohnnutzfläche in m² (Kärnten 0,01 Bewertungseinheiten je m²). -/
  wohnNutz : Nat
  /-- Bruttogeschoßfläche in m² (Steiermark; Keller und Dachgeschoße schon zur Hälfte gerechnet). -/
  brutto : Nat
  /-- Unbebaute Liegenschaft (Steiermark: Berechnungsfaktor 100). -/
  unbebauteLiegenschaft : Bool
  /-- Festgesetzte Wassermenge in Zehntel m³/h (Burgenland). -/
  mengeZehntel : Nat
  /-- Innendurchmesser der Anschlussleitung in mm (Wien). -/
  durchmesser : Nat
  /-- Zahl der Wohnungen des Wohngebäudes (Burgenland § 4 Abs 4: bis zu zwei Wohnungen). -/
  wohnungen : Nat
  /-- Anschluss dient ausschließlich der Löschwasserversorgung (Burgenland § 4 Abs 4: Abgabe auf 25 vH begrenzt). -/
  nurLoeschwasser : Bool
  deriving DecidableEq, Repr

/-- Kosten- und Mengenangaben der Gemeinde für die Grenze des Einheitssatzes. -/
structure Kosten where
  /-- Erforderliche Baukosten der gesamten Wasserleitungsanlage in Cent. -/
  errichtung : Nat
  /-- Länge des Leitungsnetzes in m (Niederösterreich, Steiermark). -/
  laenge : Nat
  /-- Gesamte festgesetzte Wassermenge in Zehntel m³/h (Burgenland). -/
  summeMengeZehntel : Nat
  /-- Durchschnittskosten je Laufmeter Versorgungsleitung DN 100 in Cent (Wien). -/
  lfmKosten : Nat
  deriving DecidableEq, Repr

/-- Wien, § 6a Abs 7 Wasserversorgungsgesetz: Der Einheitssatz beträgt 30 vH der durchschnittlichen Kosten je Laufmeter Versorgungsleitung DN 100 (Cent, abgerundet). **Nach Abs 11 nicht anzuwenden, solange eine bundesgesetzliche Ermächtigung besteht**; dann setzt der Gemeinderat den Einheitssatz durch Verordnung fest, `satzgrenze .wien` ist deshalb `keine`. -/
def wienEinheitssatzAbs7 (k : Kosten) : Nat := k.lfmKosten * 30 / 100

/-- Die Grenze des Einheitssatzes je Einheit (Cent). Nenner null: Der Wortlaut lässt die Rechnung offen, das Modell gibt `keine`. Wien: `keine` (siehe `wienEinheitssatzAbs7`). -/
def satzgrenze (l : Land) (k : Kosten) : Satzgrenze :=
  match l with
  | .burgenland => if k.summeMengeZehntel = 0 then .keine else .hoechstens (2 * k.errichtung * 10 / k.summeMengeZehntel)
  | .niederoesterreich => if k.laenge = 0 then .keine else .hoechstens (k.errichtung * 5 / (100 * k.laenge))
  | .steiermark => if k.laenge = 0 then .keine else .hoechstens (k.errichtung * 75 / (1000 * k.laenge))
  | .wien => .keine
  | _ => .keine

/-- Die Kennzahl der Wiener Anschlussleitung nach dem Innendurchmesser (§ 6a Abs 6). -/
def wienKennzahl (mm : Nat) : Nat :=
  if mm ≤ 42 then 7 else if mm ≤ 53 then 17 else if mm ≤ 86 then 50 else if mm ≤ 106 then 78 else 176

/-- Burgenland, § 4 Abs 1 und 4: festgesetzte Wassermenge (m³/h) mal Einheitssatz; bei Wohngebäuden bis zu zwei Wohnungen höchstens 70 vH des Einheitssatzes, bei reinem Löschwasseranschluss höchstens 25 vH des errechneten Betrags (Höchstbetrag, Cent, abgerundet; Zwischenwerte nicht gerundet). -/
def bgldAbgabe (a : Anschluss) (satz : Nat) : Nat :=
  a.mengeZehntel * satz * (if a.wohngebaeude && decide (a.wohnungen ≤ 2) then 70 else 100) * (if a.nurLoeschwasser then 25 else 100) / (10 * 100 * 100)

/-- Der Anschlussbeitrag für den Satz `satz` je Einheit (Cent). Einheiten: Burgenland m³/h (Höchstbetrag, `bgldAbgabe`), Kärnten Bewertungseinheit, Niederösterreich m² Berechnungsfläche, Steiermark m² Bruttogeschoßfläche (bei unbebauter Liegenschaft Faktor 100), Wien Kennzahl. Rundung abgerundet. -/
def beitrag (l : Land) (a : Anschluss) (satz : Nat) : Beitrag :=
  match l with
  | .burgenland => .betrag (bgldAbgabe a satz)
  | .kaernten => .betrag (max 1000 (10 * a.wohnNutz) * satz / 1000)
  | .niederoesterreich =>
      .betrag (((if a.wohngebaeude then a.bebaut * (a.geschosse + 1) * 100 else a.bebaut * 200) + 30 * min a.unbebaut 500) * satz / 200)
  | .steiermark => .betrag ((if a.unbebauteLiegenschaft then 100 else a.brutto) * satz)
  | .wien => .betrag (wienKennzahl a.durchmesser * satz)
  | .oberoesterreich => .schluesselOffen
  | .salzburg => .schluesselOffen
  | .tirol => .keinLandesgesetzGefunden
  | .vorarlberg => .keinLandesgesetzGefunden

/-- Der Beitrag mit Prüfung des Satzes gegen die Grenze des Landesgesetzes. -/
def beitragGeprueft (l : Land) (k : Kosten) (a : Anschluss) (satz : Nat) : Beitrag :=
  if satzPasst (satzgrenze l k) satz then beitrag l a satz else .satzUnzulaessig

/-- Wien: Anschlussabgabe nach Anrechnung eines bezahlten Anliegerbeitrags (Cent) mit dem Hundertsatz `anteil`, der auf die Kosten der Verlegung der Versorgungsleitung entfällt (§ 6a Abs 8, nicht negativ). -/
def wienNachAnrechnung (abgabe anliegerbeitrag anteil : Nat) : Nat :=
  abgabe - anliegerbeitrag * anteil / 100

/-- Die Regel der Wassergebühr je Land; `none`: kein Landesgesetz über die Höhe gefunden (Burgenland laufende Gebühr, Oberösterreich, Steiermark Wasserzins, Tirol, Vorarlberg). Niederösterreich: Jahresertrag aus Abgaben und Gebühren zusammen. -/
def gebuehrRegel (l : Land) : Option GebuehrRegel :=
  match l with
  | .kaernten => some ⟨2, .verweisFag, 50⟩
  | .niederoesterreich => some ⟨2, .ausdruecklich, 0⟩
  | .salzburg => some ⟨2, .verweisFag, 0⟩
  | .wien => some ⟨2, .ausdruecklichNachrangig, 0⟩
  | _ => none

/-- Prüfung des Ertrags gegen das Jahreserfordernis (Cent); Niederösterreich zählt Anschlussabgaben und Gebühren zusammen, der Aufrufer übergibt die Summe. Nur die Zahlengrenze: `.bisZumDoppelten` heißt „nicht über dem Doppelten“ (Annahme 7), nicht ‚zulässig‘. -/
def gebuehrPruefen (l : Land) (erfordernis ertrag : Nat) : Pruefung :=
  match gebuehrRegel l with
  | none => .keineRegelGelesen
  | some r => if ertrag ≤ r.faktor * erfordernis then .bisZumDoppelten else .unzulaessig

/-- Wie `Kanal.gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe` für die Wassergebühr: Wo eine Regel über die Gebühr allein gelesen ist, setzt `.bisZumDoppelten` den inneren Zusammenhang voraus. Niederösterreich ist ausgenommen, weil dort `gebuehrPruefen` die Summe mit den Anschlussabgaben prüft (§ 10 Abs 5), `fagHoehe` aber nur den Gebührenertrag. -/
theorem wasser_gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe (l : Land) (e a : Nat) (hl : gebuehrRegel l ≠ none) (_hn : l ≠ .niederoesterreich) :
    gebuehrPruefen l e a = .bisZumDoppelten ↔ fagHoehe e a .ja = .ja := by
  have h2 : ∀ r, gebuehrRegel l = some r → r.faktor = 2 := by
    intro r; cases l <;> simp [gebuehrRegel] <;> intro h <;> subst h <;> rfl
  rw [fagHoehe_ja_gdw]
  unfold gebuehrPruefen
  split
  · rename_i h; exact absurd h hl
  · rename_i r h
    rw [h2 r h]
    split <;> simp <;> omega

example : gebuehrPruefen .salzburg 1000000 2000001 = .bisZumDoppelten ↔ fagHoehe 1000000 2000001 .ja = .ja :=
  wasser_gebuehrPruefen_bisZumDoppelten_gdw_fagHoehe .salzburg _ _ (by decide) (by decide)

/-- Die Verrechnungsgröße des Wasserzählers in m³/h nach § 9 Abs 3 Niederösterreich aus dem größten zulässigen Durchfluss `q` in m³/h (Klassen bis 40; darüber 10er-Klassen, Mitte der Klasse: Lesart). -/
def verrechnungsgroesse (q : Nat) : Nat :=
  if q ≤ 5 then 3 else if q ≤ 10 then 7 else if q ≤ 15 then 12 else if q ≤ 20 then 17 else if q ≤ 30 then 25 else if q ≤ 40 then 35
  else (q + 9) / 10 * 10 - 5

/-- Niederösterreich, § 9: Der Bereitstellungsbetrag (Cent je m³/h) muss mindestens 1,80 Euro betragen, und der Jahresertrag der Bereitstellungsgebühren darf 50 vH des Jahresaufwandes nicht übersteigen. -/
def noeBereitstellungPruefen (betrag ertrag aufwand : Nat) : Pruefung :=
  if betrag < 180 then .unzulaessig else if 2 * ertrag ≤ aufwand then .zulaessig else .unzulaessig

/-- Niederösterreich: Die Bereitstellungsgebühr eines Zählers (Cent) ist Verrechnungsgröße mal Bereitstellungsbetrag. -/
def noeBereitstellung (q betrag : Nat) : Nat := verrechnungsgroesse q * betrag

/-- Wasserbezugsgebühr (Niederösterreich und Wien): Kubikmeter mal Gebühr je Kubikmeter (Cent). -/
def bezugsgebuehr (kubikmeter gebuehrJeM3 : Nat) : Nat := kubikmeter * gebuehrJeM3

/-- Niederösterreich: Die Grundgebühr darf höchstens das Doppelte des Wertes nach Anlage 1 betragen (Eingabe in Cent je m³). -/
def noeGrundgebuehrPasst (anlagenwert grundgebuehr : Nat) : Bool := decide (grundgebuehr ≤ 2 * anlagenwert)

/-! ## Der Rahmen der Länder: Beispiele und Grenzfälle -/

/-- Ein Beispielanschluss: Wohnhaus mit 100 m² bebaut, 2 Geschoßen, 400 m² unbebaut, 120 m² Wohnnutzfläche, 200 m² Bruttogeschoßfläche, 3 m³/h, Leitung 32 mm, eine Wohnung. -/
def haus : Anschluss := ⟨100, 2, 400, true, 120, 200, false, 30, 32, 1, false⟩

/-- Beispielkosten: 2 Millionen Euro Baukosten, 8 000 m Netz, Summe der Wassermengen 5 000 m³/h, 300 Euro je Laufmeter DN 100. -/
def kosten : Kosten := ⟨200000000, 8000, 50000, 30000⟩

/-- Burgenland: Der Einheitssatz ist höchstens das Doppelte der Baukosten je m³/h (2 000 000 Euro durch 5 000 m³/h, doppelt 800 Euro). Die Grenze selbst ist zulässig, ein Cent mehr nicht. Das Beispielhaus ist ein Wohngebäude mit einer Wohnung: höchstens 70 vH des Einheitssatzes (1 680 Euro statt 2 400 Euro); bei drei Wohnungen die vollen 2 400 Euro, bei reinem Löschwasseranschluss höchstens 25 vH davon (600 Euro). -/
theorem bgld_grenze :
    satzgrenze .burgenland kosten = .hoechstens 80000 ∧
    beitragGeprueft .burgenland kosten haus 80000 = .betrag 168000 ∧
    beitragGeprueft .burgenland kosten haus 80001 = .satzUnzulaessig ∧
    beitrag .burgenland { haus with wohnungen := 3 } 80000 = .betrag 240000 ∧
    beitrag .burgenland { haus with wohngebaeude := false, nurLoeschwasser := true } 80000 = .betrag 60000 := by decide

/-- Niederösterreich: Einheitssatz höchstens 5 vH der Baukosten je Meter (250 Euro, also 12,50 Euro); Berechnungsfläche des Wohnhauses 150 m² plus 60 m². Ein Nichtwohngebäude zählt die bebaute Fläche doppelt (halbe Fläche verdoppelt), also 100 m² plus 60 m². -/
theorem noe_grenze :
    satzgrenze .niederoesterreich kosten = .hoechstens 1250 ∧
    beitragGeprueft .niederoesterreich kosten haus 1250 = .betrag (210 * 1250) ∧
    beitragGeprueft .niederoesterreich kosten haus 1251 = .satzUnzulaessig ∧
    beitrag .niederoesterreich { haus with wohngebaeude := false } 1000 = .betrag (160 * 1000) := by decide

/-- Steiermark: höchstens 7,5 vH der Baukosten je Meter (18,75 Euro je m²); eine unbebaute Liegenschaft zählt unabhängig von der Größe 100 Einheiten. -/
theorem stmk_grenze :
    satzgrenze .steiermark kosten = .hoechstens 1875 ∧
    beitragGeprueft .steiermark kosten haus 1875 = .betrag (200 * 1875) ∧
    beitragGeprueft .steiermark kosten haus 1876 = .satzUnzulaessig ∧
    beitrag .steiermark { haus with unbebauteLiegenschaft := true, brutto := 5000 } 1000 = .betrag 100000 := by decide

/-- Kärnten: kein Euro-Höchstbetrag für den Beitragssatz; die Bewertungseinheiten sind mindestens 1. -/
theorem ktn_kein_deckel (k : Kosten) (a : Anschluss) (s : Nat) :
    beitragGeprueft .kaernten k a s = .betrag (max 1000 (10 * a.wohnNutz) * s / 1000) := by
  simp [beitragGeprueft, satzgrenze, satzPasst, beitrag]

/-- Wien: Der Wortlaut des § 6a Abs 7 (30 vH der Meterkosten, hier 90 Euro) gilt nur ohne bundesgesetzliche Ermächtigung (Abs 11); das Modell nennt deshalb keine Grenze für den Satz. Anschlussleitung 32 mm hat die Kennzahl 7. Die Kennzahlen sind nach Durchmesser gestuft und wachsen (Monotonie). -/
theorem wien_einheitssatz :
    wienEinheitssatzAbs7 kosten = 9000 ∧ satzgrenze .wien kosten = .keine ∧ beitragGeprueft .wien kosten haus 9000 = .betrag (7 * 9000) ∧
    beitragGeprueft .wien kosten haus 8999 = .betrag (7 * 8999) ∧
    wienKennzahl 42 = 7 ∧ wienKennzahl 43 = 17 ∧ wienKennzahl 106 = 78 ∧ wienKennzahl 107 = 176 := by decide

/-- Wien: Die Kennzahl wächst mit dem Durchmesser. -/
theorem wien_kennzahl_monoton {a b : Nat} (h : a ≤ b) : wienKennzahl a ≤ wienKennzahl b := by
  unfold wienKennzahl
  repeat' split
  all_goals omega

/-- Wien: Die Anrechnung eines Anliegerbeitrags mindert die Anschlussabgabe, aber nie unter null (und nie um mehr als den angerechneten Betrag). -/
theorem wien_anrechnung (abgabe anlieger anteil : Nat) :
    wienNachAnrechnung abgabe anlieger anteil ≤ abgabe ∧ abgabe ≤ wienNachAnrechnung abgabe anlieger anteil + anlieger * anteil / 100 := by
  unfold wienNachAnrechnung
  omega

/-- Oberösterreich und Salzburg: kein Rechenweg (Schlüssel offen); Tirol und Vorarlberg: kein Landesgesetz gefunden. -/
theorem schluessel_offen_und_nicht_gefunden (k : Kosten) (a : Anschluss) (s : Nat) :
    beitragGeprueft .oberoesterreich k a s = .schluesselOffen ∧ beitragGeprueft .salzburg k a s = .schluesselOffen ∧
    beitragGeprueft .tirol k a s = .keinLandesgesetzGefunden ∧ beitragGeprueft .vorarlberg k a s = .keinLandesgesetzGefunden := by
  simp [beitragGeprueft, satzgrenze, satzPasst, beitrag]

/-! ## Gebühren -/

/-- Das doppelte Jahreserfordernis als Obergrenze (Wien ausdrücklich, aber nachrangig zur bundesgesetzlichen Ermächtigung; Niederösterreich für Abgaben und Gebühren zusammen; Kärnten und Salzburg Verweis auf das FAG); Burgenland, Oberösterreich, Steiermark, Tirol, Vorarlberg: im gelesenen Wortlaut keine Regel. -/
theorem wasser_gebuehr_doppeltes_erfordernis :
    gebuehrPruefen .wien 1000000 2000000 = .bisZumDoppelten ∧ gebuehrPruefen .wien 1000000 2000001 = .unzulaessig ∧
    gebuehrPruefen .niederoesterreich 1000000 2000001 = .unzulaessig ∧ gebuehrPruefen .kaernten 1000000 2000000 = .bisZumDoppelten ∧
    gebuehrPruefen .salzburg 1000000 2000001 = .unzulaessig ∧
    gebuehrPruefen .steiermark 1 1000000000 = .keineRegelGelesen ∧ gebuehrPruefen .burgenland 1 5 = .keineRegelGelesen ∧
    gebuehrPruefen .tirol 1 5 = .keineRegelGelesen ∧ gebuehrPruefen .vorarlberg 1 5 = .keineRegelGelesen ∧
    gebuehrPruefen .oberoesterreich 1 5 = .keineRegelGelesen := by decide

/-- Niederösterreich: Die Verrechnungsgrößen der Zählerklassen (3, 7, 12, 17, 25, 35) und die Klassen darüber (Lesart: 45 für über 40 bis 50). Die Verrechnungsgröße wächst mit dem Durchfluss. -/
theorem noe_verrechnungsgroesse :
    verrechnungsgroesse 5 = 3 ∧ verrechnungsgroesse 6 = 7 ∧ verrechnungsgroesse 15 = 12 ∧ verrechnungsgroesse 16 = 17 ∧
    verrechnungsgroesse 40 = 35 ∧ verrechnungsgroesse 41 = 45 ∧ verrechnungsgroesse 50 = 45 ∧ verrechnungsgroesse 51 = 55 := by decide

/-- Niederösterreich: Der Bereitstellungsbetrag muss mindestens 1,80 Euro je m³/h betragen und der Ertrag höchstens 50 vH des Jahresaufwandes. Bei Zähler bis 5 m³/h (Größe 3) und 2 Euro ist die Gebühr 6 Euro. -/
theorem noe_bereitstellung :
    noeBereitstellungPruefen 179 0 100 = .unzulaessig ∧ noeBereitstellungPruefen 180 50 100 = .zulaessig ∧
    noeBereitstellungPruefen 180 51 100 = .unzulaessig ∧ noeBereitstellung 4 200 = 600 := by decide

/-- Niederösterreich: Die Grundgebühr darf das Doppelte des Wertes nach Anlage 1 erreichen, ein Cent mehr nicht. -/
theorem noe_grundgebuehr :
    noeGrundgebuehrPasst 150 300 = true ∧ noeGrundgebuehrPasst 150 301 = false ∧ bezugsgebuehr 150 220 = 33000 := by decide

/-! ## Nicht leer, ausgewiesen -/

/-- Nicht leer: In fünf Ländern gibt es für das Beispielhaus einen zulässigen Satz mit Betrag (Zahlenbeispiele der Tabelle), in Kärnten ohne Höchstbetrag. -/
theorem fuenf_laender_zulaessig :
    istBetrag (beitragGeprueft .burgenland kosten haus 10000) = true ∧ istBetrag (beitragGeprueft .kaernten kosten haus 100000) = true ∧
    istBetrag (beitragGeprueft .niederoesterreich kosten haus 1000) = true ∧ istBetrag (beitragGeprueft .steiermark kosten haus 1000) = true ∧
    istBetrag (beitragGeprueft .wien kosten haus 9000) = true := by decide

end AustrianLawLean.GemeindeAbg.Wasser
